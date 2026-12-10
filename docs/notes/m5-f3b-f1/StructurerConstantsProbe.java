import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.structure.StructureFailure;
import achates.structure.Structurer;
import java.util.List;
import java.util.Optional;

/** Source-launch with the CLI install's lib/* classpath; no fixture or trusted source changes. */
class StructurerConstantsProbe {
    public static void main(String[] args) throws Exception {
        var type = Ir.Type.valueOf("[I");
        var key = new Ir.FieldKey("p.Tables", "T", type);
        var method = new BlockForm.Lifted("p.Reader#length()I", Ir.Compiler.javac, List.of(),
                new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("a", type)),
                List.of(new BlockForm.Block(0, 0, Optional.empty(), List.of(
                    new Ir.Assign("a", new Ir.Load(new Ir.StaticPlace(key)), Optional.empty()),
                    new Ir.CheckNonNull(new Ir.LocalPlace("a"), Optional.empty()),
                    new Ir.Return(new Ir.Alen(new Ir.LocalPlace("a")), Optional.empty())), new BlockForm.Exit())));
        System.out.println("single-method API: " + Structurer.structure(method).id());
        try {
            Structurer.structure(List.of(method), List.of());
            throw new AssertionError("the list API unexpectedly accepted a static read without constants");
        } catch (StructureFailure failure) {
            if (!failure.getMessage().contains("V-STATIC-1")) throw failure;
            System.out.println("list API: " + failure.getMessage());
        }
    }
}
