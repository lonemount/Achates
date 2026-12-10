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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Defaults#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#afterWrite(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#allZero()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#defBool()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#defByte()B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#defChar()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#defInt()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#defLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldDefaults#defShort()S"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Defaults"

achates_tv_class_position _root_.Ir.doc "spec.Defaults"

achates_tv_word_vertex _root_.Ir.doc "spec.Defaults"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.NullArray"

achates_tv_class_position _root_.Ir.doc "spec.NullArray"

achates_tv_word_vertex _root_.Ir.doc "spec.NullArray"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.NullObject"

achates_tv_class_position _root_.Ir.doc "spec.NullObject"

achates_tv_word_vertex _root_.Ir.doc "spec.NullObject"

achates_tv_word_class_closed _root_.Ir.doc "spec.Defaults"

achates_tv_word_class_closed _root_.Ir.doc "spec.NullArray"

achates_tv_word_class_closed _root_.Ir.doc "spec.NullObject"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Defaults#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#afterWrite(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#allZero()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defBool()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defByte()B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defChar()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defInt()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defShort()S"

achates_tv_activation_root _root_.Ir.doc "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.Defaults#<init>()V:0" ["spec.Defaults#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.Defaults#<init>()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Defaults#<init>()V:0") "spec.Defaults#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Defaults#<init>()V:0") (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Defaults#<init>()V" (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Defaults#<init>()V" (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Defaults#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Defaults#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Defaults#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Defaults#<init>()V:0") "spec.Defaults#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Defaults#<init>()V:0") (achates_tv_active% "active:spec.Defaults#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Defaults#<init>()V:0") "spec.Defaults#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Defaults#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J" "spec.FieldDefaults#afterWrite(I)J" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#afterWrite(I)J:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#afterWrite(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") "spec.FieldDefaults#afterWrite(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J" (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J" (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") "spec.FieldDefaults#afterWrite(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#afterWrite(I)J:0") "spec.FieldDefaults#afterWrite(I)J"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#allZero()J"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#allZero()J" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#allZero()J" "spec.FieldDefaults#allZero()J" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#allZero()J:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#allZero()J"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") "spec.FieldDefaults#allZero()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#allZero()J") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#allZero()J" (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#allZero()J" (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#allZero()J"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#allZero()J"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#allZero()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") "spec.FieldDefaults#allZero()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#allZero()J:0") "spec.FieldDefaults#allZero()J"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#allZero()J"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#defBool()Z"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#defBool()Z" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#defBool()Z" "spec.FieldDefaults#defBool()Z" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#defBool()Z:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#defBool()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") "spec.FieldDefaults#defBool()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#defBool()Z") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#defBool()Z" (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#defBool()Z" (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#defBool()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#defBool()Z"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#defBool()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") "spec.FieldDefaults#defBool()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defBool()Z:0") "spec.FieldDefaults#defBool()Z"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#defBool()Z"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#defByte()B"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#defByte()B" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#defByte()B" "spec.FieldDefaults#defByte()B" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#defByte()B:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#defByte()B"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") "spec.FieldDefaults#defByte()B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#defByte()B") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#defByte()B" (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#defByte()B" (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#defByte()B"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#defByte()B"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#defByte()B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") "spec.FieldDefaults#defByte()B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defByte()B:0") "spec.FieldDefaults#defByte()B"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#defByte()B"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#defChar()C"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#defChar()C" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#defChar()C" "spec.FieldDefaults#defChar()C" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#defChar()C:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#defChar()C"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") "spec.FieldDefaults#defChar()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#defChar()C") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#defChar()C" (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#defChar()C" (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#defChar()C"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#defChar()C"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#defChar()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") "spec.FieldDefaults#defChar()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defChar()C:0") "spec.FieldDefaults#defChar()C"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#defChar()C"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#defInt()I"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#defInt()I" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#defInt()I" "spec.FieldDefaults#defInt()I" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#defInt()I:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#defInt()I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") "spec.FieldDefaults#defInt()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#defInt()I") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#defInt()I" (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#defInt()I" (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#defInt()I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#defInt()I"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#defInt()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") "spec.FieldDefaults#defInt()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defInt()I:0") "spec.FieldDefaults#defInt()I"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#defInt()I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#defLong()J"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#defLong()J" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#defLong()J" "spec.FieldDefaults#defLong()J" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#defLong()J:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#defLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") "spec.FieldDefaults#defLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#defLong()J") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#defLong()J" (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#defLong()J" (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#defLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#defLong()J"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#defLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") "spec.FieldDefaults#defLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defLong()J:0") "spec.FieldDefaults#defLong()J"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#defLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.FieldDefaults#defShort()S"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldDefaults#defShort()S" "spec.Defaults#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldDefaults#defShort()S" "spec.FieldDefaults#defShort()S" "spec.Defaults#<init>()V"

achates_tv_active_leaf "active:spec.FieldDefaults#defShort()S:0" ["spec.Defaults#<init>()V", "spec.FieldDefaults#defShort()S"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") "spec.Defaults#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") "spec.FieldDefaults#defShort()S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Defaults#<init>()V") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldDefaults#defShort()S") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldDefaults#defShort()S" (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldDefaults#defShort()S" (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_reads _root_.Ir.doc "spec.FieldDefaults#defShort()S"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldDefaults#defShort()S"

achates_tv_route_record _root_.Ir.doc "spec.FieldDefaults#defShort()S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") "spec.Defaults#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") "spec.FieldDefaults#defShort()S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldDefaults#defShort()S:0") "spec.FieldDefaults#defShort()S"

achates_tv_words _root_.Ir.doc "spec.FieldDefaults#defShort()S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Defaults"

