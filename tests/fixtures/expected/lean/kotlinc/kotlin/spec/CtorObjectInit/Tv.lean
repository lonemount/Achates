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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Duo#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Empty#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Wide#<init>(JIZBSC)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Duo"

achates_tv_class_position _root_.Ir.doc "spec.Duo"

achates_tv_word_vertex _root_.Ir.doc "spec.Duo"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Empty"

achates_tv_class_position _root_.Ir.doc "spec.Empty"

achates_tv_word_vertex _root_.Ir.doc "spec.Empty"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Wide"

achates_tv_class_position _root_.Ir.doc "spec.Wide"

achates_tv_word_vertex _root_.Ir.doc "spec.Wide"

achates_tv_word_class_closed _root_.Ir.doc "spec.Duo"

achates_tv_word_class_closed _root_.Ir.doc "spec.Empty"

achates_tv_word_class_closed _root_.Ir.doc "spec.Wide"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Duo#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Empty#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Wide#<init>(JIZBSC)V"

achates_tv_activation_root _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I" "spec.Empty#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I" "spec.CtorObjectInitKt#emptyObject(I)I" "spec.Empty#<init>()V"

achates_tv_active_leaf "active:spec.CtorObjectInitKt#emptyObject(I)I:0" ["spec.CtorObjectInitKt#emptyObject(I)I", "spec.Empty#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") "spec.Empty#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Empty#<init>()V") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I" (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I" (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Empty#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") "spec.Empty#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#emptyObject(I)I:0") "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_words _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I" "spec.Duo#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I" "spec.CtorObjectInitKt#makeSum(II)I" "spec.Duo#<init>(II)V"

achates_tv_active_leaf "active:spec.CtorObjectInitKt#makeSum(II)I:0" ["spec.CtorObjectInitKt#makeSum(II)I", "spec.Duo#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") "spec.Duo#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Duo#<init>(II)V") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I" (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I" (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Duo#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") "spec.Duo#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeSum(II)I:0") "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_words _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J" "spec.Wide#<init>(JIZBSC)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J" "spec.CtorObjectInitKt#makeWide(JIZBSC)J" "spec.Wide#<init>(JIZBSC)V"

achates_tv_active_leaf "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0" ["spec.CtorObjectInitKt#makeWide(JIZBSC)J", "spec.Wide#<init>(JIZBSC)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") "spec.Wide#<init>(JIZBSC)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J" (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J" (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_reads _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_route_record _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_route_record _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") "spec.Wide#<init>(JIZBSC)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#makeWide(JIZBSC)J:0") "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_words _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J"

achates_tv_activation_root _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" "spec.Duo#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" "spec.Duo#<init>(II)V"

achates_tv_active_leaf "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0" ["spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;", "spec.Duo#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") "spec.Duo#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Duo#<init>(II)V") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_reads _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_route_record _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") "spec.Duo#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;:0") "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_words _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"

achates_tv_activation_root _root_.Ir.doc "spec.Duo#<init>(II)V"

achates_tv_active_leaf "active:spec.Duo#<init>(II)V:0" ["spec.Duo#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Duo#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Duo#<init>(II)V:0") "spec.Duo#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Duo#<init>(II)V") (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Duo#<init>(II)V:0") (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Duo#<init>(II)V" (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Duo#<init>(II)V" (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Duo#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Duo#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Duo#<init>(II)V:0") "spec.Duo#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Duo#<init>(II)V:0") (achates_tv_active% "active:spec.Duo#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Duo#<init>(II)V:0") "spec.Duo#<init>(II)V"

achates_tv_words _root_.Ir.doc "spec.Duo#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "spec.Empty#<init>()V"

achates_tv_active_leaf "active:spec.Empty#<init>()V:0" ["spec.Empty#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.Empty#<init>()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Empty#<init>()V:0") "spec.Empty#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Empty#<init>()V") (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Empty#<init>()V:0") (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Empty#<init>()V" (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Empty#<init>()V" (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Empty#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Empty#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Empty#<init>()V:0") "spec.Empty#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Empty#<init>()V:0") (achates_tv_active% "active:spec.Empty#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Empty#<init>()V:0") "spec.Empty#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Empty#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V"

achates_tv_active_leaf "active:spec.Wide#<init>(JIZBSC)V:0" ["spec.Wide#<init>(JIZBSC)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0") "spec.Wide#<init>(JIZBSC)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V" (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V" (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_reads _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0") "spec.Wide#<init>(JIZBSC)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Wide#<init>(JIZBSC)V:0") "spec.Wide#<init>(JIZBSC)V"

achates_tv_words _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Duo"

achates_tv_subclass_index _root_.Ir.doc "spec.Duo"

achates_tv_class_node_index _root_.Ir.doc "spec.Duo"

achates_tv_class_last _root_.Ir.doc "spec.Duo"

