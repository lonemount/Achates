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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#bytes()[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#emptyLen()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#pick(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#sumLit()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteralKt#three()[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#bytes()[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#emptyLen()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pick(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#sumLit()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#three()[I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B"

achates_tv_active_leaf "active:spec.ArrLiteralKt#bytes()[B:0" ["spec.ArrLiteralKt#bytes()[B"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0") "spec.ArrLiteralKt#bytes()[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B" (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B" (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0") "spec.ArrLiteralKt#bytes()[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#bytes()[B:0") "spec.ArrLiteralKt#bytes()[B"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#emptyLen()I:0" ["spec.ArrLiteralKt#emptyLen()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0") "spec.ArrLiteralKt#emptyLen()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I" (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I" (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0") "spec.ArrLiteralKt#emptyLen()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#emptyLen()I:0") "spec.ArrLiteralKt#emptyLen()I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#fromParams(II)[I:0" ["spec.ArrLiteralKt#fromParams(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0") "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I" (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I" (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0") "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#fromParams(II)[I:0") "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#pick(I)I:0" ["spec.ArrLiteralKt#pick(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0") "spec.ArrLiteralKt#pick(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0") "spec.ArrLiteralKt#pick(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pick(I)I:0") "spec.ArrLiteralKt#pick(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_active_leaf "active:spec.ArrLiteralKt#pickBool(I)Z:0" ["spec.ArrLiteralKt#pickBool(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0") "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z" (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z" (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0") "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickBool(I)Z:0") "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#pickByte(I)I:0" ["spec.ArrLiteralKt#pickByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0") "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0") "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickByte(I)I:0") "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#pickChar(I)I:0" ["spec.ArrLiteralKt#pickChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0") "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0") "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickChar(I)I:0") "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_active_leaf "active:spec.ArrLiteralKt#pickLong(I)J:0" ["spec.ArrLiteralKt#pickLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0") "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J" (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J" (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0") "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickLong(I)J:0") "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#pickShort(I)I:0" ["spec.ArrLiteralKt#pickShort(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0") "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I" (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0") "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#pickShort(I)I:0") "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#sumLit()I:0" ["spec.ArrLiteralKt#sumLit()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0") "spec.ArrLiteralKt#sumLit()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I" (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I" (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0") "spec.ArrLiteralKt#sumLit()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#sumLit()I:0") "spec.ArrLiteralKt#sumLit()I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteralKt#three()[I"

achates_tv_active_leaf "active:spec.ArrLiteralKt#three()[I:0" ["spec.ArrLiteralKt#three()[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0") "spec.ArrLiteralKt#three()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteralKt#three()[I") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteralKt#three()[I" (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteralKt#three()[I" (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteralKt#three()[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteralKt#three()[I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteralKt#three()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0") "spec.ArrLiteralKt#three()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteralKt#three()[I:0") "spec.ArrLiteralKt#three()[I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteralKt#three()[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B" _root_.spec.ArrLiteralKt.bytes

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I" _root_.spec.ArrLiteralKt.emptyLen

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I" _root_.spec.ArrLiteralKt.fromParams

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I" _root_.spec.ArrLiteralKt.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z" _root_.spec.ArrLiteralKt.pickBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I" _root_.spec.ArrLiteralKt.pickByte

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I" _root_.spec.ArrLiteralKt.pickChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J" _root_.spec.ArrLiteralKt.pickLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I" _root_.spec.ArrLiteralKt.pickShort

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I" _root_.spec.ArrLiteralKt.sumLit

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteralKt#three()[I" _root_.spec.ArrLiteralKt.three

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#bytes()[B" _root_.spec.ArrLiteralKt.bytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#bytes()[B" _root_.spec.ArrLiteralKt.bytes _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#bytes()[B"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.bytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#bytes()[B" _root_.spec.ArrLiteralKt.bytes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#emptyLen()I" _root_.spec.ArrLiteralKt.emptyLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#emptyLen()I" _root_.spec.ArrLiteralKt.emptyLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#emptyLen()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.emptyLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#emptyLen()I" _root_.spec.ArrLiteralKt.emptyLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#fromParams(II)[I" _root_.spec.ArrLiteralKt.fromParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#fromParams(II)[I" _root_.spec.ArrLiteralKt.fromParams _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#fromParams(II)[I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.fromParams.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#fromParams(II)[I" _root_.spec.ArrLiteralKt.fromParams [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pick(I)I" _root_.spec.ArrLiteralKt.pick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pick(I)I" _root_.spec.ArrLiteralKt.pick _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#pick(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#pick(I)I" _root_.spec.ArrLiteralKt.pick [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickBool(I)Z" _root_.spec.ArrLiteralKt.pickBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickBool(I)Z" _root_.spec.ArrLiteralKt.pickBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#pickBool(I)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,expr.newarray,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.pickBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#pickBool(I)Z" _root_.spec.ArrLiteralKt.pickBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickByte(I)I" _root_.spec.ArrLiteralKt.pickByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickByte(I)I" _root_.spec.ArrLiteralKt.pickByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#pickByte(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.pickByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#pickByte(I)I" _root_.spec.ArrLiteralKt.pickByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickChar(I)I" _root_.spec.ArrLiteralKt.pickChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickChar(I)I" _root_.spec.ArrLiteralKt.pickChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#pickChar(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.pickChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#pickChar(I)I" _root_.spec.ArrLiteralKt.pickChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickLong(I)J" _root_.spec.ArrLiteralKt.pickLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickLong(I)J" _root_.spec.ArrLiteralKt.pickLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#pickLong(I)J"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.pickLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#pickLong(I)J" _root_.spec.ArrLiteralKt.pickLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickShort(I)I" _root_.spec.ArrLiteralKt.pickShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#pickShort(I)I" _root_.spec.ArrLiteralKt.pickShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#pickShort(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.pickShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#pickShort(I)I" _root_.spec.ArrLiteralKt.pickShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#sumLit()I" _root_.spec.ArrLiteralKt.sumLit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#sumLit()I" _root_.spec.ArrLiteralKt.sumLit _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#sumLit()I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.sumLit.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#sumLit()I" _root_.spec.ArrLiteralKt.sumLit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#three()[I" _root_.spec.ArrLiteralKt.three _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteralKt#three()[I" _root_.spec.ArrLiteralKt.three _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteralKt#three()[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteralKt.three.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteralKt#three()[I" _root_.spec.ArrLiteralKt.three [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
