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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#twice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#twice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#callMix(II)I:0" ["tricky.KtInlineFunKt#callMix(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0") "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I" (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I" (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0") "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callMix(II)I:0") "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#callTwice(I)I:0" ["tricky.KtInlineFunKt#callTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0") "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0") "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callTwice(I)I:0") "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#callWiden(IJ)J:0" ["tricky.KtInlineFunKt#callWiden(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0") "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J" (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J" (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0") "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#callWiden(IJ)J:0") "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0" ["tricky.KtInlineFunKt#inlineInArgument(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0") "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I" (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I" (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0") "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#inlineInArgument(II)I:0") "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#mixBits(II)I:0" ["tricky.KtInlineFunKt#mixBits(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0") "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I" (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I" (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0") "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#mixBits(II)I:0") "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#nestedTwice(I)I:0" ["tricky.KtInlineFunKt#nestedTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0") "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0") "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#nestedTwice(I)I:0") "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#shadowedNames(I)I:0" ["tricky.KtInlineFunKt#shadowedNames(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0") "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0") "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#shadowedNames(I)I:0") "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#twice(I)I:0" ["tricky.KtInlineFunKt#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0") "tricky.KtInlineFunKt#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I" (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0") "tricky.KtInlineFunKt#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#twice(I)I:0") "tricky.KtInlineFunKt#twice(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_active_leaf "active:tricky.KtInlineFunKt#widenSum(IJ)J:0" ["tricky.KtInlineFunKt#widenSum(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0") "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J" (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J" (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0") "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineFunKt#widenSum(IJ)J:0") "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_words _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I" _root_.tricky.KtInlineFunKt.callMix

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I" _root_.tricky.KtInlineFunKt.callTwice

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J" _root_.tricky.KtInlineFunKt.callWiden

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I" _root_.tricky.KtInlineFunKt.inlineInArgument

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I" _root_.tricky.KtInlineFunKt.mixBits

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I" _root_.tricky.KtInlineFunKt.nestedTwice

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I" _root_.tricky.KtInlineFunKt.shadowedNames

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I" _root_.tricky.KtInlineFunKt.twice

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J" _root_.tricky.KtInlineFunKt.widenSum

-- tv-method: "tricky.KtInlineFunKt#callMix(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.ishl,op.iushr,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineFunKt.callMix.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#callMix(II)I" _root_.tricky.KtInlineFunKt.callMix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#callTwice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineFunKt.callTwice.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#callTwice(I)I" _root_.tricky.KtInlineFunKt.callTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#callWiden(IJ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,op.lsub,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtInlineFunKt.callWiden.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#callWiden(IJ)J" _root_.tricky.KtInlineFunKt.callWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#inlineInArgument(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.ishl,op.iushr,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineFunKt.inlineInArgument.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#inlineInArgument(II)I" _root_.tricky.KtInlineFunKt.inlineInArgument [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#mixBits(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,op.iushr,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineFunKt.mixBits.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#mixBits(II)I" _root_.tricky.KtInlineFunKt.mixBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#nestedTwice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineFunKt.nestedTwice.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#nestedTwice(I)I" _root_.tricky.KtInlineFunKt.nestedTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#shadowedNames(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.ishl,op.iushr,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineFunKt.shadowedNames.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#shadowedNames(I)I" _root_.tricky.KtInlineFunKt.shadowedNames [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#twice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineFunKt.twice.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#twice(I)I" _root_.tricky.KtInlineFunKt.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineFunKt#widenSum(IJ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtInlineFunKt.widenSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineFunKt#widenSum(IJ)J" _root_.tricky.KtInlineFunKt.widenSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
