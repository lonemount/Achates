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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#bytes()[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#emptyLen()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#fromParams(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#pick(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#pickBool(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#pickByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#pickChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#pickLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#pickShort(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#sumLit()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLiteral#three()[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#bytes()[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#emptyLen()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#fromParams(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pick(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickBool(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickShort(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#sumLit()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#three()[I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#bytes()[B"

achates_tv_active_leaf "active:spec.ArrLiteral#bytes()[B:0" ["spec.ArrLiteral#bytes()[B"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0") "spec.ArrLiteral#bytes()[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#bytes()[B") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#bytes()[B" (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#bytes()[B" (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#bytes()[B"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#bytes()[B"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#bytes()[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0") "spec.ArrLiteral#bytes()[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#bytes()[B:0") "spec.ArrLiteral#bytes()[B"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#bytes()[B"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#emptyLen()I"

achates_tv_active_leaf "active:spec.ArrLiteral#emptyLen()I:0" ["spec.ArrLiteral#emptyLen()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0") "spec.ArrLiteral#emptyLen()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#emptyLen()I") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#emptyLen()I" (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#emptyLen()I" (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#emptyLen()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#emptyLen()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#emptyLen()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0") "spec.ArrLiteral#emptyLen()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#emptyLen()I:0") "spec.ArrLiteral#emptyLen()I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#emptyLen()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I"

achates_tv_active_leaf "active:spec.ArrLiteral#fromParams(II)[I:0" ["spec.ArrLiteral#fromParams(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0") "spec.ArrLiteral#fromParams(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I" (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I" (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0") "spec.ArrLiteral#fromParams(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#fromParams(II)[I:0") "spec.ArrLiteral#fromParams(II)[I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#pick(I)I"

achates_tv_active_leaf "active:spec.ArrLiteral#pick(I)I:0" ["spec.ArrLiteral#pick(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0") "spec.ArrLiteral#pick(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#pick(I)I") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#pick(I)I" (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#pick(I)I" (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#pick(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#pick(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#pick(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0") "spec.ArrLiteral#pick(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pick(I)I:0") "spec.ArrLiteral#pick(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#pick(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z"

achates_tv_active_leaf "active:spec.ArrLiteral#pickBool(I)Z:0" ["spec.ArrLiteral#pickBool(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0") "spec.ArrLiteral#pickBool(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z" (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z" (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0") "spec.ArrLiteral#pickBool(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickBool(I)Z:0") "spec.ArrLiteral#pickBool(I)Z"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I"

achates_tv_active_leaf "active:spec.ArrLiteral#pickByte(I)I:0" ["spec.ArrLiteral#pickByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0") "spec.ArrLiteral#pickByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I" (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I" (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0") "spec.ArrLiteral#pickByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickByte(I)I:0") "spec.ArrLiteral#pickByte(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I"

achates_tv_active_leaf "active:spec.ArrLiteral#pickChar(I)I:0" ["spec.ArrLiteral#pickChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0") "spec.ArrLiteral#pickChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I" (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I" (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0") "spec.ArrLiteral#pickChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickChar(I)I:0") "spec.ArrLiteral#pickChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J"

achates_tv_active_leaf "active:spec.ArrLiteral#pickLong(I)J:0" ["spec.ArrLiteral#pickLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0") "spec.ArrLiteral#pickLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J" (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J" (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0") "spec.ArrLiteral#pickLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickLong(I)J:0") "spec.ArrLiteral#pickLong(I)J"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I"

achates_tv_active_leaf "active:spec.ArrLiteral#pickShort(I)I:0" ["spec.ArrLiteral#pickShort(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0") "spec.ArrLiteral#pickShort(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I" (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I" (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0") "spec.ArrLiteral#pickShort(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#pickShort(I)I:0") "spec.ArrLiteral#pickShort(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#sumLit()I"

achates_tv_active_leaf "active:spec.ArrLiteral#sumLit()I:0" ["spec.ArrLiteral#sumLit()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0") "spec.ArrLiteral#sumLit()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#sumLit()I") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#sumLit()I" (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#sumLit()I" (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#sumLit()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#sumLit()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#sumLit()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0") "spec.ArrLiteral#sumLit()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#sumLit()I:0") "spec.ArrLiteral#sumLit()I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#sumLit()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLiteral#three()[I"