achates_tv_subclass_index _root_.Ir.doc "spec.Defaults"

achates_tv_class_node_index _root_.Ir.doc "spec.Defaults"

achates_tv_class_last _root_.Ir.doc "spec.Defaults"

achates_tv_tree_root _root_.Ir.doc "spec.Defaults"

achates_tv_class_fields _root_.Ir.doc "spec.Defaults"

achates_tv_class_names _root_.Ir.doc "spec.Defaults"

achates_tv_class_chain _root_.Ir.doc "spec.NullArray"

achates_tv_subclass_index _root_.Ir.doc "spec.NullArray"

achates_tv_class_node_index _root_.Ir.doc "spec.NullArray"

achates_tv_class_last _root_.Ir.doc "spec.NullArray"

achates_tv_tree_root _root_.Ir.doc "spec.NullArray"

achates_tv_class_fields _root_.Ir.doc "spec.NullArray"

achates_tv_class_names _root_.Ir.doc "spec.NullArray"

achates_tv_class_chain _root_.Ir.doc "spec.NullObject"

achates_tv_subclass_index _root_.Ir.doc "spec.NullObject"

achates_tv_class_node_index _root_.Ir.doc "spec.NullObject"

achates_tv_class_last _root_.Ir.doc "spec.NullObject"

achates_tv_tree_root _root_.Ir.doc "spec.NullObject"

achates_tv_class_fields _root_.Ir.doc "spec.NullObject"

achates_tv_class_names _root_.Ir.doc "spec.NullObject"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Defaults"

achates_tv_variant_parent_index _root_.Ir.doc "spec.NullArray"

achates_tv_variant_parent_index _root_.Ir.doc "spec.NullObject"

achates_tv_variant_selected _root_.Ir.doc "spec.Defaults"

achates_tv_variant_selected _root_.Ir.doc "spec.NullArray"

achates_tv_variant_selected _root_.Ir.doc "spec.NullObject"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Defaults"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Defaults"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.NullArray"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.NullArray"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.NullObject"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.NullObject"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "spec.Defaults"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Defaults"

achates_tv_value_fields _root_.Ir.doc "spec.NullArray"

achates_tv_value_fields _root_.Ir.doc "spec.NullObject"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Defaults"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Defaults#<init>()V" _root_.spec.Defaults.new

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J" _root_.spec.FieldDefaults.afterWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#allZero()J" _root_.spec.FieldDefaults.allZero

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#defBool()Z" _root_.spec.FieldDefaults.defBool

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#defByte()B" _root_.spec.FieldDefaults.defByte

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#defChar()C" _root_.spec.FieldDefaults.defChar

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#defInt()I" _root_.spec.FieldDefaults.defInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#defLong()J" _root_.spec.FieldDefaults.defLong

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldDefaults#defShort()S" _root_.spec.FieldDefaults.defShort

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Defaults#<init>()V" _root_.spec.Defaults.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Defaults#<init>()V" _root_.spec.Defaults.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Defaults#<init>()V"
-- tv-kinds: constructor,stmt.return,type.B,type.C,type.I,type.J,type.S,type.V,type.Z,type.cls
-- tv-covered: yes
theorem spec.Defaults.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Defaults#<init>()V" _root_.spec.Defaults.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#afterWrite(I)J" _root_.spec.FieldDefaults.afterWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#afterWrite(I)J" _root_.spec.FieldDefaults.afterWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#afterWrite(I)J"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.new,op.i2l,op.i2s,op.icmpeq,op.ladd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.afterWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#afterWrite(I)J" _root_.spec.FieldDefaults.afterWrite [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#allZero()J" _root_.spec.FieldDefaults.allZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#allZero()J" _root_.spec.FieldDefaults.allZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#allZero()J"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.new,op.i2l,op.icmpeq,op.ladd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.allZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#allZero()J" _root_.spec.FieldDefaults.allZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defBool()Z" _root_.spec.FieldDefaults.defBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defBool()Z" _root_.spec.FieldDefaults.defBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#defBool()Z"
-- tv-kinds: call.exact,expr.conv,expr.load,expr.new,op.toBool,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.defBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#defBool()Z" _root_.spec.FieldDefaults.defBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defByte()B" _root_.spec.FieldDefaults.defByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defByte()B" _root_.spec.FieldDefaults.defByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#defByte()B"
-- tv-kinds: call.exact,expr.conv,expr.load,expr.new,op.toByte,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.defByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#defByte()B" _root_.spec.FieldDefaults.defByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defChar()C" _root_.spec.FieldDefaults.defChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defChar()C" _root_.spec.FieldDefaults.defChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#defChar()C"
-- tv-kinds: call.exact,expr.conv,expr.load,expr.new,op.toChar,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.defChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#defChar()C" _root_.spec.FieldDefaults.defChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defInt()I" _root_.spec.FieldDefaults.defInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defInt()I" _root_.spec.FieldDefaults.defInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#defInt()I"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.defInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#defInt()I" _root_.spec.FieldDefaults.defInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defLong()J" _root_.spec.FieldDefaults.defLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defLong()J" _root_.spec.FieldDefaults.defLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#defLong()J"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.defLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#defLong()J" _root_.spec.FieldDefaults.defLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defShort()S" _root_.spec.FieldDefaults.defShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldDefaults#defShort()S" _root_.spec.FieldDefaults.defShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldDefaults#defShort()S"
-- tv-kinds: call.exact,expr.conv,expr.load,expr.new,op.toShort,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldDefaults.defShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldDefaults#defShort()S" _root_.spec.FieldDefaults.defShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
