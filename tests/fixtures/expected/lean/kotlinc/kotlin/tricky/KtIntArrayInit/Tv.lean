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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0" ["tricky.KtIntArrayInitKt#booleans(I)[Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0") "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z" (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z" (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0") "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#booleans(I)[Z:0") "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#bytes(I)[B:0" ["tricky.KtIntArrayInitKt#bytes(I)[B"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0") "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B" (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B" (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0") "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytes(I)[B:0") "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0" ["tricky.KtIntArrayInitKt#bytesSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0") "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0") "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#bytesSum(I)I:0") "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#chars(I)[C:0" ["tricky.KtIntArrayInitKt#chars(I)[C"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0") "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C" (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C" (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0") "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#chars(I)[C:0") "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#constant(I)[I:0" ["tricky.KtIntArrayInitKt#constant(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0") "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0") "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#constant(I)[I:0") "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#doubled(I)[I:0" ["tricky.KtIntArrayInitKt#doubled(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0") "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0") "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#doubled(I)[I:0") "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0" ["tricky.KtIntArrayInitKt#initBranch(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0") "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0") "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initBranch(I)[I:0") "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0" ["tricky.KtIntArrayInitKt#initFromArray([II)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0") "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0") "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initFromArray([II)[I:0") "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0" ["tricky.KtIntArrayInitKt#initLenOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0") "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0") "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initLenOnly(I)I:0") "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#initNested(I)I:0" ["tricky.KtIntArrayInitKt#initNested(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0") "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0") "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initNested(I)I:0") "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0" ["tricky.KtIntArrayInitKt#initPrefix([I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0") "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0") "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initPrefix([I)[I:0") "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0" ["tricky.KtIntArrayInitKt#initReversed([I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0") "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0") "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initReversed([I)[I:0") "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0" ["tricky.KtIntArrayInitKt#initThenWrite(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0") "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0") "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#initThenWrite(I)[I:0") "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#longs(I)[J:0" ["tricky.KtIntArrayInitKt#longs(I)[J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0") "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J" (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J" (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0") "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#longs(I)[J:0") "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#offset(II)[I:0" ["tricky.KtIntArrayInitKt#offset(II)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0") "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0") "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#offset(II)[I:0") "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#shorts(I)[S:0" ["tricky.KtIntArrayInitKt#shorts(I)[S"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0") "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S" (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S" (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0") "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#shorts(I)[S:0") "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#squares(I)[I:0" ["tricky.KtIntArrayInitKt#squares(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0") "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0") "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#squares(I)[I:0") "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0" ["tricky.KtIntArrayInitKt#sumOfInit(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0") "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0") "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#sumOfInit(I)I:0") "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_active_leaf "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0" ["tricky.KtIntArrayInitKt#zeroFilled(I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0") "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I" (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0") "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIntArrayInitKt#zeroFilled(I)[I:0") "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_words _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.booleans.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initBranch.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.bytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.bytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.bytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.bytesSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.bytesSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.bytesSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.bytesSum.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.bytesSum.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.bytesSum.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.chars.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.chars.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.chars.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.constant.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.constant.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.constant.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.doubled.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.doubled.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.doubled.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initFromArray.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initFromArray.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initFromArray.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initLenOnly.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initLenOnly.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initLenOnly.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initNested.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initNested.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initNested.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initNested.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initNested.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initNested.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initNested.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initNested.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initNested.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initPrefix.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initPrefix.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initPrefix.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initReversed.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initReversed.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initReversed.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initThenWrite.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.initThenWrite.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.initThenWrite.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.longs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.longs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.longs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.offset.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.offset.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.offset.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.shorts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.shorts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.shorts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.squares.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.squares.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.squares.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.sumOfInit.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.sumOfInit.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.sumOfInit.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.sumOfInit.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtIntArrayInitKt.sumOfInit.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtIntArrayInitKt.sumOfInit.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z" _root_.tricky.KtIntArrayInitKt.booleans

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B" _root_.tricky.KtIntArrayInitKt.bytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I" _root_.tricky.KtIntArrayInitKt.bytesSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C" _root_.tricky.KtIntArrayInitKt.chars

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I" _root_.tricky.KtIntArrayInitKt.constant

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I" _root_.tricky.KtIntArrayInitKt.doubled

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I" _root_.tricky.KtIntArrayInitKt.initBranch

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I" _root_.tricky.KtIntArrayInitKt.initFromArray

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I" _root_.tricky.KtIntArrayInitKt.initLenOnly

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I" _root_.tricky.KtIntArrayInitKt.initNested

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I" _root_.tricky.KtIntArrayInitKt.initPrefix

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I" _root_.tricky.KtIntArrayInitKt.initReversed

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I" _root_.tricky.KtIntArrayInitKt.initThenWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J" _root_.tricky.KtIntArrayInitKt.longs

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I" _root_.tricky.KtIntArrayInitKt.offset

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S" _root_.tricky.KtIntArrayInitKt.shorts

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I" _root_.tricky.KtIntArrayInitKt.squares

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I" _root_.tricky.KtIntArrayInitKt.sumOfInit

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I" _root_.tricky.KtIntArrayInitKt.zeroFilled

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#booleans(I)[Z" _root_.tricky.KtIntArrayInitKt.booleans _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#booleans(I)[Z" _root_.tricky.KtIntArrayInitKt.booleans _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#booleans(I)[Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmpne,op.irem,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.booleans.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#booleans(I)[Z" _root_.tricky.KtIntArrayInitKt.booleans [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#bytes(I)[B" _root_.tricky.KtIntArrayInitKt.bytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#bytes(I)[B" _root_.tricky.KtIntArrayInitKt.bytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#bytes(I)[B"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.bytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#bytes(I)[B" _root_.tricky.KtIntArrayInitKt.bytes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#bytesSum(I)I" _root_.tricky.KtIntArrayInitKt.bytesSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#bytesSum(I)I" _root_.tricky.KtIntArrayInitKt.bytesSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#bytesSum(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.bytesSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#bytesSum(I)I" _root_.tricky.KtIntArrayInitKt.bytesSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#chars(I)[C" _root_.tricky.KtIntArrayInitKt.chars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#chars(I)[C" _root_.tricky.KtIntArrayInitKt.chars _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#chars(I)[C"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2c,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.chars.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#chars(I)[C" _root_.tricky.KtIntArrayInitKt.chars [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#constant(I)[I" _root_.tricky.KtIntArrayInitKt.constant _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#constant(I)[I" _root_.tricky.KtIntArrayInitKt.constant _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#constant(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.constant.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#constant(I)[I" _root_.tricky.KtIntArrayInitKt.constant [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#doubled(I)[I" _root_.tricky.KtIntArrayInitKt.doubled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#doubled(I)[I" _root_.tricky.KtIntArrayInitKt.doubled _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#doubled(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.doubled.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#doubled(I)[I" _root_.tricky.KtIntArrayInitKt.doubled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initBranch(I)[I" _root_.tricky.KtIntArrayInitKt.initBranch _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initBranch(I)[I" _root_.tricky.KtIntArrayInitKt.initBranch _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#initBranch(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,expr.unop,op.iadd,op.icmpge,op.icmpne,op.ineg,op.irem,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.initBranch.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#initBranch(I)[I" _root_.tricky.KtIntArrayInitKt.initBranch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initFromArray([II)[I" _root_.tricky.KtIntArrayInitKt.initFromArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initFromArray([II)[I" _root_.tricky.KtIntArrayInitKt.initFromArray _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#initFromArray([II)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.initFromArray.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#initFromArray([II)[I" _root_.tricky.KtIntArrayInitKt.initFromArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initLenOnly(I)I" _root_.tricky.KtIntArrayInitKt.initLenOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initLenOnly(I)I" _root_.tricky.KtIntArrayInitKt.initLenOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#initLenOnly(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.initLenOnly.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#initLenOnly(I)I" _root_.tricky.KtIntArrayInitKt.initLenOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initNested(I)I" _root_.tricky.KtIntArrayInitKt.initNested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initNested(I)I" _root_.tricky.KtIntArrayInitKt.initNested _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#initNested(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.initNested.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#initNested(I)I" _root_.tricky.KtIntArrayInitKt.initNested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initPrefix([I)[I" _root_.tricky.KtIntArrayInitKt.initPrefix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initPrefix([I)[I" _root_.tricky.KtIntArrayInitKt.initPrefix _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#initPrefix([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.initPrefix.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#initPrefix([I)[I" _root_.tricky.KtIntArrayInitKt.initPrefix [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initReversed([I)[I" _root_.tricky.KtIntArrayInitKt.initReversed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initReversed([I)[I" _root_.tricky.KtIntArrayInitKt.initReversed _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#initReversed([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.initReversed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#initReversed([I)[I" _root_.tricky.KtIntArrayInitKt.initReversed [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initThenWrite(I)[I" _root_.tricky.KtIntArrayInitKt.initThenWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#initThenWrite(I)[I" _root_.tricky.KtIntArrayInitKt.initThenWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#initThenWrite(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.initThenWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#initThenWrite(I)[I" _root_.tricky.KtIntArrayInitKt.initThenWrite [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#longs(I)[J" _root_.tricky.KtIntArrayInitKt.longs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#longs(I)[J" _root_.tricky.KtIntArrayInitKt.longs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#longs(I)[J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2l,op.iadd,op.icmpge,op.lmul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.longs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#longs(I)[J" _root_.tricky.KtIntArrayInitKt.longs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#offset(II)[I" _root_.tricky.KtIntArrayInitKt.offset _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#offset(II)[I" _root_.tricky.KtIntArrayInitKt.offset _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#offset(II)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.offset.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#offset(II)[I" _root_.tricky.KtIntArrayInitKt.offset [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#shorts(I)[S" _root_.tricky.KtIntArrayInitKt.shorts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#shorts(I)[S" _root_.tricky.KtIntArrayInitKt.shorts _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#shorts(I)[S"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2s,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.shorts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#shorts(I)[S" _root_.tricky.KtIntArrayInitKt.shorts [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#squares(I)[I" _root_.tricky.KtIntArrayInitKt.squares _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#squares(I)[I" _root_.tricky.KtIntArrayInitKt.squares _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#squares(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.squares.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#squares(I)[I" _root_.tricky.KtIntArrayInitKt.squares [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#sumOfInit(I)I" _root_.tricky.KtIntArrayInitKt.sumOfInit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#sumOfInit(I)I" _root_.tricky.KtIntArrayInitKt.sumOfInit _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#sumOfInit(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.sumOfInit.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#sumOfInit(I)I" _root_.tricky.KtIntArrayInitKt.sumOfInit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#zeroFilled(I)[I" _root_.tricky.KtIntArrayInitKt.zeroFilled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIntArrayInitKt#zeroFilled(I)[I" _root_.tricky.KtIntArrayInitKt.zeroFilled _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtIntArrayInitKt#zeroFilled(I)[I"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtIntArrayInitKt.zeroFilled.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIntArrayInitKt#zeroFilled(I)[I" _root_.tricky.KtIntArrayInitKt.zeroFilled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
