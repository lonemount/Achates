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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 21

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 22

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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 22 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#fill(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#freshLen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#nullLocal(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#readBack([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#rowLen([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#storeBool(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#storeByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#storeChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#storeLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#storeShort(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#sumEmpty()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#sumRows([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#threeDim(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#twoDim(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#writeByte([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#writeChar([CII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#writeInt([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#writeLong([JIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#writeShort([SII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#zeroBelow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvArrays#zeroLen()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#fill(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#freshLen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#nullLocal(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#readBack([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#rowLen([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeBool(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeShort(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sumEmpty()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sumRows([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#threeDim(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#twoDim(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeByte([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeChar([CII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeInt([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeLong([JIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeShort([SII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#zeroBelow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#zeroLen()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#fill(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvArrays#fill(I)I" "spec.TvArrays#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvArrays#fill(I)I" "spec.TvArrays#fill(I)I" "spec.TvArrays#sum([I)I"

achates_tv_active_leaf "active:spec.TvArrays#fill(I)I:0" ["spec.TvArrays#fill(I)I", "spec.TvArrays#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") "spec.TvArrays#fill(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") "spec.TvArrays#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#fill(I)I") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#sum([I)I") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#fill(I)I" (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#fill(I)I" (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#fill(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#fill(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#fill(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") "spec.TvArrays#fill(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") "spec.TvArrays#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#fill(I)I:0") "spec.TvArrays#fill(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#fill(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#freshLen(I)I"

achates_tv_active_leaf "active:spec.TvArrays#freshLen(I)I:0" ["spec.TvArrays#freshLen(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0") "spec.TvArrays#freshLen(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#freshLen(I)I") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#freshLen(I)I" (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#freshLen(I)I" (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#freshLen(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#freshLen(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#freshLen(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0") "spec.TvArrays#freshLen(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#freshLen(I)I:0") "spec.TvArrays#freshLen(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#freshLen(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I"

achates_tv_active_leaf "active:spec.TvArrays#nullLocal(ZI)I:0" ["spec.TvArrays#nullLocal(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0") "spec.TvArrays#nullLocal(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I" (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I" (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0") "spec.TvArrays#nullLocal(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#nullLocal(ZI)I:0") "spec.TvArrays#nullLocal(ZI)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#readBack([II)I"

achates_tv_active_leaf "active:spec.TvArrays#readBack([II)I:0" ["spec.TvArrays#readBack([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0") "spec.TvArrays#readBack([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#readBack([II)I") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#readBack([II)I" (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#readBack([II)I" (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#readBack([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#readBack([II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#readBack([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0") "spec.TvArrays#readBack([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#readBack([II)I:0") "spec.TvArrays#readBack([II)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#readBack([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#rowLen([[II)I"

achates_tv_active_leaf "active:spec.TvArrays#rowLen([[II)I:0" ["spec.TvArrays#rowLen([[II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0") "spec.TvArrays#rowLen([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#rowLen([[II)I") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#rowLen([[II)I" (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#rowLen([[II)I" (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#rowLen([[II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#rowLen([[II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#rowLen([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0") "spec.TvArrays#rowLen([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#rowLen([[II)I:0") "spec.TvArrays#rowLen([[II)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#rowLen([[II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#storeBool(I)I"

achates_tv_active_leaf "active:spec.TvArrays#storeBool(I)I:0" ["spec.TvArrays#storeBool(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0") "spec.TvArrays#storeBool(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#storeBool(I)I") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#storeBool(I)I" (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#storeBool(I)I" (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#storeBool(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#storeBool(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#storeBool(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0") "spec.TvArrays#storeBool(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeBool(I)I:0") "spec.TvArrays#storeBool(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#storeBool(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#storeByte(I)I"

achates_tv_active_leaf "active:spec.TvArrays#storeByte(I)I:0" ["spec.TvArrays#storeByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0") "spec.TvArrays#storeByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#storeByte(I)I") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#storeByte(I)I" (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#storeByte(I)I" (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#storeByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#storeByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#storeByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0") "spec.TvArrays#storeByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeByte(I)I:0") "spec.TvArrays#storeByte(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#storeByte(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#storeChar(I)I"

