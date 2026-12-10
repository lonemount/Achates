package achates.value;

import java.io.*;
import java.net.*;
import java.nio.*;
import java.nio.channels.*;
import java.nio.charset.*;

/** Shared wire code for the private evidence channel; in value for the fixed batch child classpath. */
public final class EvidenceFrames implements AutoCloseable {
  public static final int MAX_PAYLOAD = 64 * 1024 * 1024;
  public record Frame(long serial, String payload) {}
  private final SocketChannel socket;
  private final InputStream in;
  private final OutputStream out;
  public EvidenceFrames(SocketChannel socket) {
    this.socket = socket;
    // Channels' stream adapters share the blocking-mode lock. Direct reads/writes allow full duplex.
    in = new BufferedInputStream(new InputStream() {
      @Override public int read() throws IOException { byte[] b=new byte[1]; return read(b,0,1)<0 ? -1 : b[0]&255; }
      @Override public int read(byte[] b,int at,int n)throws IOException {return socket.read(ByteBuffer.wrap(b,at,n));}
    });
    out = new BufferedOutputStream(new OutputStream() {
      @Override public void write(int b)throws IOException {write(new byte[]{(byte)b},0,1);}
      @Override public void write(byte[] b,int at,int n)throws IOException {
        var buffer=ByteBuffer.wrap(b,at,n); while(buffer.hasRemaining()) socket.write(buffer);
      }
    });
  }
  public Frame read(long expected) throws IOException {
    int first=in.read(); if(first<0)return null;
    var header=new StringBuilder(); header.append((char)first);
    while(header.charAt(header.length()-1)!='\n') {
      if(header.length()>42)throw new IOException("invalid frame header");
      int b=in.read(); if(b<0)throw cut("header");
      if(b>127)throw new IOException("invalid frame header"); header.append((char)b);
    }
    String text=header.substring(0,header.length()-1);
    if(!text.matches("[1-9][0-9]* (0|[1-9][0-9]*)"))throw new IOException("invalid frame header");
    String[] fields=text.split(" "); long serial; int length;
    try {serial=Long.parseLong(fields[0]); long size=Long.parseLong(fields[1]);
      if(size>MAX_PAYLOAD)throw new IOException("frame length over bound"); length=(int)size;
    }catch(NumberFormatException e){throw new IOException("invalid frame header number",e);}
    if(serial!=expected)throw new IOException("frame serial "+serial+", expected "+expected+" (stale or unsolicited reply)");
    byte[] payload=in.readNBytes(length); if(payload.length!=length)throw cut("payload");
    int end=in.read(); if(end<0)throw cut("closing newline");
    if(end!='\n')throw new IOException("frame missing closing newline");
    try {
      String body=StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT)
          .onUnmappableCharacter(CodingErrorAction.REPORT).decode(ByteBuffer.wrap(payload)).toString();
      return new Frame(serial,body);
    }catch(CharacterCodingException e){throw new IOException("invalid frame UTF-8",e);}
  }
  private static EOFException cut(String where){return new EOFException("cut line/frame in "+where);}
  public synchronized void write(long serial,String payload)throws IOException {
    if(serial<1)throw new IOException("invalid frame serial");
    byte[] bytes=payload.getBytes(StandardCharsets.UTF_8);
    if(bytes.length>MAX_PAYLOAD)throw new IOException("frame length over bound");
    out.write((serial+" "+bytes.length+"\n").getBytes(StandardCharsets.US_ASCII)); out.write(bytes);out.write('\n');out.flush();
  }
  public void finishRequests()throws IOException {socket.shutdownOutput();}
  /** Bootstrap before any tested class is loaded; stdin then has no protocol role. */
  public static EvidenceFrames child()throws IOException {
    String path=bootstrapLine(System.in,256); String secret=bootstrapLine(System.in,32);
    if(!secret.matches("[0-9a-f]{32}"))throw new IOException("invalid channel secret");
    var socket=SocketChannel.open(StandardProtocolFamily.UNIX);
    try {
      socket.connect(UnixDomainSocketAddress.of(path));
      var bytes=ByteBuffer.wrap((secret+"\n").getBytes(StandardCharsets.US_ASCII));
      while(bytes.hasRemaining())socket.write(bytes);
      System.in.close();
      return new EvidenceFrames(socket);
    }catch(IOException e){socket.close();throw e;}
  }
  private static String bootstrapLine(InputStream in,int bound)throws IOException {
    var b=new StringBuilder(); for(int c;(c=in.read())!='\n';){
      if(c<0||c>127||b.length()>=bound)throw new IOException("invalid channel bootstrap"); b.append((char)c);
    }return b.toString();
  }
  @Override public void close()throws IOException {socket.close();}
}
