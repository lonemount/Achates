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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#touch()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Counter"

achates_tv_class_position _root_.Ir.doc "spec.Counter"

achates_tv_word_vertex _root_.Ir.doc "spec.Counter"

achates_tv_word_class_closed _root_.Ir.doc "spec.Counter"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#touch()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#touch()I"

achates_tv_active_leaf "active:spec.Counter#touch()I:0" ["spec.Counter#touch()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#touch()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#touch()I:0") "spec.Counter#touch()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#touch()I") (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#touch()I:0") (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#touch()I" (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#touch()I" (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#touch()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#touch()I"

achates_tv_route_record _root_.Ir.doc "spec.Counter#touch()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#touch()I:0") "spec.Counter#touch()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#touch()I:0") (achates_tv_active% "active:spec.Counter#touch()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#touch()I:0") "spec.Counter#touch()I"

achates_tv_words _root_.Ir.doc "spec.Counter#touch()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0" ["spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I", "spec.TvEffectOrderKt#bump(Lspec/Counter;)I", "spec.TvEffectOrderKt#sum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0" ["spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I", "spec.TvEffectOrderKt#bump(Lspec/Counter;)I", "spec.TvEffectOrderKt#sum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0" ["spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I", "spec.TvEffectOrderKt#bump(Lspec/Counter;)I", "spec.TvEffectOrderKt#sum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0" ["spec.TvEffectOrderKt#bump(Lspec/Counter;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#bump(Lspec/Counter;)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" "spec.TvEffectOrderKt#sum(II)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0" ["spec.TvEffectOrderKt#bump(Lspec/Counter;)I", "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I", "spec.TvEffectOrderKt#sum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I:0") "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#divThenIndex([III)I:0" ["spec.TvEffectOrderKt#divThenIndex([III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0") "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I" (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I" (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0") "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#divThenIndex([III)I:0") "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0" ["spec.TvEffectOrderKt#indexThenDiv([III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0") "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I" (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I" (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0") "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#indexThenDiv([III)I:0") "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0" ["spec.TvEffectOrderKt#nullThenIndex([IIZ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0") "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I" (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I" (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0") "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#nullThenIndex([IIZ)I:0") "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0" ["spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0") "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I" (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I" (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0") "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I:0") "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0" ["spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0") "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I" (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I" (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0") "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I:0") "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#sum(II)I:0" ["spec.TvEffectOrderKt#sum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I" (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I" (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#sum(II)I:0") "spec.TvEffectOrderKt#sum(II)I"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" "spec.Counter#touch()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" "spec.Counter#touch()I"

achates_tv_active_leaf "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0" ["spec.Counter#touch()I", "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") "spec.Counter#touch()I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#touch()I") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_route_record _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") "spec.Counter#touch()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V:0") "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_words _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Counter"

achates_tv_subclass_index _root_.Ir.doc "spec.Counter"

achates_tv_class_node_index _root_.Ir.doc "spec.Counter"

achates_tv_class_last _root_.Ir.doc "spec.Counter"

achates_tv_tree_root _root_.Ir.doc "spec.Counter"

achates_tv_class_fields _root_.Ir.doc "spec.Counter"

achates_tv_class_names _root_.Ir.doc "spec.Counter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Counter"

achates_tv_variant_selected _root_.Ir.doc "spec.Counter"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Counter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Counter"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Counter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#touch()I" _root_.spec.Counter.touch

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsRead

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsReadReversed

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.bump

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" _root_.spec.TvEffectOrderKt.divInArg

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I" _root_.spec.TvEffectOrderKt.divThenIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I" _root_.spec.TvEffectOrderKt.indexThenDiv

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I" _root_.spec.TvEffectOrderKt.nullThenIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I" _root_.spec.TvEffectOrderKt.storeThenIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I" _root_.spec.TvEffectOrderKt.storeThenThrow

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I" _root_.spec.TvEffectOrderKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" _root_.spec.TvEffectOrderKt.thisCheck

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#touch()I" _root_.spec.Counter.touch _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#touch()I" _root_.spec.Counter.touch _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#touch()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Counter.touch.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#touch()I" _root_.spec.Counter.touch [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.bump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.bump _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#bump(Lspec/Counter;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvEffectOrderKt.bump.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.bump [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvEffectOrderKt#sum(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvEffectOrderKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#sum(II)I" _root_.spec.TvEffectOrderKt.sum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsRead _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I"
-- tv-kinds: call.static,expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvEffectOrderKt.argsRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsReadReversed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsReadReversed _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I"
-- tv-kinds: call.static,expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvEffectOrderKt.argsReadReversed.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsReadReversed [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvEffectOrderKt.argsTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I" _root_.spec.TvEffectOrderKt.argsTwice [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" _root_.spec.TvEffectOrderKt.divInArg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" _root_.spec.TvEffectOrderKt.divInArg _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvEffectOrderKt.divInArg.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I" _root_.spec.TvEffectOrderKt.divInArg [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#divThenIndex([III)I" _root_.spec.TvEffectOrderKt.divThenIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#divThenIndex([III)I" _root_.spec.TvEffectOrderKt.divThenIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#divThenIndex([III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvEffectOrderKt.divThenIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#divThenIndex([III)I" _root_.spec.TvEffectOrderKt.divThenIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#indexThenDiv([III)I" _root_.spec.TvEffectOrderKt.indexThenDiv _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#indexThenDiv([III)I" _root_.spec.TvEffectOrderKt.indexThenDiv _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#indexThenDiv([III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvEffectOrderKt.indexThenDiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#indexThenDiv([III)I" _root_.spec.TvEffectOrderKt.indexThenDiv [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#nullThenIndex([IIZ)I" _root_.spec.TvEffectOrderKt.nullThenIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#nullThenIndex([IIZ)I" _root_.spec.TvEffectOrderKt.nullThenIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#nullThenIndex([IIZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.TvEffectOrderKt.nullThenIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#nullThenIndex([IIZ)I" _root_.spec.TvEffectOrderKt.nullThenIndex [] [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I" _root_.spec.TvEffectOrderKt.storeThenIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I" _root_.spec.TvEffectOrderKt.storeThenIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvEffectOrderKt.storeThenIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I" _root_.spec.TvEffectOrderKt.storeThenIndex [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I" _root_.spec.TvEffectOrderKt.storeThenThrow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I" _root_.spec.TvEffectOrderKt.storeThenThrow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.field,place.local,stmt.assign,stmt.check.divisor,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvEffectOrderKt.storeThenThrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I" _root_.spec.TvEffectOrderKt.storeThenThrow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" _root_.spec.TvEffectOrderKt.thisCheck _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" _root_.spec.TvEffectOrderKt.thisCheck _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V"
-- tv-kinds: call.exact,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.TvEffectOrderKt.thisCheck.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V" _root_.spec.TvEffectOrderKt.thisCheck [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
