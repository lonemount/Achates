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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#aioobe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#arith(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#arrayStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#exception(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#illegalArg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#illegalState(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#ioobe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#negSize(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#npe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#runtime(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#throwable(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowJdk#unsupported(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#aioobe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#arith(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#arrayStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#exception(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#illegalArg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#illegalState(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#ioobe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#negSize(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#npe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#runtime(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#throwable(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowJdk#unsupported(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#aioobe(I)I:0" ["spec.ThrowJdk#aioobe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0") "spec.ThrowJdk#aioobe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I" (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I" (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0") "spec.ThrowJdk#aioobe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#aioobe(I)I:0") "spec.ThrowJdk#aioobe(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#arith(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#arith(I)I:0" ["spec.ThrowJdk#arith(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0") "spec.ThrowJdk#arith(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#arith(I)I") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#arith(I)I" (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#arith(I)I" (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#arith(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#arith(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#arith(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0") "spec.ThrowJdk#arith(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arith(I)I:0") "spec.ThrowJdk#arith(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#arith(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#arrayStore(I)I:0" ["spec.ThrowJdk#arrayStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0") "spec.ThrowJdk#arrayStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I" (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I" (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0") "spec.ThrowJdk#arrayStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#arrayStore(I)I:0") "spec.ThrowJdk#arrayStore(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#exception(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#exception(I)I:0" ["spec.ThrowJdk#exception(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0") "spec.ThrowJdk#exception(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#exception(I)I") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#exception(I)I" (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#exception(I)I" (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#exception(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#exception(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#exception(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0") "spec.ThrowJdk#exception(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#exception(I)I:0") "spec.ThrowJdk#exception(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#exception(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#illegalArg(I)I:0" ["spec.ThrowJdk#illegalArg(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0") "spec.ThrowJdk#illegalArg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I" (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I" (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0") "spec.ThrowJdk#illegalArg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalArg(I)I:0") "spec.ThrowJdk#illegalArg(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#illegalState(I)I:0" ["spec.ThrowJdk#illegalState(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0") "spec.ThrowJdk#illegalState(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I" (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I" (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0") "spec.ThrowJdk#illegalState(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#illegalState(I)I:0") "spec.ThrowJdk#illegalState(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#ioobe(I)I:0" ["spec.ThrowJdk#ioobe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0") "spec.ThrowJdk#ioobe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I" (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I" (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0") "spec.ThrowJdk#ioobe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#ioobe(I)I:0") "spec.ThrowJdk#ioobe(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#negSize(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#negSize(I)I:0" ["spec.ThrowJdk#negSize(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0") "spec.ThrowJdk#negSize(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#negSize(I)I") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#negSize(I)I" (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#negSize(I)I" (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#negSize(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#negSize(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#negSize(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0") "spec.ThrowJdk#negSize(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#negSize(I)I:0") "spec.ThrowJdk#negSize(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#negSize(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#npe(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#npe(I)I:0" ["spec.ThrowJdk#npe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0") "spec.ThrowJdk#npe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#npe(I)I") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#npe(I)I" (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#npe(I)I" (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#npe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#npe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#npe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0") "spec.ThrowJdk#npe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#npe(I)I:0") "spec.ThrowJdk#npe(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#npe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#runtime(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#runtime(I)I:0" ["spec.ThrowJdk#runtime(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0") "spec.ThrowJdk#runtime(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#runtime(I)I") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#runtime(I)I" (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#runtime(I)I" (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#runtime(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#runtime(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#runtime(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0") "spec.ThrowJdk#runtime(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#runtime(I)I:0") "spec.ThrowJdk#runtime(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#runtime(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#throwable(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#throwable(I)I:0" ["spec.ThrowJdk#throwable(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0") "spec.ThrowJdk#throwable(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#throwable(I)I") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#throwable(I)I" (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#throwable(I)I" (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#throwable(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#throwable(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#throwable(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0") "spec.ThrowJdk#throwable(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#throwable(I)I:0") "spec.ThrowJdk#throwable(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#throwable(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I"

achates_tv_active_leaf "active:spec.ThrowJdk#unsupported(I)I:0" ["spec.ThrowJdk#unsupported(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0") "spec.ThrowJdk#unsupported(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I" (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I" (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0") "spec.ThrowJdk#unsupported(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowJdk#unsupported(I)I:0") "spec.ThrowJdk#unsupported(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArithmeticException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArrayStoreException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Exception"

