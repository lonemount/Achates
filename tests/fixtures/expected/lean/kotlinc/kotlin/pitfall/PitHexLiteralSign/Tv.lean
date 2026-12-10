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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0" ["pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0") "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0") "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J:0") "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0" ["pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0") "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0") "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#addMinLiteral(I)I:0") "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0" ["pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0") "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0") "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J:0") "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0" ["pitfall.PitHexLiteralSignKt#andIntMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0") "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0") "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andIntMin(J)J:0") "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0" ["pitfall.PitHexLiteralSignKt#andLongBit31(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0") "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0") "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongBit31(J)J:0") "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0" ["pitfall.PitHexLiteralSignKt#andLongLow32(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0") "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0") "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andLongLow32(J)J:0") "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0" ["pitfall.PitHexLiteralSignKt#andMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0") "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0") "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#andMax(I)I:0") "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0" ["pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0") "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0") "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intAllOnesWidened()J:0") "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0" ["pitfall.PitHexLiteralSignKt#intMinWidened()J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0") "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0") "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#intMinWidened()J:0") "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#longLow32()J:0" ["pitfall.PitHexLiteralSignKt#longLow32()J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0") "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0") "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#longLow32()J:0") "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0" ["pitfall.PitHexLiteralSignKt#orMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0") "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0") "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#orMin(I)I:0") "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0" ["pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0") "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0") "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorAllOnes(I)I:0") "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_active_leaf "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0" ["pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0") "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J" (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0") "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J:0") "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J" _root_.pitfall.PitHexLiteralSignKt.addLongMinLiteral

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I" _root_.pitfall.PitHexLiteralSignKt.addMinLiteral

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J" _root_.pitfall.PitHexLiteralSignKt.andIntAllOnes

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J" _root_.pitfall.PitHexLiteralSignKt.andIntMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J" _root_.pitfall.PitHexLiteralSignKt.andLongBit31

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J" _root_.pitfall.PitHexLiteralSignKt.andLongLow32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I" _root_.pitfall.PitHexLiteralSignKt.andMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J" _root_.pitfall.PitHexLiteralSignKt.intAllOnesWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J" _root_.pitfall.PitHexLiteralSignKt.intMinWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J" _root_.pitfall.PitHexLiteralSignKt.longLow32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I" _root_.pitfall.PitHexLiteralSignKt.orMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I" _root_.pitfall.PitHexLiteralSignKt.xorAllOnes

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J" _root_.pitfall.PitHexLiteralSignKt.xorLongAllOnes

-- tv-method: "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.addLongMinLiteral.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addLongMinLiteral(J)J" _root_.pitfall.PitHexLiteralSignKt.addLongMinLiteral [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.addMinLiteral.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#addMinLiteral(I)I" _root_.pitfall.PitHexLiteralSignKt.addMinLiteral [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.andIntAllOnes.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntAllOnes(J)J" _root_.pitfall.PitHexLiteralSignKt.andIntAllOnes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#andIntMin(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.andIntMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andIntMin(J)J" _root_.pitfall.PitHexLiteralSignKt.andIntMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#andLongBit31(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.andLongBit31.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongBit31(J)J" _root_.pitfall.PitHexLiteralSignKt.andLongBit31 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#andLongLow32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.andLongLow32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andLongLow32(J)J" _root_.pitfall.PitHexLiteralSignKt.andLongLow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#andMax(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.andMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#andMax(I)I" _root_.pitfall.PitHexLiteralSignKt.andMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.intAllOnesWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intAllOnesWidened()J" _root_.pitfall.PitHexLiteralSignKt.intAllOnesWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#intMinWidened()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.intMinWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#intMinWidened()J" _root_.pitfall.PitHexLiteralSignKt.intMinWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#longLow32()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.longLow32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#longLow32()J" _root_.pitfall.PitHexLiteralSignKt.longLow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#orMin(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.orMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#orMin(I)I" _root_.pitfall.PitHexLiteralSignKt.orMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.xorAllOnes.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorAllOnes(I)I" _root_.pitfall.PitHexLiteralSignKt.xorAllOnes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitHexLiteralSignKt.xorLongAllOnes.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitHexLiteralSignKt#xorLongAllOnes(J)J" _root_.pitfall.PitHexLiteralSignKt.xorLongAllOnes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