achates_tv_tree_root _root_.Ir.doc "spec.Duo"

achates_tv_class_fields _root_.Ir.doc "spec.Duo"

achates_tv_class_names _root_.Ir.doc "spec.Duo"

achates_tv_class_chain _root_.Ir.doc "spec.Empty"

achates_tv_subclass_index _root_.Ir.doc "spec.Empty"

achates_tv_class_node_index _root_.Ir.doc "spec.Empty"

achates_tv_class_last _root_.Ir.doc "spec.Empty"

achates_tv_tree_root _root_.Ir.doc "spec.Empty"

achates_tv_class_fields _root_.Ir.doc "spec.Empty"

achates_tv_class_names _root_.Ir.doc "spec.Empty"

achates_tv_class_chain _root_.Ir.doc "spec.Wide"

achates_tv_subclass_index _root_.Ir.doc "spec.Wide"

achates_tv_class_node_index _root_.Ir.doc "spec.Wide"

achates_tv_class_last _root_.Ir.doc "spec.Wide"

achates_tv_tree_root _root_.Ir.doc "spec.Wide"

achates_tv_class_fields _root_.Ir.doc "spec.Wide"

achates_tv_class_names _root_.Ir.doc "spec.Wide"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Duo"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Empty"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Wide"

achates_tv_variant_selected _root_.Ir.doc "spec.Duo"

achates_tv_variant_selected _root_.Ir.doc "spec.Empty"

achates_tv_variant_selected _root_.Ir.doc "spec.Wide"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Duo"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Duo"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Empty"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Empty"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Wide"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Wide"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Duo"

achates_tv_value_fields _root_.Ir.doc "spec.Empty"

achates_tv_value_fields _root_.Ir.doc "spec.Wide"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Duo"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Empty"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Wide"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I" _root_.spec.CtorObjectInitKt.emptyObject

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I" _root_.spec.CtorObjectInitKt.makeSum

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J" _root_.spec.CtorObjectInitKt.makeWide

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" _root_.spec.CtorObjectInitKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.Duo#<init>(II)V" _root_.spec.Duo.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Empty#<init>()V" _root_.spec.Empty.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V" _root_.spec.Wide.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Empty#<init>()V" _root_.spec.Empty.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Empty#<init>()V" _root_.spec.Empty.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Empty#<init>()V"
-- tv-kinds: constructor,stmt.return,type.V,type.cls
-- tv-covered: yes
theorem spec.Empty.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Empty#<init>()V" _root_.spec.Empty.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#emptyObject(I)I" _root_.spec.CtorObjectInitKt.emptyObject _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#emptyObject(I)I" _root_.spec.CtorObjectInitKt.emptyObject _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorObjectInitKt#emptyObject(I)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,expr.new,op.iadd,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CtorObjectInitKt.emptyObject.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorObjectInitKt#emptyObject(I)I" _root_.spec.CtorObjectInitKt.emptyObject [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Duo#<init>(II)V" _root_.spec.Duo.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Duo#<init>(II)V" _root_.spec.Duo.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Duo#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Duo.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Duo#<init>(II)V" _root_.spec.Duo.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#makeSum(II)I" _root_.spec.CtorObjectInitKt.makeSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#makeSum(II)I" _root_.spec.CtorObjectInitKt.makeSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorObjectInitKt#makeSum(II)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CtorObjectInitKt.makeSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorObjectInitKt#makeSum(II)I" _root_.spec.CtorObjectInitKt.makeSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Wide#<init>(JIZBSC)V" _root_.spec.Wide.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Wide#<init>(JIZBSC)V" _root_.spec.Wide.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Wide#<init>(JIZBSC)V"
-- tv-kinds: constructor,expr.conv,expr.load,op.ofBool,op.ofByte,op.ofChar,op.ofShort,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.C,type.I,type.J,type.S,type.V,type.Z,type.cls
-- tv-covered: yes
theorem spec.Wide.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Wide#<init>(JIZBSC)V" _root_.spec.Wide.new [] [(.inRange 3), (.inRange 4), (.inRange 5), (.inRange 6), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#makeWide(JIZBSC)J" _root_.spec.CtorObjectInitKt.makeWide _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#makeWide(JIZBSC)J" _root_.spec.CtorObjectInitKt.makeWide _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorObjectInitKt#makeWide(JIZBSC)J"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.new,op.i2l,op.icmpeq,op.ladd,op.ofBool,op.ofByte,op.ofChar,op.ofShort,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.CtorObjectInitKt.makeWide.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorObjectInitKt#makeWide(JIZBSC)J" _root_.spec.CtorObjectInitKt.makeWide [] [(.inRange 2), (.inRange 3), (.inRange 4), (.inRange 5), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" _root_.spec.CtorObjectInitKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" _root_.spec.CtorObjectInitKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CtorObjectInitKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;" _root_.spec.CtorObjectInitKt.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