achates_tv_active_leaf "active:spec.TvArrays#storeChar(I)I:0" ["spec.TvArrays#storeChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0") "spec.TvArrays#storeChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#storeChar(I)I") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#storeChar(I)I" (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#storeChar(I)I" (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#storeChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#storeChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#storeChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0") "spec.TvArrays#storeChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeChar(I)I:0") "spec.TvArrays#storeChar(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#storeChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#storeLong(J)J"

achates_tv_active_leaf "active:spec.TvArrays#storeLong(J)J:0" ["spec.TvArrays#storeLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0") "spec.TvArrays#storeLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#storeLong(J)J") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#storeLong(J)J" (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#storeLong(J)J" (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#storeLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#storeLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#storeLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0") "spec.TvArrays#storeLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeLong(J)J:0") "spec.TvArrays#storeLong(J)J"

achates_tv_words _root_.Ir.doc "spec.TvArrays#storeLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#storeShort(I)I"

achates_tv_active_leaf "active:spec.TvArrays#storeShort(I)I:0" ["spec.TvArrays#storeShort(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0") "spec.TvArrays#storeShort(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#storeShort(I)I") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#storeShort(I)I" (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#storeShort(I)I" (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#storeShort(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#storeShort(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#storeShort(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0") "spec.TvArrays#storeShort(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#storeShort(I)I:0") "spec.TvArrays#storeShort(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#storeShort(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#sum([I)I"

achates_tv_active_leaf "active:spec.TvArrays#sum([I)I:0" ["spec.TvArrays#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#sum([I)I:0") "spec.TvArrays#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#sum([I)I") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#sum([I)I" (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#sum([I)I" (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0") "spec.TvArrays#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sum([I)I:0") "spec.TvArrays#sum([I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#sumEmpty()I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvArrays#sumEmpty()I" "spec.TvArrays#sum([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvArrays#sumEmpty()I" "spec.TvArrays#sumEmpty()I" "spec.TvArrays#sum([I)I"

achates_tv_active_leaf "active:spec.TvArrays#sumEmpty()I:0" ["spec.TvArrays#sum([I)I", "spec.TvArrays#sumEmpty()I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") "spec.TvArrays#sum([I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") "spec.TvArrays#sumEmpty()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#sum([I)I") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#sumEmpty()I") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#sumEmpty()I" (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#sumEmpty()I" (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#sumEmpty()I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#sumEmpty()I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#sumEmpty()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") "spec.TvArrays#sum([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") "spec.TvArrays#sumEmpty()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumEmpty()I:0") "spec.TvArrays#sumEmpty()I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#sumEmpty()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#sumRows([[I)I"

achates_tv_active_leaf "active:spec.TvArrays#sumRows([[I)I:0" ["spec.TvArrays#sumRows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0") "spec.TvArrays#sumRows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#sumRows([[I)I") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#sumRows([[I)I" (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#sumRows([[I)I" (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#sumRows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#sumRows([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#sumRows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0") "spec.TvArrays#sumRows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#sumRows([[I)I:0") "spec.TvArrays#sumRows([[I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#sumRows([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#threeDim(III)I"

achates_tv_active_leaf "active:spec.TvArrays#threeDim(III)I:0" ["spec.TvArrays#threeDim(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0") "spec.TvArrays#threeDim(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#threeDim(III)I") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#threeDim(III)I" (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#threeDim(III)I" (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#threeDim(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#threeDim(III)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#threeDim(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0") "spec.TvArrays#threeDim(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#threeDim(III)I:0") "spec.TvArrays#threeDim(III)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#threeDim(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#twoDim(II)I"

