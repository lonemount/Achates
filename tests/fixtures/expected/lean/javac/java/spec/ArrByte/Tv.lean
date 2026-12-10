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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#addTo([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#fresh(II)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#load([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#packSigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#packUnsigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#roundTrip([BII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#store([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#storeConst([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#sum([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrByte#sumUnsigned([B)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#addTo([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#fresh(II)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#load([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#packSigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#packUnsigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#roundTrip([BII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#store([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#storeConst([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#sum([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#sumUnsigned([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#addTo([BII)V"

achates_tv_active_leaf "active:spec.ArrByte#addTo([BII)V:0" ["spec.ArrByte#addTo([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0") "spec.ArrByte#addTo([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#addTo([BII)V") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#addTo([BII)V" (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#addTo([BII)V" (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#addTo([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#addTo([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#addTo([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0") "spec.ArrByte#addTo([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#addTo([BII)V:0") "spec.ArrByte#addTo([BII)V"

achates_tv_words _root_.Ir.doc "spec.ArrByte#addTo([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#fresh(II)[B"

achates_tv_active_leaf "active:spec.ArrByte#fresh(II)[B:0" ["spec.ArrByte#fresh(II)[B"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0") "spec.ArrByte#fresh(II)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#fresh(II)[B") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#fresh(II)[B" (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#fresh(II)[B" (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#fresh(II)[B"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#fresh(II)[B"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#fresh(II)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0") "spec.ArrByte#fresh(II)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#fresh(II)[B:0") "spec.ArrByte#fresh(II)[B"

achates_tv_words _root_.Ir.doc "spec.ArrByte#fresh(II)[B"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#load([BI)I"

achates_tv_active_leaf "active:spec.ArrByte#load([BI)I:0" ["spec.ArrByte#load([BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#load([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#load([BI)I:0") "spec.ArrByte#load([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#load([BI)I") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#load([BI)I" (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#load([BI)I" (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#load([BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#load([BI)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#load([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0") "spec.ArrByte#load([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#load([BI)I:0") "spec.ArrByte#load([BI)I"

achates_tv_words _root_.Ir.doc "spec.ArrByte#load([BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_active_leaf "active:spec.ArrByte#loadUnsigned([BI)I:0" ["spec.ArrByte#loadUnsigned([BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0") "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I" (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I" (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0") "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#loadUnsigned([BI)I:0") "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_words _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#packSigned([B)I"

achates_tv_active_leaf "active:spec.ArrByte#packSigned([B)I:0" ["spec.ArrByte#packSigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0") "spec.ArrByte#packSigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#packSigned([B)I") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#packSigned([B)I" (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#packSigned([B)I" (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#packSigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#packSigned([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#packSigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0") "spec.ArrByte#packSigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packSigned([B)I:0") "spec.ArrByte#packSigned([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByte#packSigned([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I"

achates_tv_active_leaf "active:spec.ArrByte#packUnsigned([B)I:0" ["spec.ArrByte#packUnsigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0") "spec.ArrByte#packUnsigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I" (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I" (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0") "spec.ArrByte#packUnsigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#packUnsigned([B)I:0") "spec.ArrByte#packUnsigned([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I"

achates_tv_active_leaf "active:spec.ArrByte#roundTrip([BII)I:0" ["spec.ArrByte#roundTrip([BII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0") "spec.ArrByte#roundTrip([BII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I" (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I" (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0") "spec.ArrByte#roundTrip([BII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#roundTrip([BII)I:0") "spec.ArrByte#roundTrip([BII)I"

achates_tv_words _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#store([BII)V"

achates_tv_active_leaf "active:spec.ArrByte#store([BII)V:0" ["spec.ArrByte#store([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#store([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#store([BII)V:0") "spec.ArrByte#store([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#store([BII)V") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#store([BII)V" (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#store([BII)V" (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#store([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#store([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#store([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0") "spec.ArrByte#store([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#store([BII)V:0") "spec.ArrByte#store([BII)V"

achates_tv_words _root_.Ir.doc "spec.ArrByte#store([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#storeConst([BI)V"

achates_tv_active_leaf "active:spec.ArrByte#storeConst([BI)V:0" ["spec.ArrByte#storeConst([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0") "spec.ArrByte#storeConst([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#storeConst([BI)V") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#storeConst([BI)V" (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#storeConst([BI)V" (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#storeConst([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#storeConst([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#storeConst([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0") "spec.ArrByte#storeConst([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#storeConst([BI)V:0") "spec.ArrByte#storeConst([BI)V"

