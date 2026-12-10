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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#fill(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#freshLen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#readBack([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#rowLen([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#storeBool(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#storeByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#storeChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#storeLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#storeShort(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#sumEmpty()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#sumRows([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#writeByte([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#writeChar([CII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#writeInt([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#writeShort([SII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArraysKt#zeroLen()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#fill(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#freshLen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#readBack([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#rowLen([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeBool(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeShort(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sumEmpty()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sumRows([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeByte([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeChar([CII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeInt([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeShort([SII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#zeroLen()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#fill(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvArraysKt#fill(I)I" "spec.TvArraysKt#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvArraysKt#fill(I)I" "spec.TvArraysKt#fill(I)I" "spec.TvArraysKt#sum([I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#fill(I)I:0" ["spec.TvArraysKt#fill(I)I", "spec.TvArraysKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") "spec.TvArraysKt#fill(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") "spec.TvArraysKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#fill(I)I") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#sum([I)I") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#fill(I)I" (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#fill(I)I" (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#fill(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#fill(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#fill(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") "spec.TvArraysKt#fill(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") "spec.TvArraysKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#fill(I)I:0") "spec.TvArraysKt#fill(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#fill(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#freshLen(I)I:0" ["spec.TvArraysKt#freshLen(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0") "spec.TvArraysKt#freshLen(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I" (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I" (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0") "spec.TvArraysKt#freshLen(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#freshLen(I)I:0") "spec.TvArraysKt#freshLen(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_active_leaf "active:spec.TvArraysKt#nullLocal(ZI)I:0" ["spec.TvArraysKt#nullLocal(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0") "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I" (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I" (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0") "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#nullLocal(ZI)I:0") "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#readBack([II)I"

achates_tv_active_leaf "active:spec.TvArraysKt#readBack([II)I:0" ["spec.TvArraysKt#readBack([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0") "spec.TvArraysKt#readBack([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#readBack([II)I") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#readBack([II)I" (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#readBack([II)I" (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#readBack([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#readBack([II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#readBack([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0") "spec.TvArraysKt#readBack([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#readBack([II)I:0") "spec.TvArraysKt#readBack([II)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#readBack([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I"

achates_tv_active_leaf "active:spec.TvArraysKt#rowLen([[II)I:0" ["spec.TvArraysKt#rowLen([[II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0") "spec.TvArraysKt#rowLen([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I" (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I" (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0") "spec.TvArraysKt#rowLen([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#rowLen([[II)I:0") "spec.TvArraysKt#rowLen([[II)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#storeBool(I)I:0" ["spec.TvArraysKt#storeBool(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0") "spec.TvArraysKt#storeBool(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0") "spec.TvArraysKt#storeBool(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeBool(I)I:0") "spec.TvArraysKt#storeBool(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#storeByte(I)I:0" ["spec.TvArraysKt#storeByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0") "spec.TvArraysKt#storeByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0") "spec.TvArraysKt#storeByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeByte(I)I:0") "spec.TvArraysKt#storeByte(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#storeChar(I)I:0" ["spec.TvArraysKt#storeChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0") "spec.TvArraysKt#storeChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0") "spec.TvArraysKt#storeChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeChar(I)I:0") "spec.TvArraysKt#storeChar(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J"

achates_tv_active_leaf "active:spec.TvArraysKt#storeLong(J)J:0" ["spec.TvArraysKt#storeLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0") "spec.TvArraysKt#storeLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J" (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J" (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0") "spec.TvArraysKt#storeLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeLong(J)J:0") "spec.TvArraysKt#storeLong(J)J"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#storeShort(I)I:0" ["spec.TvArraysKt#storeShort(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0") "spec.TvArraysKt#storeShort(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I" (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0") "spec.TvArraysKt#storeShort(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#storeShort(I)I:0") "spec.TvArraysKt#storeShort(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#sum([I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#sum([I)I:0" ["spec.TvArraysKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0") "spec.TvArraysKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#sum([I)I") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#sum([I)I" (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#sum([I)I" (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0") "spec.TvArraysKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sum([I)I:0") "spec.TvArraysKt#sum([I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I" "spec.TvArraysKt#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I" "spec.TvArraysKt#sumEmpty()I" "spec.TvArraysKt#sum([I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#sumEmpty()I:0" ["spec.TvArraysKt#sum([I)I", "spec.TvArraysKt#sumEmpty()I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") "spec.TvArraysKt#sum([I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") "spec.TvArraysKt#sumEmpty()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#sum([I)I") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I" (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I" (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") "spec.TvArraysKt#sum([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") "spec.TvArraysKt#sumEmpty()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumEmpty()I:0") "spec.TvArraysKt#sumEmpty()I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I"

