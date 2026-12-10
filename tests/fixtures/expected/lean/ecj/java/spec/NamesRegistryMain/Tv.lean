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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRegistryMain#Main(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRegistryMain#Registry(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRegistryMain#main(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRegistryMain#params(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRegistryMain#registry(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRegistryMain#registry2(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.main#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.registry#f(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRegistryMain#Main(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRegistryMain#Registry(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRegistryMain#main(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRegistryMain#params(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRegistryMain#registry(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRegistryMain#registry2(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.main#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.registry#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I"

achates_tv_active_leaf "active:spec.NamesRegistryMain#Main(I)I:0" ["spec.NamesRegistryMain#Main(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0") "spec.NamesRegistryMain#Main(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0") "spec.NamesRegistryMain#Main(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Main(I)I:0") "spec.NamesRegistryMain#Main(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I"

achates_tv_active_leaf "active:spec.NamesRegistryMain#Registry(I)I:0" ["spec.NamesRegistryMain#Registry(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0") "spec.NamesRegistryMain#Registry(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0") "spec.NamesRegistryMain#Registry(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#Registry(I)I:0") "spec.NamesRegistryMain#Registry(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRegistryMain#main(I)I"

achates_tv_active_leaf "active:spec.NamesRegistryMain#main(I)I:0" ["spec.NamesRegistryMain#main(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0") "spec.NamesRegistryMain#main(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRegistryMain#main(I)I") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRegistryMain#main(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRegistryMain#main(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRegistryMain#main(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRegistryMain#main(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRegistryMain#main(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0") "spec.NamesRegistryMain#main(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#main(I)I:0") "spec.NamesRegistryMain#main(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesRegistryMain#main(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRegistryMain#params(II)I"

achates_tv_active_leaf "active:spec.NamesRegistryMain#params(II)I:0" ["spec.NamesRegistryMain#params(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0") "spec.NamesRegistryMain#params(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRegistryMain#params(II)I") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRegistryMain#params(II)I" (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRegistryMain#params(II)I" (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRegistryMain#params(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRegistryMain#params(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRegistryMain#params(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0") "spec.NamesRegistryMain#params(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#params(II)I:0") "spec.NamesRegistryMain#params(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRegistryMain#params(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I"

achates_tv_active_leaf "active:spec.NamesRegistryMain#registry(II)I:0" ["spec.NamesRegistryMain#registry(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0") "spec.NamesRegistryMain#registry(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I" (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I" (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0") "spec.NamesRegistryMain#registry(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry(II)I:0") "spec.NamesRegistryMain#registry(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I"

achates_tv_active_leaf "active:spec.NamesRegistryMain#registry2(I)I:0" ["spec.NamesRegistryMain#registry2(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0") "spec.NamesRegistryMain#registry2(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I" (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0") "spec.NamesRegistryMain#registry2(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRegistryMain#registry2(I)I:0") "spec.NamesRegistryMain#registry2(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.main#f(I)I"

achates_tv_active_leaf "active:spec.main#f(I)I:0" ["spec.main#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.main#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.main#f(I)I:0") "spec.main#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.main#f(I)I") (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.main#f(I)I:0") (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.main#f(I)I" (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.main#f(I)I" (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.main#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.main#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.main#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.main#f(I)I:0") "spec.main#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.main#f(I)I:0") (achates_tv_active% "active:spec.main#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.main#f(I)I:0") "spec.main#f(I)I"

achates_tv_words _root_.Ir.doc "spec.main#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.registry#f(II)I"

achates_tv_active_leaf "active:spec.registry#f(II)I:0" ["spec.registry#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.registry#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.registry#f(II)I:0") "spec.registry#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.registry#f(II)I") (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.registry#f(II)I:0") (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.registry#f(II)I" (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.registry#f(II)I" (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.registry#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.registry#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.registry#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.registry#f(II)I:0") "spec.registry#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.registry#f(II)I:0") (achates_tv_active% "active:spec.registry#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.registry#f(II)I:0") "spec.registry#f(II)I"

achates_tv_words _root_.Ir.doc "spec.registry#f(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I" _root_.spec.NamesRegistryMain.Main

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I" _root_.spec.NamesRegistryMain.Registry

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRegistryMain#main(I)I" _root_.spec.NamesRegistryMain.main

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRegistryMain#params(II)I" _root_.spec.NamesRegistryMain.params

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I" _root_.spec.NamesRegistryMain.registry

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I" _root_.spec.NamesRegistryMain.registry2

achates_tv_scalar_entry _root_.Ir.doc "spec.main#f(I)I" _root_.spec.main.f

achates_tv_scalar_entry _root_.Ir.doc "spec.registry#f(II)I" _root_.spec.registry.f

-- tv-method: "spec.NamesRegistryMain#Main(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRegistryMain.Main.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRegistryMain#Main(I)I" _root_.spec.NamesRegistryMain.Main [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRegistryMain#Registry(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRegistryMain.Registry.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRegistryMain#Registry(I)I" _root_.spec.NamesRegistryMain.Registry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRegistryMain#main(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRegistryMain.main.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRegistryMain#main(I)I" _root_.spec.NamesRegistryMain.main [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRegistryMain#params(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRegistryMain.params.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRegistryMain#params(II)I" _root_.spec.NamesRegistryMain.params [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRegistryMain#registry(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRegistryMain.registry.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRegistryMain#registry(II)I" _root_.spec.NamesRegistryMain.registry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRegistryMain#registry2(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRegistryMain.registry2.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRegistryMain#registry2(I)I" _root_.spec.NamesRegistryMain.registry2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.main#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.main.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.main#f(I)I" _root_.spec.main.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.registry#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.registry.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.registry#f(II)I" _root_.spec.registry.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