achates_tv_active_leaf "active:spec.TvArrays#twoDim(II)I:0" ["spec.TvArrays#twoDim(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0") "spec.TvArrays#twoDim(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#twoDim(II)I") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#twoDim(II)I" (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#twoDim(II)I" (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#twoDim(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#twoDim(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#twoDim(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0") "spec.TvArrays#twoDim(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#twoDim(II)I:0") "spec.TvArrays#twoDim(II)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#twoDim(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_active_leaf "active:spec.TvArrays#writeBool([ZIZ)V:0" ["spec.TvArrays#writeBool([ZIZ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0") "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V" (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V" (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0") "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeBool([ZIZ)V:0") "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_words _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#writeByte([BII)V"

achates_tv_active_leaf "active:spec.TvArrays#writeByte([BII)V:0" ["spec.TvArrays#writeByte([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0") "spec.TvArrays#writeByte([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#writeByte([BII)V") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#writeByte([BII)V" (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#writeByte([BII)V" (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#writeByte([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#writeByte([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#writeByte([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0") "spec.TvArrays#writeByte([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeByte([BII)V:0") "spec.TvArrays#writeByte([BII)V"

achates_tv_words _root_.Ir.doc "spec.TvArrays#writeByte([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#writeChar([CII)V"

achates_tv_active_leaf "active:spec.TvArrays#writeChar([CII)V:0" ["spec.TvArrays#writeChar([CII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0") "spec.TvArrays#writeChar([CII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#writeChar([CII)V") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#writeChar([CII)V" (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#writeChar([CII)V" (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#writeChar([CII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#writeChar([CII)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#writeChar([CII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0") "spec.TvArrays#writeChar([CII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeChar([CII)V:0") "spec.TvArrays#writeChar([CII)V"

achates_tv_words _root_.Ir.doc "spec.TvArrays#writeChar([CII)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#writeInt([III)V"

achates_tv_active_leaf "active:spec.TvArrays#writeInt([III)V:0" ["spec.TvArrays#writeInt([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0") "spec.TvArrays#writeInt([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#writeInt([III)V") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#writeInt([III)V" (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#writeInt([III)V" (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#writeInt([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#writeInt([III)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#writeInt([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0") "spec.TvArrays#writeInt([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeInt([III)V:0") "spec.TvArrays#writeInt([III)V"

achates_tv_words _root_.Ir.doc "spec.TvArrays#writeInt([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V"

achates_tv_active_leaf "active:spec.TvArrays#writeLong([JIJ)V:0" ["spec.TvArrays#writeLong([JIJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0") "spec.TvArrays#writeLong([JIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V" (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V" (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0") "spec.TvArrays#writeLong([JIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeLong([JIJ)V:0") "spec.TvArrays#writeLong([JIJ)V"

achates_tv_words _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#writeShort([SII)V"

achates_tv_active_leaf "active:spec.TvArrays#writeShort([SII)V:0" ["spec.TvArrays#writeShort([SII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0") "spec.TvArrays#writeShort([SII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#writeShort([SII)V") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#writeShort([SII)V" (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#writeShort([SII)V" (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#writeShort([SII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#writeShort([SII)V"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#writeShort([SII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0") "spec.TvArrays#writeShort([SII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#writeShort([SII)V:0") "spec.TvArrays#writeShort([SII)V"

achates_tv_words _root_.Ir.doc "spec.TvArrays#writeShort([SII)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I"

achates_tv_active_leaf "active:spec.TvArrays#zeroBelow(I)I:0" ["spec.TvArrays#zeroBelow(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0") "spec.TvArrays#zeroBelow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I" (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I" (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0") "spec.TvArrays#zeroBelow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroBelow(I)I:0") "spec.TvArrays#zeroBelow(I)I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvArrays#zeroLen()I"

achates_tv_active_leaf "active:spec.TvArrays#zeroLen()I:0" ["spec.TvArrays#zeroLen()I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0") "spec.TvArrays#zeroLen()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvArrays#zeroLen()I") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvArrays#zeroLen()I" (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvArrays#zeroLen()I" (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_reads _root_.Ir.doc "spec.TvArrays#zeroLen()I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvArrays#zeroLen()I"

achates_tv_route_record _root_.Ir.doc "spec.TvArrays#zeroLen()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0") "spec.TvArrays#zeroLen()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvArrays#zeroLen()I:0") "spec.TvArrays#zeroLen()I"