achates_tv_active_leaf "active:spec.TvArraysKt#sumRows([[I)I:0" ["spec.TvArraysKt#sumRows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0") "spec.TvArraysKt#sumRows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I" (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I" (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0") "spec.TvArraysKt#sumRows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#sumRows([[I)I:0") "spec.TvArraysKt#sumRows([[I)I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_active_leaf "active:spec.TvArraysKt#writeBool([ZIZ)V:0" ["spec.TvArraysKt#writeBool([ZIZ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0") "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V" (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V" (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0") "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeBool([ZIZ)V:0") "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V"

achates_tv_active_leaf "active:spec.TvArraysKt#writeByte([BII)V:0" ["spec.TvArraysKt#writeByte([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0") "spec.TvArraysKt#writeByte([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V" (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V" (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0") "spec.TvArraysKt#writeByte([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeByte([BII)V:0") "spec.TvArraysKt#writeByte([BII)V"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V"

achates_tv_active_leaf "active:spec.TvArraysKt#writeChar([CII)V:0" ["spec.TvArraysKt#writeChar([CII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0") "spec.TvArraysKt#writeChar([CII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V" (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V" (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0") "spec.TvArraysKt#writeChar([CII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeChar([CII)V:0") "spec.TvArraysKt#writeChar([CII)V"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V"

achates_tv_active_leaf "active:spec.TvArraysKt#writeInt([III)V:0" ["spec.TvArraysKt#writeInt([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0") "spec.TvArraysKt#writeInt([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V" (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V" (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0") "spec.TvArraysKt#writeInt([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeInt([III)V:0") "spec.TvArraysKt#writeInt([III)V"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_active_leaf "active:spec.TvArraysKt#writeLong([JIJ)V:0" ["spec.TvArraysKt#writeLong([JIJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0") "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V" (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V" (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0") "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeLong([JIJ)V:0") "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V"

achates_tv_active_leaf "active:spec.TvArraysKt#writeShort([SII)V:0" ["spec.TvArraysKt#writeShort([SII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0") "spec.TvArraysKt#writeShort([SII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V" (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V" (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0") "spec.TvArraysKt#writeShort([SII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#writeShort([SII)V:0") "spec.TvArraysKt#writeShort([SII)V"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArraysKt#zeroLen()I"

achates_tv_active_leaf "active:spec.TvArraysKt#zeroLen()I:0" ["spec.TvArraysKt#zeroLen()I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0") "spec.TvArraysKt#zeroLen()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArraysKt#zeroLen()I") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArraysKt#zeroLen()I" (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArraysKt#zeroLen()I" (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArraysKt#zeroLen()I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArraysKt#zeroLen()I"

achates_tv_route_record _root_.Ir.doc "spec.TvArraysKt#zeroLen()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0") "spec.TvArraysKt#zeroLen()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArraysKt#zeroLen()I:0") "spec.TvArraysKt#zeroLen()I"

