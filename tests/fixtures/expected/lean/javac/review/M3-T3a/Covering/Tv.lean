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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#deepBelow([[[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#deepBeside([[[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#scalarWrite([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#slotLen([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#twoConsts([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#twoMovesConst([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Covering#wholeStays([[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#deepBelow([[[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#deepBeside([[[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#scalarWrite([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#slotLen([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#twoConsts([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#twoMovesConst([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#wholeStays([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#deepBelow([[[I)V"

achates_tv_active_leaf "active:review.Covering#deepBelow([[[I)V:0" ["review.Covering#deepBelow([[[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0") "review.Covering#deepBelow([[[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#deepBelow([[[I)V") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#deepBelow([[[I)V" (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#deepBelow([[[I)V" (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#deepBelow([[[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#deepBelow([[[I)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#deepBelow([[[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0") "review.Covering#deepBelow([[[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBelow([[[I)V:0") "review.Covering#deepBelow([[[I)V"

achates_tv_words _root_.Ir.doc "review.Covering#deepBelow([[[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#deepBeside([[[I)V"

achates_tv_active_leaf "active:review.Covering#deepBeside([[[I)V:0" ["review.Covering#deepBeside([[[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0") "review.Covering#deepBeside([[[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#deepBeside([[[I)V") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#deepBeside([[[I)V" (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#deepBeside([[[I)V" (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#deepBeside([[[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#deepBeside([[[I)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#deepBeside([[[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0") "review.Covering#deepBeside([[[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#deepBeside([[[I)V:0") "review.Covering#deepBeside([[[I)V"

achates_tv_words _root_.Ir.doc "review.Covering#deepBeside([[[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_active_leaf "active:review.Covering#rowThenMoveBeside([[II)V:0" ["review.Covering#rowThenMoveBeside([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0") "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V" (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V" (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0") "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#rowThenMoveBeside([[II)V:0") "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_words _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#scalarWrite([[II)V"

achates_tv_active_leaf "active:review.Covering#scalarWrite([[II)V:0" ["review.Covering#scalarWrite([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0") "review.Covering#scalarWrite([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#scalarWrite([[II)V") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#scalarWrite([[II)V" (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#scalarWrite([[II)V" (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#scalarWrite([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#scalarWrite([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#scalarWrite([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0") "review.Covering#scalarWrite([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#scalarWrite([[II)V:0") "review.Covering#scalarWrite([[II)V"

achates_tv_words _root_.Ir.doc "review.Covering#scalarWrite([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#slotLen([[I)V"

achates_tv_active_leaf "active:review.Covering#slotLen([[I)V:0" ["review.Covering#slotLen([[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#slotLen([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#slotLen([[I)V:0") "review.Covering#slotLen([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#slotLen([[I)V") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#slotLen([[I)V" (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#slotLen([[I)V" (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#slotLen([[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#slotLen([[I)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#slotLen([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0") "review.Covering#slotLen([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#slotLen([[I)V:0") "review.Covering#slotLen([[I)V"

achates_tv_words _root_.Ir.doc "review.Covering#slotLen([[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#twoConsts([[I)V"

achates_tv_active_leaf "active:review.Covering#twoConsts([[I)V:0" ["review.Covering#twoConsts([[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0") "review.Covering#twoConsts([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#twoConsts([[I)V") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#twoConsts([[I)V" (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#twoConsts([[I)V" (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#twoConsts([[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#twoConsts([[I)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#twoConsts([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0") "review.Covering#twoConsts([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoConsts([[I)V:0") "review.Covering#twoConsts([[I)V"

achates_tv_words _root_.Ir.doc "review.Covering#twoConsts([[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#twoMovesConst([[I)V"

achates_tv_active_leaf "active:review.Covering#twoMovesConst([[I)V:0" ["review.Covering#twoMovesConst([[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0") "review.Covering#twoMovesConst([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#twoMovesConst([[I)V") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#twoMovesConst([[I)V" (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#twoMovesConst([[I)V" (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#twoMovesConst([[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#twoMovesConst([[I)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#twoMovesConst([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0") "review.Covering#twoMovesConst([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#twoMovesConst([[I)V:0") "review.Covering#twoMovesConst([[I)V"

