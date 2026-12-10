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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#bothDeep(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#deepDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#divDeep(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#divPost(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#dupDiv(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#innerDiv(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.DeepDiv#remDeep(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#bothDeep(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#deepDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#divDeep(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#divPost(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#dupDiv(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#innerDiv(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.DeepDiv#remDeep(JJ)J"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#bothDeep(II)I"

achates_tv_active_leaf "active:p.DeepDiv#bothDeep(II)I:0" ["p.DeepDiv#bothDeep(II)I"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0") "p.DeepDiv#bothDeep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#bothDeep(II)I") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#bothDeep(II)I" (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#bothDeep(II)I" (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#bothDeep(II)I"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#bothDeep(II)I"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#bothDeep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0") "p.DeepDiv#bothDeep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#bothDeep(II)I:0") "p.DeepDiv#bothDeep(II)I"

achates_tv_words _root_.Ir.doc "p.DeepDiv#bothDeep(II)I"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#deepDiv(II)I"

achates_tv_active_leaf "active:p.DeepDiv#deepDiv(II)I:0" ["p.DeepDiv#deepDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0") "p.DeepDiv#deepDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#deepDiv(II)I") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#deepDiv(II)I" (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#deepDiv(II)I" (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#deepDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#deepDiv(II)I"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#deepDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0") "p.DeepDiv#deepDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#deepDiv(II)I:0") "p.DeepDiv#deepDiv(II)I"

achates_tv_words _root_.Ir.doc "p.DeepDiv#deepDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#divDeep(II)I"

achates_tv_active_leaf "active:p.DeepDiv#divDeep(II)I:0" ["p.DeepDiv#divDeep(II)I"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0") "p.DeepDiv#divDeep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#divDeep(II)I") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#divDeep(II)I" (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#divDeep(II)I" (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#divDeep(II)I"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#divDeep(II)I"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#divDeep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0") "p.DeepDiv#divDeep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeep(II)I:0") "p.DeepDiv#divDeep(II)I"

achates_tv_words _root_.Ir.doc "p.DeepDiv#divDeep(II)I"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_active_leaf "active:p.DeepDiv#divDeepDividendPost(II)I:0" ["p.DeepDiv#divDeepDividendPost(II)I"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0") "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I" (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I" (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0") "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divDeepDividendPost(II)I:0") "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_words _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#divPost(II)I"

achates_tv_active_leaf "active:p.DeepDiv#divPost(II)I:0" ["p.DeepDiv#divPost(II)I"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0") "p.DeepDiv#divPost(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#divPost(II)I") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#divPost(II)I" (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#divPost(II)I" (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#divPost(II)I"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#divPost(II)I"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#divPost(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0") "p.DeepDiv#divPost(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#divPost(II)I:0") "p.DeepDiv#divPost(II)I"

achates_tv_words _root_.Ir.doc "p.DeepDiv#divPost(II)I"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#dupDiv(I)I"

achates_tv_active_leaf "active:p.DeepDiv#dupDiv(I)I:0" ["p.DeepDiv#dupDiv(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0") "p.DeepDiv#dupDiv(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#dupDiv(I)I") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#dupDiv(I)I" (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#dupDiv(I)I" (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#dupDiv(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#dupDiv(I)I"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#dupDiv(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0") "p.DeepDiv#dupDiv(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#dupDiv(I)I:0") "p.DeepDiv#dupDiv(I)I"

achates_tv_words _root_.Ir.doc "p.DeepDiv#dupDiv(I)I"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#innerDiv(III)I"

achates_tv_active_leaf "active:p.DeepDiv#innerDiv(III)I:0" ["p.DeepDiv#innerDiv(III)I"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0") "p.DeepDiv#innerDiv(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#innerDiv(III)I") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#innerDiv(III)I" (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#innerDiv(III)I" (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#innerDiv(III)I"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#innerDiv(III)I"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#innerDiv(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0") "p.DeepDiv#innerDiv(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#innerDiv(III)I:0") "p.DeepDiv#innerDiv(III)I"

achates_tv_words _root_.Ir.doc "p.DeepDiv#innerDiv(III)I"

achates_tv_activation_root _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J"

achates_tv_active_leaf "active:p.DeepDiv#remDeep(JJ)J:0" ["p.DeepDiv#remDeep(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0") "p.DeepDiv#remDeep(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J" (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J" (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_reads _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J"

achates_tv_route_record _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0") "p.DeepDiv#remDeep(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.DeepDiv#remDeep(JJ)J:0") "p.DeepDiv#remDeep(JJ)J"

achates_tv_words _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#bothDeep(II)I" _root_.p.DeepDiv.bothDeep

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#deepDiv(II)I" _root_.p.DeepDiv.deepDiv

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#divDeep(II)I" _root_.p.DeepDiv.divDeep

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I" _root_.p.DeepDiv.divDeepDividendPost

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#divPost(II)I" _root_.p.DeepDiv.divPost

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#dupDiv(I)I" _root_.p.DeepDiv.dupDiv

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#innerDiv(III)I" _root_.p.DeepDiv.innerDiv

achates_tv_scalar_entry _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J" _root_.p.DeepDiv.remDeep

-- tv-method: "p.DeepDiv#bothDeep(II)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.idiv,op.ineg,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.DeepDiv.bothDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#bothDeep(II)I" _root_.p.DeepDiv.bothDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.DeepDiv#deepDiv(II)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.idiv,op.ineg,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.DeepDiv.deepDiv.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#deepDiv(II)I" _root_.p.DeepDiv.deepDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.DeepDiv#divDeep(II)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.idiv,op.ineg,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.DeepDiv.divDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#divDeep(II)I" _root_.p.DeepDiv.divDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.DeepDiv#divDeepDividendPost(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.idiv,op.ineg,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.DeepDiv.divDeepDividendPost.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#divDeepDividendPost(II)I" _root_.p.DeepDiv.divDeepDividendPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.DeepDiv#divPost(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.idiv,op.ineg,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.DeepDiv.divPost.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#divPost(II)I" _root_.p.DeepDiv.divPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.DeepDiv#dupDiv(I)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.idiv,op.ineg,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.DeepDiv.dupDiv.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#dupDiv(I)I" _root_.p.DeepDiv.dupDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.DeepDiv#innerDiv(III)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.idiv,op.ineg,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.DeepDiv.innerDiv.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#innerDiv(III)I" _root_.p.DeepDiv.innerDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.DeepDiv#remDeep(JJ)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.lneg,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem p.DeepDiv.remDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.DeepDiv#remDeep(JJ)J" _root_.p.DeepDiv.remDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
