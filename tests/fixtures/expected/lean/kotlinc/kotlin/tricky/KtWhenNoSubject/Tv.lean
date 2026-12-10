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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_active_leaf "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0" ["tricky.KtWhenNoSubjectKt#asStatement(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0") "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0") "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#asStatement(I)I:0") "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_active_leaf "active:tricky.KtWhenNoSubjectKt#classify(II)I:0" ["tricky.KtWhenNoSubjectKt#classify(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0") "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0") "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#classify(II)I:0") "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_active_leaf "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0" ["tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0") "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0") "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I:0") "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_active_leaf "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0" ["tricky.KtWhenNoSubjectKt#sideConditions(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0") "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0") "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sideConditions(JI)J:0") "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_words _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_active_leaf "active:tricky.KtWhenNoSubjectKt#sign(I)I:0" ["tricky.KtWhenNoSubjectKt#sign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0") "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0") "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#sign(I)I:0") "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_active_leaf "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0" ["tricky.KtWhenNoSubjectKt#signOwnLines(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0") "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I" (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0") "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenNoSubjectKt#signOwnLines(I)I:0") "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I" _root_.tricky.KtWhenNoSubjectKt.asStatement

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I" _root_.tricky.KtWhenNoSubjectKt.classify

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I" _root_.tricky.KtWhenNoSubjectKt.firstTrue

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J" _root_.tricky.KtWhenNoSubjectKt.sideConditions

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I" _root_.tricky.KtWhenNoSubjectKt.sign

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I" _root_.tricky.KtWhenNoSubjectKt.signOwnLines

-- tv-method: "tricky.KtWhenNoSubjectKt#asStatement(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpgt,op.icmple,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenNoSubjectKt.asStatement.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenNoSubjectKt#asStatement(I)I" _root_.tricky.KtWhenNoSubjectKt.asStatement [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenNoSubjectKt#classify(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,op.icmplt,op.icmpne,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenNoSubjectKt.classify.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenNoSubjectKt#classify(II)I" _root_.tricky.KtWhenNoSubjectKt.classify [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.KtWhenNoSubjectKt.firstTrue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I" _root_.tricky.KtWhenNoSubjectKt.firstTrue [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenNoSubjectKt#sideConditions(JI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.unop,op.i2l,op.icmpge,op.icmple,op.ladd,op.lcmp,op.lneg,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtWhenNoSubjectKt.sideConditions.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sideConditions(JI)J" _root_.tricky.KtWhenNoSubjectKt.sideConditions [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenNoSubjectKt#sign(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenNoSubjectKt.sign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenNoSubjectKt#sign(I)I" _root_.tricky.KtWhenNoSubjectKt.sign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenNoSubjectKt#signOwnLines(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenNoSubjectKt.signOwnLines.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenNoSubjectKt#signOwnLines(I)I" _root_.tricky.KtWhenNoSubjectKt.signOwnLines [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