achates_tv_words _root_.Ir.doc "review.Covering#twoMovesConst([[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Covering#wholeStays([[II)V"

achates_tv_active_leaf "active:review.Covering#wholeStays([[II)V:0" ["review.Covering#wholeStays([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0") "review.Covering#wholeStays([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Covering#wholeStays([[II)V") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Covering#wholeStays([[II)V" (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Covering#wholeStays([[II)V" (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Covering#wholeStays([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Covering#wholeStays([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Covering#wholeStays([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0") "review.Covering#wholeStays([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Covering#wholeStays([[II)V:0") "review.Covering#wholeStays([[II)V"

achates_tv_words _root_.Ir.doc "review.Covering#wholeStays([[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#deepBelow([[[I)V" _root_.review.Covering.deepBelow

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#deepBeside([[[I)V" _root_.review.Covering.deepBeside

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V" _root_.review.Covering.rowThenMoveBeside

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#scalarWrite([[II)V" _root_.review.Covering.scalarWrite

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#slotLen([[I)V" _root_.review.Covering.slotLen

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#twoConsts([[I)V" _root_.review.Covering.twoConsts

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#twoMovesConst([[I)V" _root_.review.Covering.twoMovesConst

achates_tv_scalar_entry _root_.Ir.doc "review.Covering#wholeStays([[II)V" _root_.review.Covering.wholeStays

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#deepBelow([[[I)V" _root_.review.Covering.deepBelow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#deepBelow([[[I)V" _root_.review.Covering.deepBelow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#deepBelow([[[I)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.deepBelow.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#deepBelow([[[I)V" _root_.review.Covering.deepBelow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#deepBeside([[[I)V" _root_.review.Covering.deepBeside _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#deepBeside([[[I)V" _root_.review.Covering.deepBeside _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#deepBeside([[[I)V"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.deepBeside.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#deepBeside([[[I)V" _root_.review.Covering.deepBeside [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#rowThenMoveBeside([[II)V" _root_.review.Covering.rowThenMoveBeside _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#rowThenMoveBeside([[II)V" _root_.review.Covering.rowThenMoveBeside _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#rowThenMoveBeside([[II)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.rowThenMoveBeside.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#rowThenMoveBeside([[II)V" _root_.review.Covering.rowThenMoveBeside [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#scalarWrite([[II)V" _root_.review.Covering.scalarWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#scalarWrite([[II)V" _root_.review.Covering.scalarWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#scalarWrite([[II)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.scalarWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#scalarWrite([[II)V" _root_.review.Covering.scalarWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#slotLen([[I)V" _root_.review.Covering.slotLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#slotLen([[I)V" _root_.review.Covering.slotLen _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#slotLen([[I)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.slotLen.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#slotLen([[I)V" _root_.review.Covering.slotLen [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#twoConsts([[I)V" _root_.review.Covering.twoConsts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#twoConsts([[I)V" _root_.review.Covering.twoConsts _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#twoConsts([[I)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.twoConsts.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#twoConsts([[I)V" _root_.review.Covering.twoConsts [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#twoMovesConst([[I)V" _root_.review.Covering.twoMovesConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#twoMovesConst([[I)V" _root_.review.Covering.twoMovesConst _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#twoMovesConst([[I)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.twoMovesConst.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#twoMovesConst([[I)V" _root_.review.Covering.twoMovesConst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#wholeStays([[II)V" _root_.review.Covering.wholeStays _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Covering#wholeStays([[II)V" _root_.review.Covering.wholeStays _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Covering#wholeStays([[II)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Covering.wholeStays.tv : _root_.Sem.tv _root_.Ir.doc "review.Covering#wholeStays([[II)V" _root_.review.Covering.wholeStays [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
