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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0" ["tricky.TrickyCompoundLongInt#addIntToLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0") "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0") "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addIntToLong(JI)J:0") "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0" ["tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0") "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0") "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#addLongToInt(IJ)I:0") "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0" ["tricky.TrickyCompoundLongInt#andLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0") "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0") "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#andLong(IJ)I:0") "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0" ["tricky.TrickyCompoundLongInt#chain(IJI)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0") "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0") "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#chain(IJI)I:0") "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0" ["tricky.TrickyCompoundLongInt#divByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#divByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0" ["tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0") "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0") "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J:0") "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0" ["tricky.TrickyCompoundLongInt#longMulInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0") "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0") "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longMulInt(JI)J:0") "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0" ["tricky.TrickyCompoundLongInt#longXorInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0") "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0") "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#longXorInt(JI)J:0") "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0" ["tricky.TrickyCompoundLongInt#mulByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#mulByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0" ["tricky.TrickyCompoundLongInt#orLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0") "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0") "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#orLong(IJ)I:0") "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0" ["tricky.TrickyCompoundLongInt#remByLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#remByLong(IJ)I:0") "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0" ["tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0") "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0") "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I:0") "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_active_leaf "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0" ["tricky.TrickyCompoundLongInt#xorLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0") "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I" (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0") "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCompoundLongInt#xorLong(IJ)I:0") "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J" _root_.tricky.TrickyCompoundLongInt.addIntToLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I" _root_.tricky.TrickyCompoundLongInt.addLongToInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.andLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I" _root_.tricky.TrickyCompoundLongInt.chain

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.divByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J" _root_.tricky.TrickyCompoundLongInt.intOperandsWiden

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J" _root_.tricky.TrickyCompoundLongInt.longMulInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J" _root_.tricky.TrickyCompoundLongInt.longXorInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.mulByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.orLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.remByLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I" _root_.tricky.TrickyCompoundLongInt.subLongFromInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.xorLong

-- tv-method: "tricky.TrickyCompoundLongInt#addIntToLong(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.addIntToLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#addIntToLong(JI)J" _root_.tricky.TrickyCompoundLongInt.addIntToLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.addLongToInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I" _root_.tricky.TrickyCompoundLongInt.addLongToInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#andLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.land,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.andLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#andLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.andLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#chain(IJI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.chain.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#chain(IJI)I" _root_.tricky.TrickyCompoundLongInt.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#divByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.ldiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.divByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#divByLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.divByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.imul,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.intOperandsWiden.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J" _root_.tricky.TrickyCompoundLongInt.intOperandsWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#longMulInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.longMulInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#longMulInt(JI)J" _root_.tricky.TrickyCompoundLongInt.longMulInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#longXorInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.longXorInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#longXorInt(JI)J" _root_.tricky.TrickyCompoundLongInt.longXorInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#mulByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lmul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.mulByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#mulByLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.mulByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#orLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.orLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#orLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.orLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#remByLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.remByLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#remByLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.remByLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lsub,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.subLongFromInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I" _root_.tricky.TrickyCompoundLongInt.subLongFromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCompoundLongInt#xorLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCompoundLongInt.xorLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCompoundLongInt#xorLong(IJ)I" _root_.tricky.TrickyCompoundLongInt.xorLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