achates_tv_active_leaf "active:spec.ArrLiteral#three()[I:0" ["spec.ArrLiteral#three()[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLiteral#three()[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLiteral#three()[I:0") "spec.ArrLiteral#three()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLiteral#three()[I") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLiteral#three()[I" (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLiteral#three()[I" (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLiteral#three()[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLiteral#three()[I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLiteral#three()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0") "spec.ArrLiteral#three()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLiteral#three()[I:0") "spec.ArrLiteral#three()[I"

achates_tv_words _root_.Ir.doc "spec.ArrLiteral#three()[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#bytes()[B" _root_.spec.ArrLiteral.bytes

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#emptyLen()I" _root_.spec.ArrLiteral.emptyLen

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I" _root_.spec.ArrLiteral.fromParams

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#pick(I)I" _root_.spec.ArrLiteral.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z" _root_.spec.ArrLiteral.pickBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I" _root_.spec.ArrLiteral.pickByte

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I" _root_.spec.ArrLiteral.pickChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J" _root_.spec.ArrLiteral.pickLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I" _root_.spec.ArrLiteral.pickShort

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#sumLit()I" _root_.spec.ArrLiteral.sumLit

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLiteral#three()[I" _root_.spec.ArrLiteral.three

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#bytes()[B" _root_.spec.ArrLiteral.bytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#bytes()[B" _root_.spec.ArrLiteral.bytes _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#bytes()[B"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.bytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#bytes()[B" _root_.spec.ArrLiteral.bytes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#emptyLen()I" _root_.spec.ArrLiteral.emptyLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#emptyLen()I" _root_.spec.ArrLiteral.emptyLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#emptyLen()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.emptyLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#emptyLen()I" _root_.spec.ArrLiteral.emptyLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#fromParams(II)[I" _root_.spec.ArrLiteral.fromParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#fromParams(II)[I" _root_.spec.ArrLiteral.fromParams _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#fromParams(II)[I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.fromParams.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#fromParams(II)[I" _root_.spec.ArrLiteral.fromParams [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pick(I)I" _root_.spec.ArrLiteral.pick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pick(I)I" _root_.spec.ArrLiteral.pick _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#pick(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#pick(I)I" _root_.spec.ArrLiteral.pick [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickBool(I)Z" _root_.spec.ArrLiteral.pickBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickBool(I)Z" _root_.spec.ArrLiteral.pickBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#pickBool(I)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,expr.newarray,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.pickBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#pickBool(I)Z" _root_.spec.ArrLiteral.pickBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickByte(I)I" _root_.spec.ArrLiteral.pickByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickByte(I)I" _root_.spec.ArrLiteral.pickByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#pickByte(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.pickByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#pickByte(I)I" _root_.spec.ArrLiteral.pickByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickChar(I)I" _root_.spec.ArrLiteral.pickChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickChar(I)I" _root_.spec.ArrLiteral.pickChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#pickChar(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.pickChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#pickChar(I)I" _root_.spec.ArrLiteral.pickChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickLong(I)J" _root_.spec.ArrLiteral.pickLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickLong(I)J" _root_.spec.ArrLiteral.pickLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#pickLong(I)J"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.pickLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#pickLong(I)J" _root_.spec.ArrLiteral.pickLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickShort(I)I" _root_.spec.ArrLiteral.pickShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#pickShort(I)I" _root_.spec.ArrLiteral.pickShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#pickShort(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.pickShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#pickShort(I)I" _root_.spec.ArrLiteral.pickShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#sumLit()I" _root_.spec.ArrLiteral.sumLit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#sumLit()I" _root_.spec.ArrLiteral.sumLit _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#sumLit()I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.sumLit.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#sumLit()I" _root_.spec.ArrLiteral.sumLit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#three()[I" _root_.spec.ArrLiteral.three _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLiteral#three()[I" _root_.spec.ArrLiteral.three _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLiteral#three()[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLiteral.three.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLiteral#three()[I" _root_.spec.ArrLiteral.three [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