achates_tv_words _root_.Ir.doc "spec.TvArraysKt#zeroLen()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArraysKt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArraysKt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArraysKt.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArraysKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArraysKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArraysKt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArraysKt.sumRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArraysKt.sumRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArraysKt.sumRows.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#fill(I)I" _root_.spec.TvArraysKt.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I" _root_.spec.TvArraysKt.freshLen

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I" _root_.spec.TvArraysKt.nullLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#readBack([II)I" _root_.spec.TvArraysKt.readBack

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I" _root_.spec.TvArraysKt.rowLen

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I" _root_.spec.TvArraysKt.storeBool

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I" _root_.spec.TvArraysKt.storeByte

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I" _root_.spec.TvArraysKt.storeChar

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J" _root_.spec.TvArraysKt.storeLong

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I" _root_.spec.TvArraysKt.storeShort

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#sum([I)I" _root_.spec.TvArraysKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I" _root_.spec.TvArraysKt.sumEmpty

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I" _root_.spec.TvArraysKt.sumRows

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V" _root_.spec.TvArraysKt.writeBool

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V" _root_.spec.TvArraysKt.writeByte

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V" _root_.spec.TvArraysKt.writeChar

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V" _root_.spec.TvArraysKt.writeInt

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V" _root_.spec.TvArraysKt.writeLong

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V" _root_.spec.TvArraysKt.writeShort

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArraysKt#zeroLen()I" _root_.spec.TvArraysKt.zeroLen

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sum([I)I" _root_.spec.TvArraysKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sum([I)I" _root_.spec.TvArraysKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#sum([I)I" _root_.spec.TvArraysKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#fill(I)I" _root_.spec.TvArraysKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#fill(I)I" _root_.spec.TvArraysKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#fill(I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#fill(I)I" _root_.spec.TvArraysKt.fill [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#freshLen(I)I" _root_.spec.TvArraysKt.freshLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#freshLen(I)I" _root_.spec.TvArraysKt.freshLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#freshLen(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.freshLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#freshLen(I)I" _root_.spec.TvArraysKt.freshLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#nullLocal(ZI)I" _root_.spec.TvArraysKt.nullLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#nullLocal(ZI)I" _root_.spec.TvArraysKt.nullLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#nullLocal(ZI)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,expr.newarray,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.nullLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#nullLocal(ZI)I" _root_.spec.TvArraysKt.nullLocal [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#readBack([II)I" _root_.spec.TvArraysKt.readBack _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#readBack([II)I" _root_.spec.TvArraysKt.readBack _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#readBack([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.readBack.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#readBack([II)I" _root_.spec.TvArraysKt.readBack [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#rowLen([[II)I" _root_.spec.TvArraysKt.rowLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#rowLen([[II)I" _root_.spec.TvArraysKt.rowLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#rowLen([[II)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.rowLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#rowLen([[II)I" _root_.spec.TvArraysKt.rowLen [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeBool(I)I" _root_.spec.TvArraysKt.storeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeBool(I)I" _root_.spec.TvArraysKt.storeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#storeBool(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpeq,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.storeBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#storeBool(I)I" _root_.spec.TvArraysKt.storeBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeByte(I)I" _root_.spec.TvArraysKt.storeByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeByte(I)I" _root_.spec.TvArraysKt.storeByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#storeByte(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.imul,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.storeByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#storeByte(I)I" _root_.spec.TvArraysKt.storeByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeChar(I)I" _root_.spec.TvArraysKt.storeChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeChar(I)I" _root_.spec.TvArraysKt.storeChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#storeChar(I)I"
-- tv-kinds: expr.const,expr.conv,expr.load,expr.newarray,op.i2c,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.storeChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#storeChar(I)I" _root_.spec.TvArraysKt.storeChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeLong(J)J" _root_.spec.TvArraysKt.storeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeLong(J)J" _root_.spec.TvArraysKt.storeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#storeLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.ladd,op.lshr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.storeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#storeLong(J)J" _root_.spec.TvArraysKt.storeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeShort(I)I" _root_.spec.TvArraysKt.storeShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#storeShort(I)I" _root_.spec.TvArraysKt.storeShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#storeShort(I)I"
-- tv-kinds: expr.const,expr.conv,expr.load,expr.newarray,op.i2s,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.storeShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#storeShort(I)I" _root_.spec.TvArraysKt.storeShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sumEmpty()I" _root_.spec.TvArraysKt.sumEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sumEmpty()I" _root_.spec.TvArraysKt.sumEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#sumEmpty()I"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.sumEmpty.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#sumEmpty()I" _root_.spec.TvArraysKt.sumEmpty [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sumRows([[I)I" _root_.spec.TvArraysKt.sumRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#sumRows([[I)I" _root_.spec.TvArraysKt.sumRows _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#sumRows([[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.sumRows.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#sumRows([[I)I" _root_.spec.TvArraysKt.sumRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeBool([ZIZ)V" _root_.spec.TvArraysKt.writeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeBool([ZIZ)V" _root_.spec.TvArraysKt.writeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#writeBool([ZIZ)V"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArraysKt.writeBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#writeBool([ZIZ)V" _root_.spec.TvArraysKt.writeBool [0] [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeByte([BII)V" _root_.spec.TvArraysKt.writeByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeByte([BII)V" _root_.spec.TvArraysKt.writeByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#writeByte([BII)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArraysKt.writeByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#writeByte([BII)V" _root_.spec.TvArraysKt.writeByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeChar([CII)V" _root_.spec.TvArraysKt.writeChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeChar([CII)V" _root_.spec.TvArraysKt.writeChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#writeChar([CII)V"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArraysKt.writeChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#writeChar([CII)V" _root_.spec.TvArraysKt.writeChar [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeInt([III)V" _root_.spec.TvArraysKt.writeInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeInt([III)V" _root_.spec.TvArraysKt.writeInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#writeInt([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArraysKt.writeInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#writeInt([III)V" _root_.spec.TvArraysKt.writeInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeLong([JIJ)V" _root_.spec.TvArraysKt.writeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeLong([JIJ)V" _root_.spec.TvArraysKt.writeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#writeLong([JIJ)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArraysKt.writeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#writeLong([JIJ)V" _root_.spec.TvArraysKt.writeLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeShort([SII)V" _root_.spec.TvArraysKt.writeShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#writeShort([SII)V" _root_.spec.TvArraysKt.writeShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#writeShort([SII)V"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArraysKt.writeShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#writeShort([SII)V" _root_.spec.TvArraysKt.writeShort [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#zeroLen()I" _root_.spec.TvArraysKt.zeroLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArraysKt#zeroLen()I" _root_.spec.TvArraysKt.zeroLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArraysKt#zeroLen()I"
-- tv-kinds: expr.alen,expr.const,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArraysKt.zeroLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArraysKt#zeroLen()I" _root_.spec.TvArraysKt.zeroLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
