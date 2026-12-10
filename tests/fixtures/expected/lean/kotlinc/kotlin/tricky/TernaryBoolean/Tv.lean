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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_active_leaf "active:tricky.TernaryBooleanKt#asInt(Z)I:0" ["tricky.TernaryBooleanKt#asInt(Z)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0") "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I" (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I" (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0") "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#asInt(Z)I:0") "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_active_leaf "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0" ["tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0") "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0") "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z:0") "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_words _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_active_leaf "active:tricky.TernaryBooleanKt#negated(Z)Z:0" ["tricky.TernaryBooleanKt#negated(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0") "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0") "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#negated(Z)Z:0") "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_words _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_active_leaf "active:tricky.TernaryBooleanKt#nonZero(J)Z:0" ["tricky.TernaryBooleanKt#nonZero(J)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0") "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0") "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#nonZero(J)Z:0") "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_words _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_active_leaf "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0" ["tricky.TernaryBooleanKt#pick(ZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0") "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0") "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#pick(ZZZ)Z:0") "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_active_leaf "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0" ["tricky.TernaryBooleanKt#positiveOrEven(I)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0") "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z" (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0") "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#positiveOrEven(I)Z:0") "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_words _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_active_leaf "active:tricky.TernaryBooleanKt#viaLocal(II)I:0" ["tricky.TernaryBooleanKt#viaLocal(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0") "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I" (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I" (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0") "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryBooleanKt#viaLocal(II)I:0") "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I" _root_.tricky.TernaryBooleanKt.asInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z" _root_.tricky.TernaryBooleanKt.lessOrGreater

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z" _root_.tricky.TernaryBooleanKt.negated

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z" _root_.tricky.TernaryBooleanKt.nonZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z" _root_.tricky.TernaryBooleanKt.pick

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z" _root_.tricky.TernaryBooleanKt.positiveOrEven

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I" _root_.tricky.TernaryBooleanKt.viaLocal

-- tv-method: "tricky.TernaryBooleanKt#asInt(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryBooleanKt.asInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryBooleanKt#asInt(Z)I" _root_.tricky.TernaryBooleanKt.asInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpge,op.icmple,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryBooleanKt.lessOrGreater.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryBooleanKt#lessOrGreater(IIZ)Z" _root_.tricky.TernaryBooleanKt.lessOrGreater [] [(.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryBooleanKt#negated(Z)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryBooleanKt.negated.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryBooleanKt#negated(Z)Z" _root_.tricky.TernaryBooleanKt.negated [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryBooleanKt#nonZero(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.TernaryBooleanKt.nonZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryBooleanKt#nonZero(J)Z" _root_.tricky.TernaryBooleanKt.nonZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryBooleanKt#pick(ZZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryBooleanKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryBooleanKt#pick(ZZZ)Z" _root_.tricky.TernaryBooleanKt.pick [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryBooleanKt#positiveOrEven(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.icmpne,op.irem,op.toBool,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryBooleanKt.positiveOrEven.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryBooleanKt#positiveOrEven(I)Z" _root_.tricky.TernaryBooleanKt.positiveOrEven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryBooleanKt#viaLocal(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryBooleanKt.viaLocal.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryBooleanKt#viaLocal(II)I" _root_.tricky.TernaryBooleanKt.viaLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
