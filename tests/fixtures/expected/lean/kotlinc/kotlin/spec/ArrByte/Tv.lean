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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#addTo([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#fresh(II)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#load([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#packSigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#store([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#storeConst([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#sum([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#addTo([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#fresh(II)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#load([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#packSigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#store([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#storeConst([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#sum([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V"

achates_tv_active_leaf "active:spec.ArrByteKt#addTo([BII)V:0" ["spec.ArrByteKt#addTo([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0") "spec.ArrByteKt#addTo([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V" (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V" (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0") "spec.ArrByteKt#addTo([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#addTo([BII)V:0") "spec.ArrByteKt#addTo([BII)V"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B"

achates_tv_active_leaf "active:spec.ArrByteKt#fresh(II)[B:0" ["spec.ArrByteKt#fresh(II)[B"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0") "spec.ArrByteKt#fresh(II)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B" (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B" (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0") "spec.ArrByteKt#fresh(II)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#fresh(II)[B:0") "spec.ArrByteKt#fresh(II)[B"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#load([BI)I"

achates_tv_active_leaf "active:spec.ArrByteKt#load([BI)I:0" ["spec.ArrByteKt#load([BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0") "spec.ArrByteKt#load([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#load([BI)I") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#load([BI)I" (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#load([BI)I" (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#load([BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#load([BI)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#load([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0") "spec.ArrByteKt#load([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#load([BI)I:0") "spec.ArrByteKt#load([BI)I"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#load([BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_active_leaf "active:spec.ArrByteKt#loadUnsigned([BI)I:0" ["spec.ArrByteKt#loadUnsigned([BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0") "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I" (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I" (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0") "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#loadUnsigned([BI)I:0") "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I"

achates_tv_active_leaf "active:spec.ArrByteKt#packSigned([B)I:0" ["spec.ArrByteKt#packSigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0") "spec.ArrByteKt#packSigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I" (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I" (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0") "spec.ArrByteKt#packSigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packSigned([B)I:0") "spec.ArrByteKt#packSigned([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_active_leaf "active:spec.ArrByteKt#packUnsigned([B)I:0" ["spec.ArrByteKt#packUnsigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0") "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I" (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I" (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0") "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#packUnsigned([B)I:0") "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_active_leaf "active:spec.ArrByteKt#roundTrip([BII)I:0" ["spec.ArrByteKt#roundTrip([BII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0") "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I" (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I" (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0") "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#roundTrip([BII)I:0") "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#store([BII)V"

achates_tv_active_leaf "active:spec.ArrByteKt#store([BII)V:0" ["spec.ArrByteKt#store([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0") "spec.ArrByteKt#store([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#store([BII)V") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#store([BII)V" (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#store([BII)V" (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#store([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#store([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#store([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0") "spec.ArrByteKt#store([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#store([BII)V:0") "spec.ArrByteKt#store([BII)V"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#store([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V"

achates_tv_active_leaf "active:spec.ArrByteKt#storeConst([BI)V:0" ["spec.ArrByteKt#storeConst([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0") "spec.ArrByteKt#storeConst([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V" (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V" (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0") "spec.ArrByteKt#storeConst([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#storeConst([BI)V:0") "spec.ArrByteKt#storeConst([BI)V"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#sum([B)I"

achates_tv_active_leaf "active:spec.ArrByteKt#sum([B)I:0" ["spec.ArrByteKt#sum([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0") "spec.ArrByteKt#sum([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#sum([B)I") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#sum([B)I" (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#sum([B)I" (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#sum([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#sum([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#sum([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0") "spec.ArrByteKt#sum([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sum([B)I:0") "spec.ArrByteKt#sum([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#sum([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_active_leaf "active:spec.ArrByteKt#sumUnsigned([B)I:0" ["spec.ArrByteKt#sumUnsigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0") "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I" (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I" (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0") "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByteKt#sumUnsigned([B)I:0") "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByteKt.fresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrByteKt.fresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByteKt.fresh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByteKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrByteKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByteKt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByteKt.sumUnsigned.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrByteKt.sumUnsigned.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByteKt.sumUnsigned.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V" _root_.spec.ArrByteKt.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B" _root_.spec.ArrByteKt.fresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#load([BI)I" _root_.spec.ArrByteKt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I" _root_.spec.ArrByteKt.loadUnsigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I" _root_.spec.ArrByteKt.packSigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I" _root_.spec.ArrByteKt.packUnsigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I" _root_.spec.ArrByteKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#store([BII)V" _root_.spec.ArrByteKt.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V" _root_.spec.ArrByteKt.storeConst

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#sum([B)I" _root_.spec.ArrByteKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I" _root_.spec.ArrByteKt.sumUnsigned

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#addTo([BII)V" _root_.spec.ArrByteKt.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#addTo([BII)V" _root_.spec.ArrByteKt.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#addTo([BII)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByteKt.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#addTo([BII)V" _root_.spec.ArrByteKt.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#fresh(II)[B" _root_.spec.ArrByteKt.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#fresh(II)[B" _root_.spec.ArrByteKt.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#fresh(II)[B"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByteKt.fresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#fresh(II)[B" _root_.spec.ArrByteKt.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#load([BI)I" _root_.spec.ArrByteKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#load([BI)I" _root_.spec.ArrByteKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#load([BI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByteKt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#load([BI)I" _root_.spec.ArrByteKt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#loadUnsigned([BI)I" _root_.spec.ArrByteKt.loadUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#loadUnsigned([BI)I" _root_.spec.ArrByteKt.loadUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#loadUnsigned([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByteKt.loadUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#loadUnsigned([BI)I" _root_.spec.ArrByteKt.loadUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#packSigned([B)I" _root_.spec.ArrByteKt.packSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#packSigned([B)I" _root_.spec.ArrByteKt.packSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#packSigned([B)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ior,op.ishl,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByteKt.packSigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#packSigned([B)I" _root_.spec.ArrByteKt.packSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#packUnsigned([B)I" _root_.spec.ArrByteKt.packUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#packUnsigned([B)I" _root_.spec.ArrByteKt.packUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#packUnsigned([B)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ior,op.ishl,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByteKt.packUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#packUnsigned([B)I" _root_.spec.ArrByteKt.packUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#roundTrip([BII)I" _root_.spec.ArrByteKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#roundTrip([BII)I" _root_.spec.ArrByteKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#roundTrip([BII)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByteKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#roundTrip([BII)I" _root_.spec.ArrByteKt.roundTrip [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#store([BII)V" _root_.spec.ArrByteKt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#store([BII)V" _root_.spec.ArrByteKt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#store([BII)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByteKt.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#store([BII)V" _root_.spec.ArrByteKt.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#storeConst([BI)V" _root_.spec.ArrByteKt.storeConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#storeConst([BI)V" _root_.spec.ArrByteKt.storeConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#storeConst([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByteKt.storeConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#storeConst([BI)V" _root_.spec.ArrByteKt.storeConst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#sum([B)I" _root_.spec.ArrByteKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#sum([B)I" _root_.spec.ArrByteKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#sum([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByteKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#sum([B)I" _root_.spec.ArrByteKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#sumUnsigned([B)I" _root_.spec.ArrByteKt.sumUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByteKt#sumUnsigned([B)I" _root_.spec.ArrByteKt.sumUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByteKt#sumUnsigned([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByteKt.sumUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByteKt#sumUnsigned([B)I" _root_.spec.ArrByteKt.sumUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