achates_tv_words _root_.Ir.doc "spec.TvArrays#zeroLen()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArrays.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArrays.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.sumRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArrays.sumRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.sumRows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.twoDim.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArrays.twoDim.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.twoDim.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.twoDim.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvArrays.twoDim.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvArrays.twoDim.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#fill(I)I" _root_.spec.TvArrays.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#freshLen(I)I" _root_.spec.TvArrays.freshLen

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I" _root_.spec.TvArrays.nullLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#readBack([II)I" _root_.spec.TvArrays.readBack

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#rowLen([[II)I" _root_.spec.TvArrays.rowLen

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#storeBool(I)I" _root_.spec.TvArrays.storeBool

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#storeByte(I)I" _root_.spec.TvArrays.storeByte

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#storeChar(I)I" _root_.spec.TvArrays.storeChar

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#storeLong(J)J" _root_.spec.TvArrays.storeLong

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#storeShort(I)I" _root_.spec.TvArrays.storeShort

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#sum([I)I" _root_.spec.TvArrays.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#sumEmpty()I" _root_.spec.TvArrays.sumEmpty

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#sumRows([[I)I" _root_.spec.TvArrays.sumRows

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#threeDim(III)I" _root_.spec.TvArrays.threeDim

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#twoDim(II)I" _root_.spec.TvArrays.twoDim

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V" _root_.spec.TvArrays.writeBool

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#writeByte([BII)V" _root_.spec.TvArrays.writeByte

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#writeChar([CII)V" _root_.spec.TvArrays.writeChar

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#writeInt([III)V" _root_.spec.TvArrays.writeInt

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V" _root_.spec.TvArrays.writeLong

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#writeShort([SII)V" _root_.spec.TvArrays.writeShort

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I" _root_.spec.TvArrays.zeroBelow

