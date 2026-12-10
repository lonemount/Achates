import java.util.ArrayList;
public class Memory {
  public static void main(String[] args) {
    int allocationInstructions = 21845; // 65535 code bytes / 3, a conservative minimum allocation encoding
    var arrays = new ArrayList<Object>();
    for (int i=0;i<allocationInstructions+1023;i++) arrays.add(new long[0]);
    arrays.add(new long[1024]);
    System.out.println("arrays="+arrays.size()+" elements=1024 heap_limit="+Runtime.getRuntime().maxMemory());
    System.out.println("conservative_headers_and_slots_bytes="+((long)arrays.size()*32+1024*8L));
  }
}
