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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#addTo([SII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#fresh(II)[S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#load([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#store([SII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#storeConst([SI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrShortKt#sum([S)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#addTo([SII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#fresh(II)[S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#load([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#store([SII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#storeConst([SI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#sum([S)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V"

achates_tv_active_leaf "active:spec.ArrShortKt#addTo([SII)V:0" ["spec.ArrShortKt#addTo([SII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0") "spec.ArrShortKt#addTo([SII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V" (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V" (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0") "spec.ArrShortKt#addTo([SII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#addTo([SII)V:0") "spec.ArrShortKt#addTo([SII)V"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S"

achates_tv_active_leaf "active:spec.ArrShortKt#fresh(II)[S:0" ["spec.ArrShortKt#fresh(II)[S"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0") "spec.ArrShortKt#fresh(II)[S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S" (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S" (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0") "spec.ArrShortKt#fresh(II)[S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#fresh(II)[S:0") "spec.ArrShortKt#fresh(II)[S"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#load([SI)I"

achates_tv_active_leaf "active:spec.ArrShortKt#load([SI)I:0" ["spec.ArrShortKt#load([SI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0") "spec.ArrShortKt#load([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#load([SI)I") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#load([SI)I" (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#load([SI)I" (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#load([SI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#load([SI)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#load([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0") "spec.ArrShortKt#load([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#load([SI)I:0") "spec.ArrShortKt#load([SI)I"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#load([SI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_active_leaf "active:spec.ArrShortKt#loadUnsigned([SI)I:0" ["spec.ArrShortKt#loadUnsigned([SI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0") "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I" (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I" (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0") "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#loadUnsigned([SI)I:0") "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_active_leaf "active:spec.ArrShortKt#roundTrip([SII)I:0" ["spec.ArrShortKt#roundTrip([SII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0") "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I" (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I" (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0") "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#roundTrip([SII)I:0") "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#store([SII)V"

achates_tv_active_leaf "active:spec.ArrShortKt#store([SII)V:0" ["spec.ArrShortKt#store([SII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0") "spec.ArrShortKt#store([SII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#store([SII)V") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#store([SII)V" (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#store([SII)V" (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#store([SII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#store([SII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#store([SII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0") "spec.ArrShortKt#store([SII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#store([SII)V:0") "spec.ArrShortKt#store([SII)V"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#store([SII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V"

achates_tv_active_leaf "active:spec.ArrShortKt#storeConst([SI)V:0" ["spec.ArrShortKt#storeConst([SI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0") "spec.ArrShortKt#storeConst([SI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V" (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V" (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0") "spec.ArrShortKt#storeConst([SI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#storeConst([SI)V:0") "spec.ArrShortKt#storeConst([SI)V"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrShortKt#sum([S)I"

achates_tv_active_leaf "active:spec.ArrShortKt#sum([S)I:0" ["spec.ArrShortKt#sum([S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0") "spec.ArrShortKt#sum([S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrShortKt#sum([S)I") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrShortKt#sum([S)I" (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrShortKt#sum([S)I" (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrShortKt#sum([S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrShortKt#sum([S)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrShortKt#sum([S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0") "spec.ArrShortKt#sum([S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrShortKt#sum([S)I:0") "spec.ArrShortKt#sum([S)I"

achates_tv_words _root_.Ir.doc "spec.ArrShortKt#sum([S)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrShortKt.fresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrShortKt.fresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrShortKt.fresh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrShortKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrShortKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrShortKt.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V" _root_.spec.ArrShortKt.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S" _root_.spec.ArrShortKt.fresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#load([SI)I" _root_.spec.ArrShortKt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I" _root_.spec.ArrShortKt.loadUnsigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I" _root_.spec.ArrShortKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#store([SII)V" _root_.spec.ArrShortKt.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V" _root_.spec.ArrShortKt.storeConst

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrShortKt#sum([S)I" _root_.spec.ArrShortKt.sum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#addTo([SII)V" _root_.spec.ArrShortKt.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#addTo([SII)V" _root_.spec.ArrShortKt.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#addTo([SII)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrShortKt.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#addTo([SII)V" _root_.spec.ArrShortKt.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#fresh(II)[S" _root_.spec.ArrShortKt.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#fresh(II)[S" _root_.spec.ArrShortKt.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#fresh(II)[S"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2s,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrShortKt.fresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#fresh(II)[S" _root_.spec.ArrShortKt.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#load([SI)I" _root_.spec.ArrShortKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#load([SI)I" _root_.spec.ArrShortKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#load([SI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrShortKt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#load([SI)I" _root_.spec.ArrShortKt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#loadUnsigned([SI)I" _root_.spec.ArrShortKt.loadUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#loadUnsigned([SI)I" _root_.spec.ArrShortKt.loadUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#loadUnsigned([SI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrShortKt.loadUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#loadUnsigned([SI)I" _root_.spec.ArrShortKt.loadUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#roundTrip([SII)I" _root_.spec.ArrShortKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#roundTrip([SII)I" _root_.spec.ArrShortKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#roundTrip([SII)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrShortKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#roundTrip([SII)I" _root_.spec.ArrShortKt.roundTrip [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#store([SII)V" _root_.spec.ArrShortKt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#store([SII)V" _root_.spec.ArrShortKt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#store([SII)V"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrShortKt.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#store([SII)V" _root_.spec.ArrShortKt.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#storeConst([SI)V" _root_.spec.ArrShortKt.storeConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#storeConst([SI)V" _root_.spec.ArrShortKt.storeConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#storeConst([SI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrShortKt.storeConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#storeConst([SI)V" _root_.spec.ArrShortKt.storeConst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#sum([S)I" _root_.spec.ArrShortKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrShortKt#sum([S)I" _root_.spec.ArrShortKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrShortKt#sum([S)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrShortKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrShortKt#sum([S)I" _root_.spec.ArrShortKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
