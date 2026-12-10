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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#difference([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#difference([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#difference([I)V:0" ["tricky.ArrPrefixSum#difference([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0") "tricky.ArrPrefixSum#difference([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0") "tricky.ArrPrefixSum#difference([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#difference([I)V:0") "tricky.ArrPrefixSum#difference([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefix([I)V:0" ["tricky.ArrPrefixSum#prefix([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0") "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0") "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefix([I)V:0") "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefixBytes([B)V:0" ["tricky.ArrPrefixSum#prefixBytes([B)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0") "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0") "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixBytes([B)V:0") "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefixChars([C)V:0" ["tricky.ArrPrefixSum#prefixChars([C)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0") "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0") "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixChars([C)V:0") "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0" ["tricky.ArrPrefixSum#prefixExclusive([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0") "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0") "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixExclusive([I)I:0") "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0" ["tricky.ArrPrefixSum#prefixInto([I[J)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0") "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0") "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixInto([I[J)V:0") "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefixLong([J)V:0" ["tricky.ArrPrefixSum#prefixLong([J)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0") "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0") "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixLong([J)V:0") "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefixRows([[I)V:0" ["tricky.ArrPrefixSum#prefixRows([[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0") "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0") "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixRows([[I)V:0") "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#prefixShorts([S)V:0" ["tricky.ArrPrefixSum#prefixShorts([S)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0") "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V" (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0") "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#prefixShorts([S)V:0") "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_active_leaf "active:tricky.ArrPrefixSum#suffix([I)V:0" ["tricky.ArrPrefixSum#suffix([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0") "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V" (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0") "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrPrefixSum#suffix([I)V:0") "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.difference.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.difference.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.difference.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.«prefix».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.«prefix».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.«prefix».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixChars.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixChars.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixChars.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixExclusive.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixExclusive.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixExclusive.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixInto.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixRows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixRows.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixRows.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixRows.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixShorts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.prefixShorts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.prefixShorts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.suffix.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrPrefixSum.suffix.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrPrefixSum.suffix.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V" _root_.tricky.ArrPrefixSum.difference

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V" _root_.tricky.ArrPrefixSum.«prefix»

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V" _root_.tricky.ArrPrefixSum.prefixBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V" _root_.tricky.ArrPrefixSum.prefixChars

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I" _root_.tricky.ArrPrefixSum.prefixExclusive

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V" _root_.tricky.ArrPrefixSum.prefixInto

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V" _root_.tricky.ArrPrefixSum.prefixLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V" _root_.tricky.ArrPrefixSum.prefixRows

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V" _root_.tricky.ArrPrefixSum.prefixShorts

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V" _root_.tricky.ArrPrefixSum.suffix

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#difference([I)V" _root_.tricky.ArrPrefixSum.difference _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#difference([I)V" _root_.tricky.ArrPrefixSum.difference _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#difference([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.difference.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#difference([I)V" _root_.tricky.ArrPrefixSum.difference [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefix([I)V" _root_.tricky.ArrPrefixSum.«prefix» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefix([I)V" _root_.tricky.ArrPrefixSum.«prefix» _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefix([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.«prefix».tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefix([I)V" _root_.tricky.ArrPrefixSum.«prefix» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixBytes([B)V" _root_.tricky.ArrPrefixSum.prefixBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixBytes([B)V" _root_.tricky.ArrPrefixSum.prefixBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefixBytes([B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.prefixBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefixBytes([B)V" _root_.tricky.ArrPrefixSum.prefixBytes [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixChars([C)V" _root_.tricky.ArrPrefixSum.prefixChars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixChars([C)V" _root_.tricky.ArrPrefixSum.prefixChars _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefixChars([C)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.prefixChars.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefixChars([C)V" _root_.tricky.ArrPrefixSum.prefixChars [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixExclusive([I)I" _root_.tricky.ArrPrefixSum.prefixExclusive _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixExclusive([I)I" _root_.tricky.ArrPrefixSum.prefixExclusive _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefixExclusive([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.prefixExclusive.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefixExclusive([I)I" _root_.tricky.ArrPrefixSum.prefixExclusive [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixInto([I[J)V" _root_.tricky.ArrPrefixSum.prefixInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixInto([I[J)V" _root_.tricky.ArrPrefixSum.prefixInto _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefixInto([I[J)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.prefixInto.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefixInto([I[J)V" _root_.tricky.ArrPrefixSum.prefixInto [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixLong([J)V" _root_.tricky.ArrPrefixSum.prefixLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixLong([J)V" _root_.tricky.ArrPrefixSum.prefixLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefixLong([J)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.prefixLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefixLong([J)V" _root_.tricky.ArrPrefixSum.prefixLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixRows([[I)V" _root_.tricky.ArrPrefixSum.prefixRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixRows([[I)V" _root_.tricky.ArrPrefixSum.prefixRows _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefixRows([[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.prefixRows.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefixRows([[I)V" _root_.tricky.ArrPrefixSum.prefixRows [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixShorts([S)V" _root_.tricky.ArrPrefixSum.prefixShorts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#prefixShorts([S)V" _root_.tricky.ArrPrefixSum.prefixShorts _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#prefixShorts([S)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.prefixShorts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#prefixShorts([S)V" _root_.tricky.ArrPrefixSum.prefixShorts [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#suffix([I)V" _root_.tricky.ArrPrefixSum.suffix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrPrefixSum#suffix([I)V" _root_.tricky.ArrPrefixSum.suffix _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrPrefixSum#suffix([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrPrefixSum.suffix.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrPrefixSum#suffix([I)V" _root_.tricky.ArrPrefixSum.suffix [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
