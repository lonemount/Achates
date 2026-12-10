import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 3

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 4

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 3

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Add#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Num#<init>(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Add"

achates_tv_class_position _root_.Ir.doc "spec.Add"

achates_tv_word_vertex _root_.Ir.doc "spec.Add"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Bin"

achates_tv_class_position _root_.Ir.doc "spec.Bin"

achates_tv_word_vertex _root_.Ir.doc "spec.Bin"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Expr"

achates_tv_class_position _root_.Ir.doc "spec.Expr"

achates_tv_word_vertex _root_.Ir.doc "spec.Expr"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Mul"

achates_tv_class_position _root_.Ir.doc "spec.Mul"

achates_tv_word_vertex _root_.Ir.doc "spec.Mul"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Num"

achates_tv_class_position _root_.Ir.doc "spec.Num"

achates_tv_word_vertex _root_.Ir.doc "spec.Num"

achates_tv_word_class_closed _root_.Ir.doc "spec.Add"

achates_tv_word_class_closed _root_.Ir.doc "spec.Bin"

achates_tv_word_class_closed _root_.Ir.doc "spec.Expr"

achates_tv_word_class_closed _root_.Ir.doc "spec.Mul"

achates_tv_word_class_closed _root_.Ir.doc "spec.Num"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Add#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Num#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Add#<init>(II)V"

