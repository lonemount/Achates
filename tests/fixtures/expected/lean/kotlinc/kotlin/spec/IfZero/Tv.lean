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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#classify(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#elseArm(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#eqZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#geZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#gtZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#leZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#ltZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#modTest(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#neZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#signum3(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#classify(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#elseArm(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#eqZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#geZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#gtZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#leZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#ltZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#modTest(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#neZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#signum3(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#classify(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#classify(I)I:0" ["spec.IfZeroKt#classify(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0") "spec.IfZeroKt#classify(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#classify(I)I") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#classify(I)I" (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#classify(I)I" (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#classify(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#classify(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#classify(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0") "spec.IfZeroKt#classify(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#classify(I)I:0") "spec.IfZeroKt#classify(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#classify(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#elseArm(I)I:0" ["spec.IfZeroKt#elseArm(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0") "spec.IfZeroKt#elseArm(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I" (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I" (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0") "spec.IfZeroKt#elseArm(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#elseArm(I)I:0") "spec.IfZeroKt#elseArm(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#eqZero(I)I:0" ["spec.IfZeroKt#eqZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0") "spec.IfZeroKt#eqZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0") "spec.IfZeroKt#eqZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#eqZero(I)I:0") "spec.IfZeroKt#eqZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#geZero(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#geZero(I)I:0" ["spec.IfZeroKt#geZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0") "spec.IfZeroKt#geZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#geZero(I)I") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#geZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#geZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#geZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#geZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#geZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0") "spec.IfZeroKt#geZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#geZero(I)I:0") "spec.IfZeroKt#geZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#geZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#gtZero(I)I:0" ["spec.IfZeroKt#gtZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0") "spec.IfZeroKt#gtZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0") "spec.IfZeroKt#gtZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#gtZero(I)I:0") "spec.IfZeroKt#gtZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#leZero(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#leZero(I)I:0" ["spec.IfZeroKt#leZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0") "spec.IfZeroKt#leZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#leZero(I)I") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#leZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#leZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#leZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#leZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#leZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0") "spec.IfZeroKt#leZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#leZero(I)I:0") "spec.IfZeroKt#leZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#leZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#ltZero(I)I:0" ["spec.IfZeroKt#ltZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0") "spec.IfZeroKt#ltZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0") "spec.IfZeroKt#ltZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#ltZero(I)I:0") "spec.IfZeroKt#ltZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#modTest(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#modTest(I)I:0" ["spec.IfZeroKt#modTest(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0") "spec.IfZeroKt#modTest(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#modTest(I)I") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#modTest(I)I" (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#modTest(I)I" (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#modTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#modTest(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#modTest(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0") "spec.IfZeroKt#modTest(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#modTest(I)I:0") "spec.IfZeroKt#modTest(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#modTest(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#neZero(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#neZero(I)I:0" ["spec.IfZeroKt#neZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0") "spec.IfZeroKt#neZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#neZero(I)I") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#neZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#neZero(I)I" (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#neZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#neZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#neZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0") "spec.IfZeroKt#neZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#neZero(I)I:0") "spec.IfZeroKt#neZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#neZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#signum3(I)I"

achates_tv_active_leaf "active:spec.IfZeroKt#signum3(I)I:0" ["spec.IfZeroKt#signum3(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0") "spec.IfZeroKt#signum3(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#signum3(I)I") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#signum3(I)I" (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#signum3(I)I" (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#signum3(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#signum3(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#signum3(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0") "spec.IfZeroKt#signum3(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#signum3(I)I:0") "spec.IfZeroKt#signum3(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#signum3(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_active_leaf "active:spec.IfZeroKt#zeroOfExpr(II)I:0" ["spec.IfZeroKt#zeroOfExpr(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0") "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I" (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I" (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0") "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZeroKt#zeroOfExpr(II)I:0") "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_words _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#classify(I)I" _root_.spec.IfZeroKt.classify

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I" _root_.spec.IfZeroKt.elseArm

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I" _root_.spec.IfZeroKt.eqZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#geZero(I)I" _root_.spec.IfZeroKt.geZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I" _root_.spec.IfZeroKt.gtZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#leZero(I)I" _root_.spec.IfZeroKt.leZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I" _root_.spec.IfZeroKt.ltZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#modTest(I)I" _root_.spec.IfZeroKt.modTest

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#neZero(I)I" _root_.spec.IfZeroKt.neZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#signum3(I)I" _root_.spec.IfZeroKt.signum3

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I" _root_.spec.IfZeroKt.zeroOfExpr

-- tv-method: "spec.IfZeroKt#classify(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmple,op.icmplt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.classify.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#classify(I)I" _root_.spec.IfZeroKt.classify [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#elseArm(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.elseArm.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#elseArm(I)I" _root_.spec.IfZeroKt.elseArm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#eqZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.eqZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#eqZero(I)I" _root_.spec.IfZeroKt.eqZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#geZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.geZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#geZero(I)I" _root_.spec.IfZeroKt.geZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#gtZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.gtZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#gtZero(I)I" _root_.spec.IfZeroKt.gtZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#leZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.leZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#leZero(I)I" _root_.spec.IfZeroKt.leZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#ltZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.ltZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#ltZero(I)I" _root_.spec.IfZeroKt.ltZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#modTest(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmpge,op.irem,place.local,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.modTest.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#modTest(I)I" _root_.spec.IfZeroKt.modTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#neZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.neZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#neZero(I)I" _root_.spec.IfZeroKt.neZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#signum3(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.signum3.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#signum3(I)I" _root_.spec.IfZeroKt.signum3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZeroKt#zeroOfExpr(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.isub,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZeroKt.zeroOfExpr.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZeroKt#zeroOfExpr(II)I" _root_.spec.IfZeroKt.zeroOfExpr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
