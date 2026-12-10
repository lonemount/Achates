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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#asInt([ZI)I:0" ["pitfall.PitBooleanArray#asInt([ZI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0") "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I" (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I" (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0") "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#asInt([ZI)I:0") "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#countTrue([Z)I:0" ["pitfall.PitBooleanArray#countTrue([Z)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0") "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0") "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#countTrue([Z)I:0") "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0" ["pitfall.PitBooleanArray#fromComparison([ZIII)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0") "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I" (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I" (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0") "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#fromComparison([ZIII)I:0") "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0" ["pitfall.PitBooleanArray#markPositive([Z[II)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0") "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V" (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V" (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0") "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#markPositive([Z[II)V:0") "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#negateAll([Z)V:0" ["pitfall.PitBooleanArray#negateAll([Z)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0") "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V" (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V" (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0") "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#negateAll([Z)V:0") "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#orIn([ZII)V:0" ["pitfall.PitBooleanArray#orIn([ZII)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0") "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V" (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V" (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0") "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#orIn([ZII)V:0") "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#primesUpTo(I)I:0" ["pitfall.PitBooleanArray#primesUpTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0") "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I" (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I" (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0") "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#primesUpTo(I)I:0") "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#same([ZII)Z:0" ["pitfall.PitBooleanArray#same([ZII)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0") "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z" (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z" (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0") "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#same([ZII)Z:0") "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0" ["pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0") "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0") "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z:0") "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0" ["pitfall.PitBooleanArray#storeThenLoad([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0") "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z" (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0") "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#storeThenLoad([ZI)Z:0") "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_active_leaf "active:pitfall.PitBooleanArray#toBits([Z)I:0" ["pitfall.PitBooleanArray#toBits([Z)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0") "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I" (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0") "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBooleanArray#toBits([Z)I:0") "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.countTrue.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.negateAll.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.toBits.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBooleanArray.primesUpTo.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBooleanArray.primesUpTo.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I" _root_.pitfall.PitBooleanArray.asInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I" _root_.pitfall.PitBooleanArray.countTrue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArray.fromComparison

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V" _root_.pitfall.PitBooleanArray.markPositive

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V" _root_.pitfall.PitBooleanArray.negateAll

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V" _root_.pitfall.PitBooleanArray.orIn

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I" _root_.pitfall.PitBooleanArray.primesUpTo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z" _root_.pitfall.PitBooleanArray.same

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeFalseThenLoad

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeThenLoad

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I" _root_.pitfall.PitBooleanArray.toBits

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#asInt([ZI)I" _root_.pitfall.PitBooleanArray.asInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#asInt([ZI)I" _root_.pitfall.PitBooleanArray.asInt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#asInt([ZI)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArray.asInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#asInt([ZI)I" _root_.pitfall.PitBooleanArray.asInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#countTrue([Z)I" _root_.pitfall.PitBooleanArray.countTrue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#countTrue([Z)I" _root_.pitfall.PitBooleanArray.countTrue _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#countTrue([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArray.countTrue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#countTrue([Z)I" _root_.pitfall.PitBooleanArray.countTrue [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArray.fromComparison _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArray.fromComparison _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#fromComparison([ZIII)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArray.fromComparison.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#fromComparison([ZIII)I" _root_.pitfall.PitBooleanArray.fromComparison [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#markPositive([Z[II)V" _root_.pitfall.PitBooleanArray.markPositive _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#markPositive([Z[II)V" _root_.pitfall.PitBooleanArray.markPositive _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#markPositive([Z[II)V"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArray.markPositive.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#markPositive([Z[II)V" _root_.pitfall.PitBooleanArray.markPositive [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#negateAll([Z)V" _root_.pitfall.PitBooleanArray.negateAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#negateAll([Z)V" _root_.pitfall.PitBooleanArray.negateAll _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#negateAll([Z)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArray.negateAll.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#negateAll([Z)V" _root_.pitfall.PitBooleanArray.negateAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#orIn([ZII)V" _root_.pitfall.PitBooleanArray.orIn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#orIn([ZII)V" _root_.pitfall.PitBooleanArray.orIn _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#orIn([ZII)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ior,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArray.orIn.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#orIn([ZII)V" _root_.pitfall.PitBooleanArray.orIn [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#primesUpTo(I)I" _root_.pitfall.PitBooleanArray.primesUpTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#primesUpTo(I)I" _root_.pitfall.PitBooleanArray.primesUpTo _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#primesUpTo(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpeq,op.icmpgt,op.imul,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArray.primesUpTo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#primesUpTo(I)I" _root_.pitfall.PitBooleanArray.primesUpTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#same([ZII)Z" _root_.pitfall.PitBooleanArray.same _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#same([ZII)Z" _root_.pitfall.PitBooleanArray.same _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#same([ZII)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArray.same.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#same([ZII)Z" _root_.pitfall.PitBooleanArray.same [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeFalseThenLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeFalseThenLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArray.storeFalseThenLoad.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#storeFalseThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeFalseThenLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeThenLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeThenLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#storeThenLoad([ZI)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBooleanArray.storeThenLoad.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#storeThenLoad([ZI)Z" _root_.pitfall.PitBooleanArray.storeThenLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#toBits([Z)I" _root_.pitfall.PitBooleanArray.toBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBooleanArray#toBits([Z)I" _root_.pitfall.PitBooleanArray.toBits _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBooleanArray#toBits([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.ior,op.ishl,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBooleanArray.toBits.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBooleanArray#toBits([Z)I" _root_.pitfall.PitBooleanArray.toBits [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
