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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#difference([I)V:0" ["tricky.ArrPrefixSumKt#difference([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0") "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0") "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#difference([I)V:0") "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefix([I)V:0" ["tricky.ArrPrefixSumKt#prefix([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0") "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0") "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefix([I)V:0") "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0" ["tricky.ArrPrefixSumKt#prefixBytes([B)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0") "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0") "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixBytes([B)V:0") "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0" ["tricky.ArrPrefixSumKt#prefixChars([C)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0") "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0") "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixChars([C)V:0") "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0" ["tricky.ArrPrefixSumKt#prefixExclusive([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0") "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0") "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixExclusive([I)I:0") "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0" ["tricky.ArrPrefixSumKt#prefixInto([I[J)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0") "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0") "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixInto([I[J)V:0") "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0" ["tricky.ArrPrefixSumKt#prefixLong([J)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0") "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0") "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixLong([J)V:0") "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0" ["tricky.ArrPrefixSumKt#prefixRows([[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0") "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0") "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixRows([[I)V:0") "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0" ["tricky.ArrPrefixSumKt#prefixShorts([S)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0") "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0") "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#prefixShorts([S)V:0") "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSumKt#suffix([I)V:0" ["tricky.ArrPrefixSumKt#suffix([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0") "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0") "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSumKt#suffix([I)V:0") "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.difference.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.difference.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.difference.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.«prefix».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.«prefix».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.«prefix».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixChars.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixChars.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixChars.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixExclusive.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixExclusive.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixExclusive.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixInto.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixRows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixRows.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixRows.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixRows.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixShorts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.prefixShorts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.prefixShorts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.suffix.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSumKt.suffix.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSumKt.suffix.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V" _root_.tricky.ArrPrefixSumKt.difference

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V" _root_.tricky.ArrPrefixSumKt.«prefix»

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V" _root_.tricky.ArrPrefixSumKt.prefixBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V" _root_.tricky.ArrPrefixSumKt.prefixChars

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I" _root_.tricky.ArrPrefixSumKt.prefixExclusive

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V" _root_.tricky.ArrPrefixSumKt.prefixInto

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V" _root_.tricky.ArrPrefixSumKt.prefixLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V" _root_.tricky.ArrPrefixSumKt.prefixRows

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V" _root_.tricky.ArrPrefixSumKt.prefixShorts

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V" _root_.tricky.ArrPrefixSumKt.suffix

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#difference([I)V" _root_.tricky.ArrPrefixSumKt.difference _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#difference([I)V" _root_.tricky.ArrPrefixSumKt.difference _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#difference([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.difference.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#difference([I)V" _root_.tricky.ArrPrefixSumKt.difference [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefix([I)V" _root_.tricky.ArrPrefixSumKt.«prefix» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefix([I)V" _root_.tricky.ArrPrefixSumKt.«prefix» _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefix([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.«prefix».tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefix([I)V" _root_.tricky.ArrPrefixSumKt.«prefix» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixBytes([B)V" _root_.tricky.ArrPrefixSumKt.prefixBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixBytes([B)V" _root_.tricky.ArrPrefixSumKt.prefixBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefixBytes([B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.prefixBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixBytes([B)V" _root_.tricky.ArrPrefixSumKt.prefixBytes [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixChars([C)V" _root_.tricky.ArrPrefixSumKt.prefixChars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixChars([C)V" _root_.tricky.ArrPrefixSumKt.prefixChars _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefixChars([C)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.prefixChars.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixChars([C)V" _root_.tricky.ArrPrefixSumKt.prefixChars [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixExclusive([I)I" _root_.tricky.ArrPrefixSumKt.prefixExclusive _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixExclusive([I)I" _root_.tricky.ArrPrefixSumKt.prefixExclusive _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefixExclusive([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.prefixExclusive.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixExclusive([I)I" _root_.tricky.ArrPrefixSumKt.prefixExclusive [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixInto([I[J)V" _root_.tricky.ArrPrefixSumKt.prefixInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixInto([I[J)V" _root_.tricky.ArrPrefixSumKt.prefixInto _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefixInto([I[J)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.prefixInto.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixInto([I[J)V" _root_.tricky.ArrPrefixSumKt.prefixInto [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixLong([J)V" _root_.tricky.ArrPrefixSumKt.prefixLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixLong([J)V" _root_.tricky.ArrPrefixSumKt.prefixLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefixLong([J)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.prefixLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixLong([J)V" _root_.tricky.ArrPrefixSumKt.prefixLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixRows([[I)V" _root_.tricky.ArrPrefixSumKt.prefixRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixRows([[I)V" _root_.tricky.ArrPrefixSumKt.prefixRows _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefixRows([[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.prefixRows.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixRows([[I)V" _root_.tricky.ArrPrefixSumKt.prefixRows [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixShorts([S)V" _root_.tricky.ArrPrefixSumKt.prefixShorts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#prefixShorts([S)V" _root_.tricky.ArrPrefixSumKt.prefixShorts _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#prefixShorts([S)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.prefixShorts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#prefixShorts([S)V" _root_.tricky.ArrPrefixSumKt.prefixShorts [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#suffix([I)V" _root_.tricky.ArrPrefixSumKt.suffix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSumKt#suffix([I)V" _root_.tricky.ArrPrefixSumKt.suffix _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSumKt#suffix([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSumKt.suffix.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSumKt#suffix([I)V" _root_.tricky.ArrPrefixSumKt.suffix [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
