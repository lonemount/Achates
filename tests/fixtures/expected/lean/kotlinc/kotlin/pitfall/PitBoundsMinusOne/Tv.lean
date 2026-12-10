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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0" ["pitfall.PitBoundsMinusOneKt#fromEnd([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0") "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0") "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#fromEnd([II)I:0") "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0" ["pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0") "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0") "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I:0") "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0" ["pitfall.PitBoundsMinusOneKt#loadBefore([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0") "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0") "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBefore([II)I:0") "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0" ["pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0") "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0") "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z:0") "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0" ["pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0" ["pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0" ["pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0") "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0") "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J:0") "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0" ["pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I:0") "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0" ["pitfall.PitBoundsMinusOneKt#loadConst([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0") "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0") "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#loadConst([I)I:0") "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0" ["pitfall.PitBoundsMinusOneKt#prev([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0") "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0") "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#prev([II)I:0") "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0" ["pitfall.PitBoundsMinusOneKt#storeBefore([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0") "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0") "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeBefore([III)V:0") "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0" ["pitfall.PitBoundsMinusOneKt#storeConst([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0") "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0") "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOneKt#storeConst([I)V:0") "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOneKt.fromEnd

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOneKt.lastOfEmpty

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOneKt.loadBefore

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeBool

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I" _root_.pitfall.PitBoundsMinusOneKt.loadConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I" _root_.pitfall.PitBoundsMinusOneKt.prev

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOneKt.storeBefore

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V" _root_.pitfall.PitBoundsMinusOneKt.storeConst

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOneKt.fromEnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOneKt.fromEnd _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#fromEnd([II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.fromEnd.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOneKt.fromEnd [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOneKt.lastOfEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOneKt.lastOfEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.lastOfEmpty.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOneKt.lastOfEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOneKt.loadBefore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOneKt.loadBefore _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#loadBefore([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.loadBefore.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOneKt.loadBefore [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.isub,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.loadBeforeBool.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeBool [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.loadBeforeByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeByte [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeChar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.loadBeforeChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeChar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.loadBeforeLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeShort _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.loadBeforeShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOneKt.loadBeforeShort [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadConst([I)I" _root_.pitfall.PitBoundsMinusOneKt.loadConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#loadConst([I)I" _root_.pitfall.PitBoundsMinusOneKt.loadConst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#loadConst([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.loadConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#loadConst([I)I" _root_.pitfall.PitBoundsMinusOneKt.loadConst [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#prev([II)I" _root_.pitfall.PitBoundsMinusOneKt.prev _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#prev([II)I" _root_.pitfall.PitBoundsMinusOneKt.prev _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#prev([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.prev.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#prev([II)I" _root_.pitfall.PitBoundsMinusOneKt.prev [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOneKt.storeBefore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOneKt.storeBefore _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#storeBefore([III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.storeBefore.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOneKt.storeBefore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#storeConst([I)V" _root_.pitfall.PitBoundsMinusOneKt.storeConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOneKt#storeConst([I)V" _root_.pitfall.PitBoundsMinusOneKt.storeConst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOneKt#storeConst([I)V"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOneKt.storeConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOneKt#storeConst([I)V" _root_.pitfall.PitBoundsMinusOneKt.storeConst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
