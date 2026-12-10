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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0" ["tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0") "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0") "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J:0") "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0") "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0") "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I:0") "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#andLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#andLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0" ["tricky.TrickyCompoundLongIntKt#chain(IJI)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0") "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0") "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#chain(IJI)I:0") "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#divByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0" ["tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0") "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0") "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J:0") "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0" ["tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0") "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0") "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longMulInt(JI)J:0") "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0" ["tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0") "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0") "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#longXorInt(JI)J:0") "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#orLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#orLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#remByLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0") "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0") "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I:0") "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0" ["tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongIntKt#xorLong(IJ)I:0") "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J" _root_.tricky.TrickyCompoundLongIntKt.addIntToLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.addLongToInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.andLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I" _root_.tricky.TrickyCompoundLongIntKt.chain

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.divByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J" _root_.tricky.TrickyCompoundLongIntKt.intOperandsWiden

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J" _root_.tricky.TrickyCompoundLongIntKt.longMulInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J" _root_.tricky.TrickyCompoundLongIntKt.longXorInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.mulByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.orLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.remByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.subLongFromInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.xorLong

-- tv-method: "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.addIntToLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J" _root_.tricky.TrickyCompoundLongIntKt.addIntToLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.addLongToInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.addLongToInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#andLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.andLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#andLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.andLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#chain(IJI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.chain.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#chain(IJI)I" _root_.tricky.TrickyCompoundLongIntKt.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.divByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.divByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.imul,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.intOperandsWiden.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J" _root_.tricky.TrickyCompoundLongIntKt.intOperandsWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.longMulInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J" _root_.tricky.TrickyCompoundLongIntKt.longMulInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lxor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.longXorInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J" _root_.tricky.TrickyCompoundLongIntKt.longXorInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.mulByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.mulByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#orLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.orLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#orLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.orLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lrem,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.remByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.remByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.subLongFromInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.subLongFromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lxor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongIntKt.xorLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I" _root_.tricky.TrickyCompoundLongIntKt.xorLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
