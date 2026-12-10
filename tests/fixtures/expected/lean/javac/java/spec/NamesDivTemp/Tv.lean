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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#localQ(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#nested(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#remNested(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#remR1(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#localQ(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#nested(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#remNested(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#remR1(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#laterLocal(II)I:0" ["spec.NamesDivTemp#laterLocal(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0") "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I" (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I" (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0") "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#laterLocal(II)I:0") "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#localQ(II)I:0" ["spec.NamesDivTemp#localQ(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0") "spec.NamesDivTemp#localQ(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I" (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I" (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0") "spec.NamesDivTemp#localQ(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#localQ(II)I:0") "spec.NamesDivTemp#localQ(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_active_leaf "active:spec.NamesDivTemp#longQ(JJ)J:0" ["spec.NamesDivTemp#longQ(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0") "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J" (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J" (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0") "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#longQ(JJ)J:0") "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#mixed(IIII)I:0" ["spec.NamesDivTemp#mixed(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0") "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I" (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I" (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0") "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#mixed(IIII)I:0") "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#nested(III)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#nested(III)I:0" ["spec.NamesDivTemp#nested(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0") "spec.NamesDivTemp#nested(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#nested(III)I") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#nested(III)I" (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#nested(III)I" (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#nested(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#nested(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#nested(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0") "spec.NamesDivTemp#nested(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#nested(III)I:0") "spec.NamesDivTemp#nested(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#nested(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#quotQ1(II)I:0" ["spec.NamesDivTemp#quotQ1(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0") "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I" (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I" (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0") "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#quotQ1(II)I:0") "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#remNested(III)I:0" ["spec.NamesDivTemp#remNested(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0") "spec.NamesDivTemp#remNested(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I" (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I" (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0") "spec.NamesDivTemp#remNested(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remNested(III)I:0") "spec.NamesDivTemp#remNested(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#remR1(II)I:0" ["spec.NamesDivTemp#remR1(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0") "spec.NamesDivTemp#remR1(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I" (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I" (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0") "spec.NamesDivTemp#remR1(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#remR1(II)I:0") "spec.NamesDivTemp#remR1(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#sameTwice(II)I:0" ["spec.NamesDivTemp#sameTwice(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0") "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I" (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I" (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0") "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#sameTwice(II)I:0") "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0" ["spec.NamesDivTemp#skipsTaken(IIIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0") "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I" (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I" (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0") "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#skipsTaken(IIIII)I:0") "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_active_leaf "active:spec.NamesDivTemp#twoDivs(IIII)I:0" ["spec.NamesDivTemp#twoDivs(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0") "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I" (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I" (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0") "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDivTemp#twoDivs(IIII)I:0") "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_words _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I" _root_.spec.NamesDivTemp.laterLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I" _root_.spec.NamesDivTemp.localQ

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J" _root_.spec.NamesDivTemp.longQ

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I" _root_.spec.NamesDivTemp.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#nested(III)I" _root_.spec.NamesDivTemp.nested

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I" _root_.spec.NamesDivTemp.quotQ1

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I" _root_.spec.NamesDivTemp.remNested

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I" _root_.spec.NamesDivTemp.remR1

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I" _root_.spec.NamesDivTemp.sameTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I" _root_.spec.NamesDivTemp.skipsTaken

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I" _root_.spec.NamesDivTemp.twoDivs

-- tv-method: "spec.NamesDivTemp#laterLocal(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.imul,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.laterLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#laterLocal(II)I" _root_.spec.NamesDivTemp.laterLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#localQ(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.localQ.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#localQ(II)I" _root_.spec.NamesDivTemp.localQ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#longQ(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,op.ldiv,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesDivTemp.longQ.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#longQ(JJ)J" _root_.spec.NamesDivTemp.longQ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#mixed(IIII)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.imul,op.irem,op.isub,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#mixed(IIII)I" _root_.spec.NamesDivTemp.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#nested(III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.nested.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#nested(III)I" _root_.spec.NamesDivTemp.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#quotQ1(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.quotQ1.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#quotQ1(II)I" _root_.spec.NamesDivTemp.quotQ1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#remNested(III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.remNested.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#remNested(III)I" _root_.spec.NamesDivTemp.remNested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#remR1(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.remR1.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#remR1(II)I" _root_.spec.NamesDivTemp.remR1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#sameTwice(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.sameTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#sameTwice(II)I" _root_.spec.NamesDivTemp.sameTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#skipsTaken(IIIII)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,op.isub,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.skipsTaken.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#skipsTaken(IIIII)I" _root_.spec.NamesDivTemp.skipsTaken [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDivTemp#twoDivs(IIII)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDivTemp.twoDivs.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDivTemp#twoDivs(IIII)I" _root_.spec.NamesDivTemp.twoDivs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
