package achates.verify;

import achates.value.EvidenceFrames;
import java.io.*;
import java.net.*;
import java.nio.*;
import java.nio.channels.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.nio.file.attribute.PosixFilePermissions;
import java.security.SecureRandom;
import java.util.HexFormat;
import java.util.concurrent.*;

/** One parent construction: a private authenticated socket, and diagnostic drains for both standard streams. */
public final class EvidenceChannel implements AutoCloseable {
  private final Path directory;
  private final Path path;
  private final ServerSocketChannel listener;
  private final String secret;
  private volatile SocketChannel connection;
  private final StringBuilder tail=new StringBuilder();
  private final java.util.List<Thread> drains=new java.util.ArrayList<>();
  public EvidenceChannel()throws IOException {
    directory=Files.createTempDirectory("achates-",PosixFilePermissions.asFileAttribute(PosixFilePermissions.fromString("rwx------")));
    path=directory.resolve("reply");
    listener=ServerSocketChannel.open(StandardProtocolFamily.UNIX);
    byte[] bytes=new byte[16];new SecureRandom().nextBytes(bytes);secret=HexFormat.of().formatHex(bytes);
    try {listener.bind(UnixDomainSocketAddress.of(path));listener.configureBlocking(false);}
    catch(IOException e){close();throw e;}
  }
  public EvidenceFrames connect(Process process,long timeoutMillis)throws IOException,InterruptedException {
    drains.add(drainDiagnostics(process.getInputStream()));
    drains.add(drainDiagnostics(process.getErrorStream()));
    process.getOutputStream().write((path+"\n"+secret+"\n").getBytes(StandardCharsets.US_ASCII));process.getOutputStream().flush();
    long deadline=System.nanoTime()+TimeUnit.MILLISECONDS.toNanos(timeoutMillis);
    try(var selector=Selector.open()) {
      listener.register(selector,SelectionKey.OP_ACCEPT);
      while((connection=listener.accept())==null)await(selector,deadline,"channel connection",process);
      connection.configureBlocking(false); listener.close();
      connection.register(selector,SelectionKey.OP_READ);
      ByteBuffer answer=ByteBuffer.allocate(33);
      while(answer.hasRemaining()) {
        int n=connection.read(answer);if(n<0)throw new IOException("channel secret missing or cut");
        if(n==0)await(selector,deadline,"channel secret",process);
      }
      if(!java.security.MessageDigest.isEqual(answer.array(),(secret+"\n").getBytes(StandardCharsets.US_ASCII)))
        throw new IOException("channel secret mismatch");
      connection.keyFor(selector).cancel();selector.selectNow();connection.configureBlocking(true);
      Files.delete(path);Files.delete(directory);process.getOutputStream().close();
      return new EvidenceFrames(connection);
    }catch(IOException|InterruptedException e){close();throw e;}
  }
  private static void await(Selector selector,long deadline,String what,Process process)throws IOException,InterruptedException {
    if(Thread.currentThread().isInterrupted())throw new InterruptedException();
    if(!process.isAlive())throw new IOException(what+" missing (child exited)");
    long left=TimeUnit.NANOSECONDS.toMillis(deadline-System.nanoTime());
    if(left<=0)throw new IOException(what+" timed out");selector.select(Math.max(1,Math.min(50,left)));selector.selectedKeys().clear();
  }
  private Thread drainDiagnostics(InputStream stream) {
    var seam=EvidenceChannelDiagnostics.current();
    return Thread.ofPlatform().daemon().start(()->{
      seam.start().run();
      try(InputStream input=seam.stream().apply(stream)){byte[] b=new byte[1024];for(int n;(n=input.read(b))>=0;)synchronized(tail){
        tail.append(new String(b,0,n,StandardCharsets.UTF_8));if(tail.length()>4000)tail.delete(0,tail.length()-4000);
      }}catch(IOException e){ /* process ended */ }
    });
  }
  public String diagnostics(){synchronized(tail){return tail.toString();}}
  /** Waits for both diagnostic streams to reach EOF under one deadline. */
  public boolean joinDrains()throws InterruptedException {
    long deadline=System.nanoTime()+TimeUnit.SECONDS.toNanos(10);
    for(var thread:drains)while(thread.isAlive()){
      long left=deadline-System.nanoTime();if(left<=0)return false;
      thread.join(java.time.Duration.ofNanos(left));
    }
    return true;
  }
  @Override public void close()throws IOException {
    try {if(connection!=null)connection.close();}finally {
      try{listener.close();}finally{Files.deleteIfExists(path);Files.deleteIfExists(directory);}
    }
  }
}
