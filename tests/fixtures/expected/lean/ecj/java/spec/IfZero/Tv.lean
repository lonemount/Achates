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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#classify(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#elseArm(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#eqZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#geZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#gtZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#leZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#ltZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#modTest(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#neZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#signum3(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfZero#zeroOfExpr(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#classify(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#elseArm(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#eqZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#geZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#gtZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#leZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#ltZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#modTest(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#neZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#signum3(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfZero#zeroOfExpr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#classify(I)I"

achates_tv_active_leaf "active:spec.IfZero#classify(I)I:0" ["spec.IfZero#classify(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#classify(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#classify(I)I:0") "spec.IfZero#classify(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#classify(I)I") (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#classify(I)I:0") (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#classify(I)I" (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#classify(I)I" (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#classify(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#classify(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#classify(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#classify(I)I:0") "spec.IfZero#classify(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#classify(I)I:0") (achates_tv_active% "active:spec.IfZero#classify(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#classify(I)I:0") "spec.IfZero#classify(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#classify(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#elseArm(I)I"

achates_tv_active_leaf "active:spec.IfZero#elseArm(I)I:0" ["spec.IfZero#elseArm(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0") "spec.IfZero#elseArm(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#elseArm(I)I") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#elseArm(I)I" (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#elseArm(I)I" (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#elseArm(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#elseArm(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#elseArm(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0") "spec.IfZero#elseArm(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#elseArm(I)I:0") "spec.IfZero#elseArm(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#elseArm(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#eqZero(I)I"

achates_tv_active_leaf "active:spec.IfZero#eqZero(I)I:0" ["spec.IfZero#eqZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0") "spec.IfZero#eqZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#eqZero(I)I") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#eqZero(I)I" (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#eqZero(I)I" (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#eqZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#eqZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#eqZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0") "spec.IfZero#eqZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#eqZero(I)I:0") "spec.IfZero#eqZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#eqZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#geZero(I)I"

achates_tv_active_leaf "active:spec.IfZero#geZero(I)I:0" ["spec.IfZero#geZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#geZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#geZero(I)I:0") "spec.IfZero#geZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#geZero(I)I") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#geZero(I)I" (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#geZero(I)I" (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#geZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#geZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#geZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0") "spec.IfZero#geZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#geZero(I)I:0") "spec.IfZero#geZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#geZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#gtZero(I)I"

achates_tv_active_leaf "active:spec.IfZero#gtZero(I)I:0" ["spec.IfZero#gtZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0") "spec.IfZero#gtZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#gtZero(I)I") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#gtZero(I)I" (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#gtZero(I)I" (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#gtZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#gtZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#gtZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0") "spec.IfZero#gtZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#gtZero(I)I:0") "spec.IfZero#gtZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#gtZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#leZero(I)I"

achates_tv_active_leaf "active:spec.IfZero#leZero(I)I:0" ["spec.IfZero#leZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#leZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#leZero(I)I:0") "spec.IfZero#leZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#leZero(I)I") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#leZero(I)I" (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#leZero(I)I" (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#leZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#leZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#leZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0") "spec.IfZero#leZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#leZero(I)I:0") "spec.IfZero#leZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#leZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#ltZero(I)I"

achates_tv_active_leaf "active:spec.IfZero#ltZero(I)I:0" ["spec.IfZero#ltZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0") "spec.IfZero#ltZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#ltZero(I)I") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#ltZero(I)I" (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#ltZero(I)I" (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#ltZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#ltZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#ltZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0") "spec.IfZero#ltZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#ltZero(I)I:0") "spec.IfZero#ltZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#ltZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#modTest(I)I"

achates_tv_active_leaf "active:spec.IfZero#modTest(I)I:0" ["spec.IfZero#modTest(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#modTest(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#modTest(I)I:0") "spec.IfZero#modTest(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#modTest(I)I") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#modTest(I)I" (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#modTest(I)I" (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#modTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#modTest(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#modTest(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0") "spec.IfZero#modTest(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#modTest(I)I:0") "spec.IfZero#modTest(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#modTest(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#neZero(I)I"

achates_tv_active_leaf "active:spec.IfZero#neZero(I)I:0" ["spec.IfZero#neZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#neZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#neZero(I)I:0") "spec.IfZero#neZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#neZero(I)I") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#neZero(I)I" (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#neZero(I)I" (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#neZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#neZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#neZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0") "spec.IfZero#neZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#neZero(I)I:0") "spec.IfZero#neZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#neZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#signum3(I)I"

achates_tv_active_leaf "active:spec.IfZero#signum3(I)I:0" ["spec.IfZero#signum3(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#signum3(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#signum3(I)I:0") "spec.IfZero#signum3(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#signum3(I)I") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#signum3(I)I" (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#signum3(I)I" (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#signum3(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#signum3(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#signum3(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0") "spec.IfZero#signum3(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#signum3(I)I:0") "spec.IfZero#signum3(I)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#signum3(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I"

achates_tv_active_leaf "active:spec.IfZero#zeroOfExpr(II)I:0" ["spec.IfZero#zeroOfExpr(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0") "spec.IfZero#zeroOfExpr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I" (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I" (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0") "spec.IfZero#zeroOfExpr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfZero#zeroOfExpr(II)I:0") "spec.IfZero#zeroOfExpr(II)I"

achates_tv_words _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#classify(I)I" _root_.spec.IfZero.classify

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#elseArm(I)I" _root_.spec.IfZero.elseArm

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#eqZero(I)I" _root_.spec.IfZero.eqZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#geZero(I)I" _root_.spec.IfZero.geZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#gtZero(I)I" _root_.spec.IfZero.gtZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#leZero(I)I" _root_.spec.IfZero.leZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#ltZero(I)I" _root_.spec.IfZero.ltZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#modTest(I)I" _root_.spec.IfZero.modTest

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#neZero(I)I" _root_.spec.IfZero.neZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#signum3(I)I" _root_.spec.IfZero.signum3

achates_tv_scalar_entry _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I" _root_.spec.IfZero.zeroOfExpr

-- tv-method: "spec.IfZero#classify(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmple,op.icmplt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.classify.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#classify(I)I" _root_.spec.IfZero.classify [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#elseArm(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.elseArm.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#elseArm(I)I" _root_.spec.IfZero.elseArm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#eqZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.eqZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#eqZero(I)I" _root_.spec.IfZero.eqZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#geZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.geZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#geZero(I)I" _root_.spec.IfZero.geZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#gtZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.gtZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#gtZero(I)I" _root_.spec.IfZero.gtZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#leZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.leZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#leZero(I)I" _root_.spec.IfZero.leZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#ltZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.ltZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#ltZero(I)I" _root_.spec.IfZero.ltZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#modTest(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmpge,op.irem,place.local,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.modTest.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#modTest(I)I" _root_.spec.IfZero.modTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#neZero(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.neZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#neZero(I)I" _root_.spec.IfZero.neZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#signum3(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.signum3.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#signum3(I)I" _root_.spec.IfZero.signum3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfZero#zeroOfExpr(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.isub,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfZero.zeroOfExpr.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfZero#zeroOfExpr(II)I" _root_.spec.IfZero.zeroOfExpr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
