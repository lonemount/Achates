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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#addTo([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#bits([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#incr([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#postDec([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#postInc([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#preInc([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#addTo([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#bits([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#incr([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#postDec([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#postInc([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#preInc([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#addTo([III)V:0" ["spec.ArrCompoundKt#addTo([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0") "spec.ArrCompoundKt#addTo([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V" (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V" (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0") "spec.ArrCompoundKt#addTo([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#addTo([III)V:0") "spec.ArrCompoundKt#addTo([III)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#bits([II)V:0" ["spec.ArrCompoundKt#bits([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0") "spec.ArrCompoundKt#bits([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V" (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V" (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0") "spec.ArrCompoundKt#bits([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#bits([II)V:0") "spec.ArrCompoundKt#bits([II)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#byteAdd([BII)V:0" ["spec.ArrCompoundKt#byteAdd([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0") "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V" (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V" (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0") "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteAdd([BII)V:0") "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#byteIncr([BI)V:0" ["spec.ArrCompoundKt#byteIncr([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0") "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V" (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V" (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0") "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#byteIncr([BI)V:0") "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#charAdd([CII)V:0" ["spec.ArrCompoundKt#charAdd([CII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0") "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V" (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V" (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0") "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charAdd([CII)V:0") "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#charIncr([CI)V:0" ["spec.ArrCompoundKt#charIncr([CI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0") "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V" (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V" (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0") "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#charIncr([CI)V:0") "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#incr([II)V:0" ["spec.ArrCompoundKt#incr([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0") "spec.ArrCompoundKt#incr([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V" (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V" (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0") "spec.ArrCompoundKt#incr([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#incr([II)V:0") "spec.ArrCompoundKt#incr([II)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#longAdd([JIJ)V:0" ["spec.ArrCompoundKt#longAdd([JIJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0") "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V" (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V" (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0") "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longAdd([JIJ)V:0") "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_active_leaf "active:spec.ArrCompoundKt#longPostInc([JI)J:0" ["spec.ArrCompoundKt#longPostInc([JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0") "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J" (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J" (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0") "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#longPostInc([JI)J:0") "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I"

achates_tv_active_leaf "active:spec.ArrCompoundKt#postDec([II)I:0" ["spec.ArrCompoundKt#postDec([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0") "spec.ArrCompoundKt#postDec([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I" (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I" (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0") "spec.ArrCompoundKt#postDec([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postDec([II)I:0") "spec.ArrCompoundKt#postDec([II)I"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I"

achates_tv_active_leaf "active:spec.ArrCompoundKt#postInc([II)I:0" ["spec.ArrCompoundKt#postInc([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0") "spec.ArrCompoundKt#postInc([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I" (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I" (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0") "spec.ArrCompoundKt#postInc([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#postInc([II)I:0") "spec.ArrCompoundKt#postInc([II)I"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I"