achates_tv_class_position _root_.Ir.doc "java.lang.Exception"

achates_tv_class_chain _root_.Ir.doc "java.lang.Exception"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Exception"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Exception"

achates_tv_class_last _root_.Ir.doc "java.lang.Exception"

achates_tv_tree_root _root_.Ir.doc "java.lang.Exception"

achates_tv_class_fields _root_.Ir.doc "java.lang.Exception"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalArgumentException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalStateException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IndexOutOfBoundsException"

achates_tv_class_position _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_last _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.NegativeArraySizeException"

achates_tv_class_position _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_class_last _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.NullPointerException"

achates_tv_class_position _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_chain _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_last _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_tree_root _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_fields _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.RuntimeException"

achates_tv_class_position _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_last _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Throwable"

achates_tv_class_position _root_.Ir.doc "java.lang.Throwable"

achates_tv_class_chain _root_.Ir.doc "java.lang.Throwable"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Throwable"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Throwable"

achates_tv_class_last _root_.Ir.doc "java.lang.Throwable"

achates_tv_tree_root _root_.Ir.doc "java.lang.Throwable"

achates_tv_class_fields _root_.Ir.doc "java.lang.Throwable"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.UnsupportedOperationException"

achates_tv_class_position _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_chain _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_last _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_tree_root _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_fields _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Exception"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Throwable"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArrayStoreException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArrayStoreException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.Exception"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.Exception"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.NegativeArraySizeException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.NegativeArraySizeException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.NullPointerException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.NullPointerException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.RuntimeException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.RuntimeException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.Throwable"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.Throwable"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.UnsupportedOperationException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.UnsupportedOperationException"

achates_tv_exception _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_exception _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_exception _root_.Ir.doc "java.lang.ArrayStoreException"

achates_tv_exception _root_.Ir.doc "java.lang.Exception"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_exception _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_exception _root_.Ir.doc "java.lang.NegativeArraySizeException"

achates_tv_exception _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_exception _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_exception _root_.Ir.doc "java.lang.Throwable"

achates_tv_exception _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I" _root_.spec.ThrowJdk.aioobe

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#arith(I)I" _root_.spec.ThrowJdk.arith

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I" _root_.spec.ThrowJdk.arrayStore

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#exception(I)I" _root_.spec.ThrowJdk.exception

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I" _root_.spec.ThrowJdk.illegalArg

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I" _root_.spec.ThrowJdk.illegalState

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I" _root_.spec.ThrowJdk.ioobe

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#negSize(I)I" _root_.spec.ThrowJdk.negSize

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#npe(I)I" _root_.spec.ThrowJdk.npe

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#runtime(I)I" _root_.spec.ThrowJdk.runtime

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#throwable(I)I" _root_.spec.ThrowJdk.throwable

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I" _root_.spec.ThrowJdk.unsupported

-- tv-method: "spec.ThrowJdk#aioobe(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.aioobe.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#aioobe(I)I" _root_.spec.ThrowJdk.aioobe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#arith(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.arith.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#arith(I)I" _root_.spec.ThrowJdk.arith [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#arrayStore(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.arrayStore.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#arrayStore(I)I" _root_.spec.ThrowJdk.arrayStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#exception(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.exception.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#exception(I)I" _root_.spec.ThrowJdk.exception [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#illegalArg(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.illegalArg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#illegalArg(I)I" _root_.spec.ThrowJdk.illegalArg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#illegalState(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.illegalState.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#illegalState(I)I" _root_.spec.ThrowJdk.illegalState [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#ioobe(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.ioobe.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#ioobe(I)I" _root_.spec.ThrowJdk.ioobe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#negSize(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.negSize.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#negSize(I)I" _root_.spec.ThrowJdk.negSize [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#npe(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.npe.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#npe(I)I" _root_.spec.ThrowJdk.npe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#runtime(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.runtime.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#runtime(I)I" _root_.spec.ThrowJdk.runtime [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#throwable(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.throwable.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#throwable(I)I" _root_.spec.ThrowJdk.throwable [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowJdk#unsupported(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowJdk.unsupported.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowJdk#unsupported(I)I" _root_.spec.ThrowJdk.unsupported [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
