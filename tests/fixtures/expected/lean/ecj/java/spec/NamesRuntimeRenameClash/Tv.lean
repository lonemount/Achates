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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0" ["spec.NamesRuntimeRenameClash#boolPair(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0") "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0") "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#boolPair(II)I:0") "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0" ["spec.NamesRuntimeRenameClash#bothLocals(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0") "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0") "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bothLocals(II)I:0") "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_active_leaf "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0" ["spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0") "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0") "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J:0") "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0" ["spec.NamesRuntimeRenameClash#javaDivision(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0") "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0") "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaDivision(II)I:0") "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0" ["spec.NamesRuntimeRenameClash#javaPair(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0") "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0") "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaPair(II)I:0") "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_active_leaf "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0" ["spec.NamesRuntimeRenameClash#javaTriple(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0") "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0") "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#javaTriple(III)I:0") "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_active_leaf "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0" ["spec.NamesRuntimeRenameClash#localAndParam(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0") "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0") "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeRenameClash#localAndParam(JJ)J:0") "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I" _root_.spec.NamesRuntimeRenameClash.boolPair

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I" _root_.spec.NamesRuntimeRenameClash.bothLocals

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J" _root_.spec.NamesRuntimeRenameClash.bridgeChain

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I" _root_.spec.NamesRuntimeRenameClash.javaDivision

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I" _root_.spec.NamesRuntimeRenameClash.javaPair

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I" _root_.spec.NamesRuntimeRenameClash.javaTriple

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J" _root_.spec.NamesRuntimeRenameClash.localAndParam

-- tv-method: "spec.NamesRuntimeRenameClash#boolPair(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeRenameClash.boolPair.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeRenameClash#boolPair(II)I" _root_.spec.NamesRuntimeRenameClash.boolPair [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeRenameClash#bothLocals(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeRenameClash.bothLocals.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeRenameClash#bothLocals(II)I" _root_.spec.NamesRuntimeRenameClash.bothLocals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesRuntimeRenameClash.bridgeChain.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeRenameClash#bridgeChain(JJJ)J" _root_.spec.NamesRuntimeRenameClash.bridgeChain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeRenameClash#javaDivision(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeRenameClash.javaDivision.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaDivision(II)I" _root_.spec.NamesRuntimeRenameClash.javaDivision [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeRenameClash#javaPair(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeRenameClash.javaPair.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaPair(II)I" _root_.spec.NamesRuntimeRenameClash.javaPair [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeRenameClash#javaTriple(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeRenameClash.javaTriple.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeRenameClash#javaTriple(III)I" _root_.spec.NamesRuntimeRenameClash.javaTriple [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeRenameClash#localAndParam(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesRuntimeRenameClash.localAndParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeRenameClash#localAndParam(JJ)J" _root_.spec.NamesRuntimeRenameClash.localAndParam [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