achates_tv_active_leaf "active:spec.ArrCompoundKt#preInc([II)I:0" ["spec.ArrCompoundKt#preInc([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0") "spec.ArrCompoundKt#preInc([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I" (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I" (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0") "spec.ArrCompoundKt#preInc([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#preInc([II)I:0") "spec.ArrCompoundKt#preInc([II)I"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_active_leaf "active:spec.ArrCompoundKt#shortMul([SII)V:0" ["spec.ArrCompoundKt#shortMul([SII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0") "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V" (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V" (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0") "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCompoundKt#shortMul([SII)V:0") "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_words _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V" _root_.spec.ArrCompoundKt.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V" _root_.spec.ArrCompoundKt.bits

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V" _root_.spec.ArrCompoundKt.byteAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V" _root_.spec.ArrCompoundKt.byteIncr

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V" _root_.spec.ArrCompoundKt.charAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V" _root_.spec.ArrCompoundKt.charIncr

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V" _root_.spec.ArrCompoundKt.incr

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V" _root_.spec.ArrCompoundKt.longAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J" _root_.spec.ArrCompoundKt.longPostInc

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I" _root_.spec.ArrCompoundKt.postDec

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I" _root_.spec.ArrCompoundKt.postInc

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I" _root_.spec.ArrCompoundKt.preInc

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V" _root_.spec.ArrCompoundKt.shortMul

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#addTo([III)V" _root_.spec.ArrCompoundKt.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#addTo([III)V" _root_.spec.ArrCompoundKt.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#addTo([III)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#addTo([III)V" _root_.spec.ArrCompoundKt.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#bits([II)V" _root_.spec.ArrCompoundKt.bits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#bits([II)V" _root_.spec.ArrCompoundKt.bits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#bits([II)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,op.iushr,op.ixor,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.bits.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#bits([II)V" _root_.spec.ArrCompoundKt.bits [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#byteAdd([BII)V" _root_.spec.ArrCompoundKt.byteAdd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#byteAdd([BII)V" _root_.spec.ArrCompoundKt.byteAdd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#byteAdd([BII)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.byteAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#byteAdd([BII)V" _root_.spec.ArrCompoundKt.byteAdd [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#byteIncr([BI)V" _root_.spec.ArrCompoundKt.byteIncr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#byteIncr([BI)V" _root_.spec.ArrCompoundKt.byteIncr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#byteIncr([BI)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.byteIncr.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#byteIncr([BI)V" _root_.spec.ArrCompoundKt.byteIncr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#charAdd([CII)V" _root_.spec.ArrCompoundKt.charAdd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#charAdd([CII)V" _root_.spec.ArrCompoundKt.charAdd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#charAdd([CII)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.charAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#charAdd([CII)V" _root_.spec.ArrCompoundKt.charAdd [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#charIncr([CI)V" _root_.spec.ArrCompoundKt.charIncr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#charIncr([CI)V" _root_.spec.ArrCompoundKt.charIncr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#charIncr([CI)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.charIncr.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#charIncr([CI)V" _root_.spec.ArrCompoundKt.charIncr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#incr([II)V" _root_.spec.ArrCompoundKt.incr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#incr([II)V" _root_.spec.ArrCompoundKt.incr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#incr([II)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.incr.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#incr([II)V" _root_.spec.ArrCompoundKt.incr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#longAdd([JIJ)V" _root_.spec.ArrCompoundKt.longAdd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#longAdd([JIJ)V" _root_.spec.ArrCompoundKt.longAdd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#longAdd([JIJ)V"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.longAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#longAdd([JIJ)V" _root_.spec.ArrCompoundKt.longAdd [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#longPostInc([JI)J" _root_.spec.ArrCompoundKt.longPostInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#longPostInc([JI)J" _root_.spec.ArrCompoundKt.longPostInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#longPostInc([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.longPostInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#longPostInc([JI)J" _root_.spec.ArrCompoundKt.longPostInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#postDec([II)I" _root_.spec.ArrCompoundKt.postDec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#postDec([II)I" _root_.spec.ArrCompoundKt.postDec _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#postDec([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.postDec.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#postDec([II)I" _root_.spec.ArrCompoundKt.postDec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#postInc([II)I" _root_.spec.ArrCompoundKt.postInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#postInc([II)I" _root_.spec.ArrCompoundKt.postInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#postInc([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.postInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#postInc([II)I" _root_.spec.ArrCompoundKt.postInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#preInc([II)I" _root_.spec.ArrCompoundKt.preInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#preInc([II)I" _root_.spec.ArrCompoundKt.preInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#preInc([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.preInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#preInc([II)I" _root_.spec.ArrCompoundKt.preInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#shortMul([SII)V" _root_.spec.ArrCompoundKt.shortMul _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCompoundKt#shortMul([SII)V" _root_.spec.ArrCompoundKt.shortMul _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCompoundKt#shortMul([SII)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCompoundKt.shortMul.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCompoundKt#shortMul([SII)V" _root_.spec.ArrCompoundKt.shortMul [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
