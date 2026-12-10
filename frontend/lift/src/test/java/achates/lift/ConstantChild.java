package achates.lift;

import java.lang.invoke.MethodHandles;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/** A separate JVM for the actual input-argument check and interpreted/compiled loader probes. */
public final class ConstantChild {
    private ConstantChild() {}

    public static final class SystemLoader extends ClassLoader {
        public SystemLoader(ClassLoader parent) { super(parent); }
    }

    public static void main(String[] args) throws Throwable {
        if (args.length > 0 && args[0].equals("isolation")) {
            for (boolean interfaces : new boolean[]{false,true}) {
                String name=interfaces ? "review.DeepIface" : "review.DeepSuper";
                // The actual round-2 chains, at the original measured sizes; OnlyD receives only the holder.
                Map<String,byte[]> chain=ConstantProbes.chainClasses(interfaces ? "iface" : "super",interfaces ? 1420 : 1560);
                byte[] bytes=chain.get(name.replace('.','/'));
                Throwable result=ConstantExtraction.thread(name,() -> {
                    ConstantExtraction.OnlyD loader=new ConstantExtraction.OnlyD(name,bytes);
                    loader.define();
                    Class.forName(name,true,loader);
                });
                if (!(result instanceof NoClassDefFoundError)) { throw new AssertionError(name+": "+result); }
                System.out.println(name+" isolated: "+result.getClass().getSimpleName());
            }
            for (int depth : new int[]{0,1000}) {
                extractMaximumFrame(depth);
                System.out.println("maximum frame extracted at caller depth="+depth);
            }
            return;
        }
        String name="review.AgentD";
        ClassWriter cw=ConstantProbes.table("review/AgentD",Opcodes.V21,Opcodes.ACC_PUBLIC,"T");
        ConstantProbes.readerOf(cw,"review/AgentD","T");
        byte[] bytes=cw.toByteArray();
        if (args.length>0 && args[0].equals("agent")) {
            ConstantExtraction.OnlyD loader=new ConstantExtraction.OnlyD(name,bytes);
            loader.define();
            Class<?> c=Class.forName(name,true,loader);
            int[] value=(int[])MethodHandles.privateLookupIn(c,MethodHandles.lookup()).findStaticGetter(c,"T",int[].class).invokeWithArguments();
            System.out.println("agent-value="+value[0]);
        }
        try {
            var d=ConstantsTest.document(Map.of(name,bytes),name+"#f()I");
            System.out.println("constant-records="+d.constants().size());
        } catch (LiftFailure failure) {
            System.out.println("tool-failure="+failure.getMessage());
        }
    }

    private static void extractMaximumFrame(int depth) throws Throwable {
        if (depth>0) { extractMaximumFrame(depth-1); return; }
        String name="review.MaxFrame";
        byte[] bytes=ConstantProbes.frameClass(name.replace('.','/'),65535,65535);
        Throwable failure=ConstantExtraction.thread(name,() -> {
            ConstantExtraction.OnlyD loader=new ConstantExtraction.OnlyD(name,bytes);
            loader.define();
            Class<?> c=Class.forName(name,true,loader);
            int[] value=(int[])MethodHandles.privateLookupIn(c,MethodHandles.lookup()).findStaticGetter(c,"T",int[].class).invoke();
            if (value.length!=1) { throw new AssertionError(value.length); }
        });
        if (failure!=null) { throw failure; }
    }
}