achates_tv_active_leaf "active:spec.Add#<init>(II)V:0" ["spec.Add#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Add#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Add#<init>(II)V:0") "spec.Add#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Add#<init>(II)V") (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Add#<init>(II)V:0") (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Add#<init>(II)V" (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Add#<init>(II)V" (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Add#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Add#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "spec.Add#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Add#<init>(II)V:0") "spec.Add#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Add#<init>(II)V:0") (achates_tv_active% "active:spec.Add#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Add#<init>(II)V:0") "spec.Add#<init>(II)V"

achates_tv_words _root_.Ir.doc "spec.Add#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0" ["spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0") "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J" (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J" (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0") "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J:0") "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0" ["spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I" (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I" (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0" ["spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0") "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J" (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J" (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0") "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#eval(Lspec/Expr;)J:0") "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0" ["spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z" (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z" (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0" ["spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z" (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z" (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0" ["spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z" (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z" (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z:0") "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0" ["spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I" (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I" (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_activation_edge _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" "spec.Add#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" "spec.Add#<init>(II)V"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0" ["spec.Add#<init>(II)V", "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") "spec.Add#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Add#<init>(II)V") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") "spec.Add#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;:0") "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_activation_edge _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" "spec.Num#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" "spec.Num#<init>(I)V"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0" ["spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;", "spec.Num#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") "spec.Num#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Num#<init>(I)V") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_route_record _root_.Ir.doc "spec.Num#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") "spec.Num#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;:0") "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0" ["spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I", "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I:0") "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_active_leaf "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0" ["spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"]

achates_tv_order_key (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0") "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;" (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;" (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_reads _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_empty_reads _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_route_record _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0") "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;:0") "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_words _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"

achates_tv_activation_root _root_.Ir.doc "spec.Num#<init>(I)V"

achates_tv_active_leaf "active:spec.Num#<init>(I)V:0" ["spec.Num#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Num#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Num#<init>(I)V:0") "spec.Num#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Num#<init>(I)V") (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Num#<init>(I)V:0") (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Num#<init>(I)V" (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Num#<init>(I)V" (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Num#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Num#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Num#<init>(I)V:0") "spec.Num#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Num#<init>(I)V:0") (achates_tv_active% "active:spec.Num#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Num#<init>(I)V:0") "spec.Num#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Num#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Expr"

achates_tv_subclass_index _root_.Ir.doc "spec.Expr"

achates_tv_class_node_index _root_.Ir.doc "spec.Expr"

achates_tv_class_last _root_.Ir.doc "spec.Expr"

achates_tv_tree_root _root_.Ir.doc "spec.Expr"

achates_tv_class_fields _root_.Ir.doc "spec.Expr"

achates_tv_class_names _root_.Ir.doc "spec.Expr"

achates_tv_class_chain _root_.Ir.doc "spec.Bin"

achates_tv_subclass_index _root_.Ir.doc "spec.Bin"

achates_tv_class_node_index _root_.Ir.doc "spec.Bin"

achates_tv_class_last _root_.Ir.doc "spec.Bin"

achates_tv_tree_root _root_.Ir.doc "spec.Bin"

achates_tv_class_fields _root_.Ir.doc "spec.Bin"

achates_tv_class_names _root_.Ir.doc "spec.Bin"

achates_tv_class_chain _root_.Ir.doc "spec.Add"

achates_tv_subclass_index _root_.Ir.doc "spec.Add"

achates_tv_class_node_index _root_.Ir.doc "spec.Add"

achates_tv_class_last _root_.Ir.doc "spec.Add"

achates_tv_tree_root _root_.Ir.doc "spec.Add"

achates_tv_class_fields _root_.Ir.doc "spec.Add"

achates_tv_class_names _root_.Ir.doc "spec.Add"

achates_tv_class_chain _root_.Ir.doc "spec.Mul"

achates_tv_subclass_index _root_.Ir.doc "spec.Mul"

achates_tv_class_node_index _root_.Ir.doc "spec.Mul"

achates_tv_class_last _root_.Ir.doc "spec.Mul"

achates_tv_tree_root _root_.Ir.doc "spec.Mul"

achates_tv_class_fields _root_.Ir.doc "spec.Mul"

achates_tv_class_names _root_.Ir.doc "spec.Mul"

achates_tv_class_chain _root_.Ir.doc "spec.Num"

achates_tv_subclass_index _root_.Ir.doc "spec.Num"

achates_tv_class_node_index _root_.Ir.doc "spec.Num"

achates_tv_class_last _root_.Ir.doc "spec.Num"

achates_tv_tree_root _root_.Ir.doc "spec.Num"

achates_tv_class_fields _root_.Ir.doc "spec.Num"

achates_tv_class_names _root_.Ir.doc "spec.Num"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "spec.Num"

achates_tv_variants _root_.Ir.doc "spec.Mul"

achates_tv_variants _root_.Ir.doc "spec.Add"

achates_tv_permits_begin _root_.Ir.doc "spec.Bin"

achates_tv_permits_visit _root_.Ir.doc "spec.Bin" 0 "spec.Add"

achates_tv_permits_visit _root_.Ir.doc "spec.Bin" 1 "spec.Mul"

achates_tv_permits_end _root_.Ir.doc "spec.Bin" 2

achates_tv_permits_finish _root_.Ir.doc "spec.Bin" 1 "spec.Mul"

achates_tv_permits_finish _root_.Ir.doc "spec.Bin" 0 "spec.Add"

achates_tv_variants _root_.Ir.doc "spec.Bin"

achates_tv_permits_begin _root_.Ir.doc "spec.Expr"

achates_tv_permits_visit _root_.Ir.doc "spec.Expr" 0 "spec.Bin"

achates_tv_permits_visit _root_.Ir.doc "spec.Expr" 1 "spec.Num"

achates_tv_permits_end _root_.Ir.doc "spec.Expr" 2

achates_tv_permits_finish _root_.Ir.doc "spec.Expr" 1 "spec.Num"

achates_tv_permits_finish _root_.Ir.doc "spec.Expr" 0 "spec.Bin"

achates_tv_variants _root_.Ir.doc "spec.Expr"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Expr"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Bin"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Add"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Mul"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Num"

achates_tv_variant_selected _root_.Ir.doc "spec.Add"

achates_tv_variant_selected _root_.Ir.doc "spec.Mul"

achates_tv_variant_selected _root_.Ir.doc "spec.Num"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Expr"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Expr"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Expr"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Add"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Add"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Mul"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Mul"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Num"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Num"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Num")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Mul")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Add")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Bin" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Bin" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Bin" 0)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Expr" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Expr" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Expr" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Bin"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Mul")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Add")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Bin" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Bin" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Bin" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Bin"

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Expr"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Num")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Expr" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Expr" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Expr" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Expr"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Expr"

achates_tv_value_fields _root_.Ir.doc "spec.Bin"

achates_tv_value_fields _root_.Ir.doc "spec.Add"

achates_tv_value_fields _root_.Ir.doc "spec.Mul"

achates_tv_value_fields _root_.Ir.doc "spec.Num"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Add"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Bin" (achates_tv_variant_values% _root_.Ir.doc "spec.Bin")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Bin" (achates_tv_variant_values% _root_.Ir.doc "spec.Bin")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Bin" (achates_tv_variant_values% _root_.Ir.doc "spec.Bin")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Expr" (achates_tv_variant_values% _root_.Ir.doc "spec.Expr")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Expr" (achates_tv_variant_values% _root_.Ir.doc "spec.Expr")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Expr" (achates_tv_variant_values% _root_.Ir.doc "spec.Expr")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Mul"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Num"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Add#<init>(II)V" _root_.spec.Add.new

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J" _root_.spec.KtSealedInductiveKt.binEval

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.binKind

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J" _root_.spec.KtSealedInductiveKt.eval

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isBin

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isNum

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.leftOf

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" _root_.spec.KtSealedInductiveKt.mkAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.mkNum

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.passBin

achates_tv_scalar_entry _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.upcast

achates_tv_scalar_entry _root_.Ir.doc "spec.Num#<init>(I)V" _root_.spec.Num.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Add#<init>(II)V" _root_.spec.Add.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Add#<init>(II)V" _root_.spec.Add.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Add#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Add.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Add#<init>(II)V" _root_.spec.Add.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J" _root_.spec.KtSealedInductiveKt.binEval _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J" _root_.spec.KtSealedInductiveKt.binEval _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.test,narrow,op.i2l,op.iadd,op.icmpeq,op.icmpne,op.lmul,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.binEval.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J" _root_.spec.KtSealedInductiveKt.binEval [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.binKind _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.binKind _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,op.icmpeq,place.local,sealed,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.binKind.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.binKind [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J" _root_.spec.KtSealedInductiveKt.eval _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J" _root_.spec.KtSealedInductiveKt.eval _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.test,narrow,op.i2l,op.iadd,op.icmpeq,op.icmpne,op.lmul,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.eval.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J" _root_.spec.KtSealedInductiveKt.eval [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isAdd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isAdd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z"
-- tv-kinds: expr.conv,expr.load,expr.test,op.toBool,place.local,sealed,stmt.check.nonnull,stmt.return,type.I,type.J,type.Z,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.isAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isAdd [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isBin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isBin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z"
-- tv-kinds: expr.conv,expr.load,expr.test,op.toBool,place.local,sealed,stmt.check.nonnull,stmt.return,type.I,type.J,type.Z,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.isBin.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isBin [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isNum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isNum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z"
-- tv-kinds: expr.conv,expr.load,expr.test,op.toBool,place.local,sealed,stmt.check.nonnull,stmt.return,type.I,type.J,type.Z,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.isNum.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z" _root_.spec.KtSealedInductiveKt.isNum [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.leftOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.leftOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.leftOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.leftOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" _root_.spec.KtSealedInductiveKt.mkAdd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" _root_.spec.KtSealedInductiveKt.mkAdd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,sealed,stmt.assign,stmt.call,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.mkAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;" _root_.spec.KtSealedInductiveKt.mkAdd [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Num#<init>(I)V" _root_.spec.Num.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Num#<init>(I)V" _root_.spec.Num.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Num#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Num.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Num#<init>(I)V" _root_.spec.Num.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.mkNum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.mkNum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,sealed,stmt.assign,stmt.call,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.mkNum.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.mkNum [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.passBin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.passBin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,expr.test,op.iadd,op.icmpeq,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.passBin.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I" _root_.spec.KtSealedInductiveKt.passBin [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.upcast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.upcast _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;"
-- tv-kinds: expr.load,place.local,sealed,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.KtSealedInductiveKt.upcast.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;" _root_.spec.KtSealedInductiveKt.upcast [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
