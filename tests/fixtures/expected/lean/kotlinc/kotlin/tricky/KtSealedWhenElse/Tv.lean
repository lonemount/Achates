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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Circle"

achates_tv_class_position _root_.Ir.doc "tricky.Circle"

achates_tv_word_vertex _root_.Ir.doc "tricky.Circle"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Empty"

achates_tv_class_position _root_.Ir.doc "tricky.Empty"

achates_tv_word_vertex _root_.Ir.doc "tricky.Empty"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Rect"

achates_tv_class_position _root_.Ir.doc "tricky.Rect"

achates_tv_word_vertex _root_.Ir.doc "tricky.Rect"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Shape"

achates_tv_class_position _root_.Ir.doc "tricky.Shape"

achates_tv_word_vertex _root_.Ir.doc "tricky.Shape"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Circle"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Empty"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Rect"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Shape"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0" ["tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0") "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0") "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I:0") "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_active_leaf "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0" ["tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I" (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I:0") "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_words _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "tricky.Shape"

achates_tv_subclass_index _root_.Ir.doc "tricky.Shape"

achates_tv_class_node_index _root_.Ir.doc "tricky.Shape"

achates_tv_class_last _root_.Ir.doc "tricky.Shape"

achates_tv_tree_root _root_.Ir.doc "tricky.Shape"

achates_tv_class_fields _root_.Ir.doc "tricky.Shape"

achates_tv_class_names _root_.Ir.doc "tricky.Shape"

achates_tv_class_chain _root_.Ir.doc "tricky.Circle"

achates_tv_subclass_index _root_.Ir.doc "tricky.Circle"

achates_tv_class_node_index _root_.Ir.doc "tricky.Circle"

achates_tv_class_last _root_.Ir.doc "tricky.Circle"

achates_tv_tree_root _root_.Ir.doc "tricky.Circle"

achates_tv_class_fields _root_.Ir.doc "tricky.Circle"

achates_tv_class_names _root_.Ir.doc "tricky.Circle"

achates_tv_class_chain _root_.Ir.doc "tricky.Empty"

achates_tv_subclass_index _root_.Ir.doc "tricky.Empty"

achates_tv_class_node_index _root_.Ir.doc "tricky.Empty"

achates_tv_class_last _root_.Ir.doc "tricky.Empty"

achates_tv_tree_root _root_.Ir.doc "tricky.Empty"

achates_tv_class_fields _root_.Ir.doc "tricky.Empty"

achates_tv_class_names _root_.Ir.doc "tricky.Empty"

achates_tv_class_chain _root_.Ir.doc "tricky.Rect"

achates_tv_subclass_index _root_.Ir.doc "tricky.Rect"

achates_tv_class_node_index _root_.Ir.doc "tricky.Rect"

achates_tv_class_last _root_.Ir.doc "tricky.Rect"

achates_tv_tree_root _root_.Ir.doc "tricky.Rect"

achates_tv_class_fields _root_.Ir.doc "tricky.Rect"

achates_tv_class_names _root_.Ir.doc "tricky.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "tricky.Rect"

achates_tv_variants _root_.Ir.doc "tricky.Empty"

achates_tv_variants _root_.Ir.doc "tricky.Circle"

achates_tv_permits_begin _root_.Ir.doc "tricky.Shape"

achates_tv_permits_visit _root_.Ir.doc "tricky.Shape" 0 "tricky.Circle"

achates_tv_permits_visit _root_.Ir.doc "tricky.Shape" 1 "tricky.Empty"

achates_tv_permits_visit _root_.Ir.doc "tricky.Shape" 2 "tricky.Rect"

achates_tv_permits_end _root_.Ir.doc "tricky.Shape" 3

achates_tv_permits_finish _root_.Ir.doc "tricky.Shape" 2 "tricky.Rect"

achates_tv_permits_finish _root_.Ir.doc "tricky.Shape" 1 "tricky.Empty"

achates_tv_permits_finish _root_.Ir.doc "tricky.Shape" 0 "tricky.Circle"

achates_tv_variants _root_.Ir.doc "tricky.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Circle"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Empty"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Rect"

achates_tv_variant_selected _root_.Ir.doc "tricky.Circle"

achates_tv_variant_selected _root_.Ir.doc "tricky.Empty"

achates_tv_variant_selected _root_.Ir.doc "tricky.Rect"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Shape"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Empty"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Empty"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Rect"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Rect"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "tricky.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "tricky.Empty")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "tricky.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 3)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Shape"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "tricky.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "tricky.Empty")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "tricky.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 3)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "tricky.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Shape"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "tricky.Shape"

achates_tv_value_fields _root_.Ir.doc "tricky.Circle"

achates_tv_value_fields _root_.Ir.doc "tricky.Empty"

achates_tv_value_fields _root_.Ir.doc "tricky.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Circle"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Empty"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Rect"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Shape" (achates_tv_variant_values% _root_.Ir.doc "tricky.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "tricky.Shape" (achates_tv_variant_values% _root_.Ir.doc "tricky.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Shape" (achates_tv_variant_values% _root_.Ir.doc "tricky.Shape")

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtSealedWhenElseKt.inLoop.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guard

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guardNoSubject

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIs

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIsElse

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I" _root_.tricky.KtSealedWhenElseKt.inLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.noSubjectOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.notIs

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArm

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArmObject

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.twoParams

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guard _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guard _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,op.icmple,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.guard.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guard [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guardNoSubject _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guardNoSubject _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpgt,op.icmpne,place.field,place.local,sealed,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.guardNoSubject.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.guardNoSubject [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.ifIs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIs [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIsElse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIsElse _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,narrow,op.icmpeq,op.imul,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.ifIsElse.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.ifIsElse [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I" _root_.tricky.KtSealedWhenElseKt.inLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I" _root_.tricky.KtSealedWhenElseKt.inLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,narrow,op.iadd,op.icmpge,op.icmpne,place.field,place.local,sealed,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.inLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I" _root_.tricky.KtSealedWhenElseKt.inLoop [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.noSubjectOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.noSubjectOne _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.noSubjectOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.noSubjectOne [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.notIs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.notIs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpne,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.notIs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.notIs [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArm _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArm _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.oneArm.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArm [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArmObject _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArmObject _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,op.icmpeq,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.oneArmObject.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.oneArmObject [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.twoParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.twoParams _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,op.icmpeq,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtSealedWhenElseKt.twoParams.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I" _root_.tricky.KtSealedWhenElseKt.twoParams [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
