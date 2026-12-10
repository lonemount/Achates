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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0" ["spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I", "spec.NamesOverloadArrayKt#sum([B)I", "spec.NamesOverloadArrayKt#sum([I)I", "spec.NamesOverloadArrayKt#sum([II)I", "spec.NamesOverloadArrayKt#sum([J)I", "spec.NamesOverloadArrayKt#sum([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 3

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 4

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 5

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") 0 8

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I:0") "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" "spec.NamesOverloadArrayKt#callTwice([I[J)I" "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" "spec.NamesOverloadArrayKt#callTwice([I[J)I" "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0" ["spec.NamesOverloadArrayKt#callTwice([I[J)I", "spec.NamesOverloadArrayKt#twice([I)[I", "spec.NamesOverloadArrayKt#twice([J)[J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#callTwice([I[J)I:0") "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#sum([B)I:0" ["spec.NamesOverloadArrayKt#sum([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0") "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0") "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([B)I:0") "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#sum([C)I:0" ["spec.NamesOverloadArrayKt#sum([C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0") "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0") "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([C)I:0") "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#sum([I)I:0" ["spec.NamesOverloadArrayKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0") "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0") "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([I)I:0") "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#sum([II)I:0" ["spec.NamesOverloadArrayKt#sum([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0") "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0") "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([II)I:0") "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#sum([J)I:0" ["spec.NamesOverloadArrayKt#sum([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0") "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0") "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([J)I:0") "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#sum([Z)I:0" ["spec.NamesOverloadArrayKt#sum([Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0") "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0") "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([Z)I:0") "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#sum([[I)I:0" ["spec.NamesOverloadArrayKt#sum([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0") "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0") "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#sum([[I)I:0") "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#twice([I)[I:0" ["spec.NamesOverloadArrayKt#twice([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0") "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I" (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0") "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([I)[I:0") "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_active_leaf "active:spec.NamesOverloadArrayKt#twice([J)[J:0" ["spec.NamesOverloadArrayKt#twice([J)[J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0") "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J" (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J" (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0") "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadArrayKt#twice([J)[J:0") "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[Z_I».loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[B_I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«sum_[B_I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[B_I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[C_I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«sum_[C_I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[C_I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[I_I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«sum_[I_I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[I_I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[II_I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«sum_[II_I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[II_I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[J_I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«sum_[J_I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[J_I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[[I_I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«sum_[[I_I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[[I_I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[[I_I».loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«sum_[[I_I».loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«sum_[[I_I».loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«twice_[I_[I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«twice_[I_[I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«twice_[I_[I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«twice_[J_[J».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadArrayKt.«twice_[J_[J».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadArrayKt.«twice_[J_[J».loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" _root_.spec.NamesOverloadArrayKt.callAll

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" _root_.spec.NamesOverloadArrayKt.callTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I" _root_.spec.NamesOverloadArrayKt.«sum_[B_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I" _root_.spec.NamesOverloadArrayKt.«sum_[C_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I" _root_.spec.NamesOverloadArrayKt.«sum_[I_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I" _root_.spec.NamesOverloadArrayKt.«sum_[II_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I" _root_.spec.NamesOverloadArrayKt.«sum_[J_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I" _root_.spec.NamesOverloadArrayKt.«sum_[Z_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I" _root_.spec.NamesOverloadArrayKt.«sum_[[I_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I" _root_.spec.NamesOverloadArrayKt.«twice_[I_[I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J" _root_.spec.NamesOverloadArrayKt.«twice_[J_[J»

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([J)I" _root_.spec.NamesOverloadArrayKt.«sum_[J_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([J)I" _root_.spec.NamesOverloadArrayKt.«sum_[J_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#sum([J)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.l2i,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«sum_[J_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([J)I" _root_.spec.NamesOverloadArrayKt.«sum_[J_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([[I)I" _root_.spec.NamesOverloadArrayKt.«sum_[[I_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([[I)I" _root_.spec.NamesOverloadArrayKt.«sum_[[I_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#sum([[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«sum_[[I_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([[I)I" _root_.spec.NamesOverloadArrayKt.«sum_[[I_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([I)I" _root_.spec.NamesOverloadArrayKt.«sum_[I_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([I)I" _root_.spec.NamesOverloadArrayKt.«sum_[I_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«sum_[I_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([I)I" _root_.spec.NamesOverloadArrayKt.«sum_[I_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([B)I" _root_.spec.NamesOverloadArrayKt.«sum_[B_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([B)I" _root_.spec.NamesOverloadArrayKt.«sum_[B_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#sum([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«sum_[B_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([B)I" _root_.spec.NamesOverloadArrayKt.«sum_[B_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([II)I" _root_.spec.NamesOverloadArrayKt.«sum_[II_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([II)I" _root_.spec.NamesOverloadArrayKt.«sum_[II_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#sum([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«sum_[II_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([II)I" _root_.spec.NamesOverloadArrayKt.«sum_[II_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" _root_.spec.NamesOverloadArrayKt.callAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" _root_.spec.NamesOverloadArrayKt.callAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.callAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#callAll([I[J[B[[I)I" _root_.spec.NamesOverloadArrayKt.callAll [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.nonnull 3), (.unshared 0), (.unshared 1), (.unshared 2), (.unshared 3), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 0 3), (.disjoint 1 2), (.disjoint 1 3), (.disjoint 2 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#twice([I)[I" _root_.spec.NamesOverloadArrayKt.«twice_[I_[I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#twice([I)[I" _root_.spec.NamesOverloadArrayKt.«twice_[I_[I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#twice([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«twice_[I_[I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([I)[I" _root_.spec.NamesOverloadArrayKt.«twice_[I_[I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#twice([J)[J" _root_.spec.NamesOverloadArrayKt.«twice_[J_[J» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#twice([J)[J" _root_.spec.NamesOverloadArrayKt.«twice_[J_[J» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#twice([J)[J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.lmul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«twice_[J_[J».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#twice([J)[J" _root_.spec.NamesOverloadArrayKt.«twice_[J_[J» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#callTwice([I[J)I" _root_.spec.NamesOverloadArrayKt.callTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#callTwice([I[J)I" _root_.spec.NamesOverloadArrayKt.callTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#callTwice([I[J)I"
-- tv-kinds: call.static,expr.alen,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.callTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#callTwice([I[J)I" _root_.spec.NamesOverloadArrayKt.callTwice [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([C)I" _root_.spec.NamesOverloadArrayKt.«sum_[C_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([C)I" _root_.spec.NamesOverloadArrayKt.«sum_[C_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#sum([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«sum_[C_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([C)I" _root_.spec.NamesOverloadArrayKt.«sum_[C_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([Z)I" _root_.spec.NamesOverloadArrayKt.«sum_[Z_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadArrayKt#sum([Z)I" _root_.spec.NamesOverloadArrayKt.«sum_[Z_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadArrayKt#sum([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.NamesOverloadArrayKt.«sum_[Z_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadArrayKt#sum([Z)I" _root_.spec.NamesOverloadArrayKt.«sum_[Z_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