achates_tv_words _root_.Ir.doc "spec.ArrByte#storeConst([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#sum([B)I"

achates_tv_active_leaf "active:spec.ArrByte#sum([B)I:0" ["spec.ArrByte#sum([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#sum([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#sum([B)I:0") "spec.ArrByte#sum([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#sum([B)I") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#sum([B)I" (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#sum([B)I" (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#sum([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#sum([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#sum([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0") "spec.ArrByte#sum([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sum([B)I:0") "spec.ArrByte#sum([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByte#sum([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I"

achates_tv_active_leaf "active:spec.ArrByte#sumUnsigned([B)I:0" ["spec.ArrByte#sumUnsigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0") "spec.ArrByte#sumUnsigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I" (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I" (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0") "spec.ArrByte#sumUnsigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrByte#sumUnsigned([B)I:0") "spec.ArrByte#sumUnsigned([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByte.fresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrByte.fresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByte.fresh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByte.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrByte.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByte.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByte.sumUnsigned.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrByte.sumUnsigned.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrByte.sumUnsigned.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#addTo([BII)V" _root_.spec.ArrByte.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#fresh(II)[B" _root_.spec.ArrByte.fresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#load([BI)I" _root_.spec.ArrByte.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I" _root_.spec.ArrByte.loadUnsigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#packSigned([B)I" _root_.spec.ArrByte.packSigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I" _root_.spec.ArrByte.packUnsigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I" _root_.spec.ArrByte.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#store([BII)V" _root_.spec.ArrByte.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#storeConst([BI)V" _root_.spec.ArrByte.storeConst

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#sum([B)I" _root_.spec.ArrByte.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I" _root_.spec.ArrByte.sumUnsigned

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#addTo([BII)V" _root_.spec.ArrByte.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#addTo([BII)V" _root_.spec.ArrByte.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#addTo([BII)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByte.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#addTo([BII)V" _root_.spec.ArrByte.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#fresh(II)[B" _root_.spec.ArrByte.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#fresh(II)[B" _root_.spec.ArrByte.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#fresh(II)[B"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByte.fresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#fresh(II)[B" _root_.spec.ArrByte.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#load([BI)I" _root_.spec.ArrByte.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#load([BI)I" _root_.spec.ArrByte.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#load([BI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByte.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#load([BI)I" _root_.spec.ArrByte.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#loadUnsigned([BI)I" _root_.spec.ArrByte.loadUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#loadUnsigned([BI)I" _root_.spec.ArrByte.loadUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#loadUnsigned([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByte.loadUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#loadUnsigned([BI)I" _root_.spec.ArrByte.loadUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#packSigned([B)I" _root_.spec.ArrByte.packSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#packSigned([B)I" _root_.spec.ArrByte.packSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#packSigned([B)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ior,op.ishl,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByte.packSigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#packSigned([B)I" _root_.spec.ArrByte.packSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#packUnsigned([B)I" _root_.spec.ArrByte.packUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#packUnsigned([B)I" _root_.spec.ArrByte.packUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#packUnsigned([B)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ior,op.ishl,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByte.packUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#packUnsigned([B)I" _root_.spec.ArrByte.packUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#roundTrip([BII)I" _root_.spec.ArrByte.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#roundTrip([BII)I" _root_.spec.ArrByte.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#roundTrip([BII)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByte.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#roundTrip([BII)I" _root_.spec.ArrByte.roundTrip [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#store([BII)V" _root_.spec.ArrByte.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#store([BII)V" _root_.spec.ArrByte.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#store([BII)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByte.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#store([BII)V" _root_.spec.ArrByte.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#storeConst([BI)V" _root_.spec.ArrByte.storeConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#storeConst([BI)V" _root_.spec.ArrByte.storeConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#storeConst([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrByte.storeConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#storeConst([BI)V" _root_.spec.ArrByte.storeConst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#sum([B)I" _root_.spec.ArrByte.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#sum([B)I" _root_.spec.ArrByte.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#sum([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByte.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#sum([B)I" _root_.spec.ArrByte.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#sumUnsigned([B)I" _root_.spec.ArrByte.sumUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrByte#sumUnsigned([B)I" _root_.spec.ArrByte.sumUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrByte#sumUnsigned([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrByte.sumUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrByte#sumUnsigned([B)I" _root_.spec.ArrByte.sumUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
