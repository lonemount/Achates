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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0" ["pitfall.PitBooleanArrayKt#asInt([ZI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0") "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0") "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#asInt([ZI)I:0") "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0" ["pitfall.PitBooleanArrayKt#countTrue([Z)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0") "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0") "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#countTrue([Z)I:0") "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0" ["pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0") "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0") "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#fromComparison([ZIII)I:0") "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0" ["pitfall.PitBooleanArrayKt#markPositive([Z[II)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0") "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0") "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#markPositive([Z[II)V:0") "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0" ["pitfall.PitBooleanArrayKt#negateAll([Z)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0") "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0") "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#negateAll([Z)V:0") "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0" ["pitfall.PitBooleanArrayKt#orIn([ZII)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0") "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0") "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#orIn([ZII)V:0") "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0" ["pitfall.PitBooleanArrayKt#primesUpTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0") "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0") "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#primesUpTo(I)I:0") "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0" ["pitfall.PitBooleanArrayKt#same([ZII)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0") "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0") "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#same([ZII)Z:0") "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0" ["pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0") "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0") "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z:0") "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0" ["pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0") "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0") "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z:0") "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0" ["pitfall.PitBooleanArrayKt#toBits([Z)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0") "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0") "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArrayKt#toBits([Z)I:0") "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.countTrue.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.negateAll.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.toBits.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArrayKt.primesUpTo.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I" _root_.pitfall.PitBooleanArrayKt.asInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I" _root_.pitfall.PitBooleanArrayKt.countTrue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArrayKt.fromComparison

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V" _root_.pitfall.PitBooleanArrayKt.markPositive

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V" _root_.pitfall.PitBooleanArrayKt.negateAll

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V" _root_.pitfall.PitBooleanArrayKt.orIn

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I" _root_.pitfall.PitBooleanArrayKt.primesUpTo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z" _root_.pitfall.PitBooleanArrayKt.same

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeFalseThenLoad

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeThenLoad

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I" _root_.pitfall.PitBooleanArrayKt.toBits

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#asInt([ZI)I" _root_.pitfall.PitBooleanArrayKt.asInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#asInt([ZI)I" _root_.pitfall.PitBooleanArrayKt.asInt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#asInt([ZI)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.asInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#asInt([ZI)I" _root_.pitfall.PitBooleanArrayKt.asInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#countTrue([Z)I" _root_.pitfall.PitBooleanArrayKt.countTrue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#countTrue([Z)I" _root_.pitfall.PitBooleanArrayKt.countTrue _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#countTrue([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.countTrue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#countTrue([Z)I" _root_.pitfall.PitBooleanArrayKt.countTrue [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArrayKt.fromComparison _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArrayKt.fromComparison _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.fromComparison.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArrayKt.fromComparison [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#markPositive([Z[II)V" _root_.pitfall.PitBooleanArrayKt.markPositive _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#markPositive([Z[II)V" _root_.pitfall.PitBooleanArrayKt.markPositive _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#markPositive([Z[II)V"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.markPositive.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#markPositive([Z[II)V" _root_.pitfall.PitBooleanArrayKt.markPositive [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#negateAll([Z)V" _root_.pitfall.PitBooleanArrayKt.negateAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#negateAll([Z)V" _root_.pitfall.PitBooleanArrayKt.negateAll _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#negateAll([Z)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.negateAll.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#negateAll([Z)V" _root_.pitfall.PitBooleanArrayKt.negateAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#orIn([ZII)V" _root_.pitfall.PitBooleanArrayKt.orIn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#orIn([ZII)V" _root_.pitfall.PitBooleanArrayKt.orIn _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#orIn([ZII)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ior,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.orIn.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#orIn([ZII)V" _root_.pitfall.PitBooleanArrayKt.orIn [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#primesUpTo(I)I" _root_.pitfall.PitBooleanArrayKt.primesUpTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#primesUpTo(I)I" _root_.pitfall.PitBooleanArrayKt.primesUpTo _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#primesUpTo(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpeq,op.icmpgt,op.imul,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.primesUpTo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#primesUpTo(I)I" _root_.pitfall.PitBooleanArrayKt.primesUpTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#same([ZII)Z" _root_.pitfall.PitBooleanArrayKt.same _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#same([ZII)Z" _root_.pitfall.PitBooleanArrayKt.same _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#same([ZII)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.same.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#same([ZII)Z" _root_.pitfall.PitBooleanArrayKt.same [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeFalseThenLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeFalseThenLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.storeFalseThenLoad.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeFalseThenLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeThenLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeThenLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.storeThenLoad.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArrayKt.storeThenLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#toBits([Z)I" _root_.pitfall.PitBooleanArrayKt.toBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArrayKt#toBits([Z)I" _root_.pitfall.PitBooleanArrayKt.toBits _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArrayKt#toBits([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.ior,op.ishl,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArrayKt.toBits.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArrayKt#toBits([Z)I" _root_.pitfall.PitBooleanArrayKt.toBits [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