achates_tv_scalar_entry _root_.Ir.doc "spec.TvArrays#zeroLen()I" _root_.spec.TvArrays.zeroLen

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sum([I)I" _root_.spec.TvArrays.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sum([I)I" _root_.spec.TvArrays.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#sum([I)I" _root_.spec.TvArrays.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#fill(I)I" _root_.spec.TvArrays.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#fill(I)I" _root_.spec.TvArrays.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#fill(I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#fill(I)I" _root_.spec.TvArrays.fill [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#freshLen(I)I" _root_.spec.TvArrays.freshLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#freshLen(I)I" _root_.spec.TvArrays.freshLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#freshLen(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.freshLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#freshLen(I)I" _root_.spec.TvArrays.freshLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#nullLocal(ZI)I" _root_.spec.TvArrays.nullLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#nullLocal(ZI)I" _root_.spec.TvArrays.nullLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#nullLocal(ZI)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,expr.newarray,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.TvArrays.nullLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#nullLocal(ZI)I" _root_.spec.TvArrays.nullLocal [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#readBack([II)I" _root_.spec.TvArrays.readBack _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#readBack([II)I" _root_.spec.TvArrays.readBack _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#readBack([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.readBack.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#readBack([II)I" _root_.spec.TvArrays.readBack [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#rowLen([[II)I" _root_.spec.TvArrays.rowLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#rowLen([[II)I" _root_.spec.TvArrays.rowLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#rowLen([[II)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.rowLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#rowLen([[II)I" _root_.spec.TvArrays.rowLen [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeBool(I)I" _root_.spec.TvArrays.storeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeBool(I)I" _root_.spec.TvArrays.storeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#storeBool(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpeq,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.TvArrays.storeBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#storeBool(I)I" _root_.spec.TvArrays.storeBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeByte(I)I" _root_.spec.TvArrays.storeByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeByte(I)I" _root_.spec.TvArrays.storeByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#storeByte(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.imul,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.storeByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#storeByte(I)I" _root_.spec.TvArrays.storeByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeChar(I)I" _root_.spec.TvArrays.storeChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeChar(I)I" _root_.spec.TvArrays.storeChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#storeChar(I)I"
-- tv-kinds: expr.const,expr.conv,expr.load,expr.newarray,op.i2c,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.storeChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#storeChar(I)I" _root_.spec.TvArrays.storeChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeLong(J)J" _root_.spec.TvArrays.storeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeLong(J)J" _root_.spec.TvArrays.storeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#storeLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.ladd,op.lshr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.TvArrays.storeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#storeLong(J)J" _root_.spec.TvArrays.storeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeShort(I)I" _root_.spec.TvArrays.storeShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#storeShort(I)I" _root_.spec.TvArrays.storeShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#storeShort(I)I"
-- tv-kinds: expr.const,expr.conv,expr.load,expr.newarray,op.i2s,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.TvArrays.storeShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#storeShort(I)I" _root_.spec.TvArrays.storeShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sumEmpty()I" _root_.spec.TvArrays.sumEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sumEmpty()I" _root_.spec.TvArrays.sumEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#sumEmpty()I"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.sumEmpty.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#sumEmpty()I" _root_.spec.TvArrays.sumEmpty [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sumRows([[I)I" _root_.spec.TvArrays.sumRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#sumRows([[I)I" _root_.spec.TvArrays.sumRows _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#sumRows([[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.sumRows.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#sumRows([[I)I" _root_.spec.TvArrays.sumRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#threeDim(III)I" _root_.spec.TvArrays.threeDim _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#threeDim(III)I" _root_.spec.TvArrays.threeDim _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#threeDim(III)I"
-- tv-kinds: expr.alen,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.TvArrays.threeDim.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#threeDim(III)I" _root_.spec.TvArrays.threeDim [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#twoDim(II)I" _root_.spec.TvArrays.twoDim _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#twoDim(II)I" _root_.spec.TvArrays.twoDim _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#twoDim(II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.twoDim.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#twoDim(II)I" _root_.spec.TvArrays.twoDim [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeBool([ZIZ)V" _root_.spec.TvArrays.writeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeBool([ZIZ)V" _root_.spec.TvArrays.writeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#writeBool([ZIZ)V"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArrays.writeBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#writeBool([ZIZ)V" _root_.spec.TvArrays.writeBool [0] [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeByte([BII)V" _root_.spec.TvArrays.writeByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeByte([BII)V" _root_.spec.TvArrays.writeByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#writeByte([BII)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArrays.writeByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#writeByte([BII)V" _root_.spec.TvArrays.writeByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeChar([CII)V" _root_.spec.TvArrays.writeChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeChar([CII)V" _root_.spec.TvArrays.writeChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#writeChar([CII)V"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArrays.writeChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#writeChar([CII)V" _root_.spec.TvArrays.writeChar [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeInt([III)V" _root_.spec.TvArrays.writeInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeInt([III)V" _root_.spec.TvArrays.writeInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#writeInt([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArrays.writeInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#writeInt([III)V" _root_.spec.TvArrays.writeInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeLong([JIJ)V" _root_.spec.TvArrays.writeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeLong([JIJ)V" _root_.spec.TvArrays.writeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#writeLong([JIJ)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArrays.writeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#writeLong([JIJ)V" _root_.spec.TvArrays.writeLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeShort([SII)V" _root_.spec.TvArrays.writeShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#writeShort([SII)V" _root_.spec.TvArrays.writeShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#writeShort([SII)V"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.TvArrays.writeShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#writeShort([SII)V" _root_.spec.TvArrays.writeShort [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#zeroBelow(I)I" _root_.spec.TvArrays.zeroBelow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#zeroBelow(I)I" _root_.spec.TvArrays.zeroBelow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#zeroBelow(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.zeroBelow.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#zeroBelow(I)I" _root_.spec.TvArrays.zeroBelow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#zeroLen()I" _root_.spec.TvArrays.zeroLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvArrays#zeroLen()I" _root_.spec.TvArrays.zeroLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvArrays#zeroLen()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvArrays.zeroLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvArrays#zeroLen()I" _root_.spec.TvArrays.zeroLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
