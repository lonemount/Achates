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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0" ["pitfall.PitBoundsMinusOne#fromEnd([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0") "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0") "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#fromEnd([II)I:0") "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0" ["pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0") "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0") "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#lastOfEmpty([I)I:0") "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0" ["pitfall.PitBoundsMinusOne#loadBefore([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0") "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0") "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBefore([II)I:0") "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0" ["pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0") "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0") "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z:0") "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0" ["pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0" ["pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0" ["pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0") "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0") "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J:0") "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0" ["pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I:0") "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0" ["pitfall.PitBoundsMinusOne#loadConst([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0") "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0") "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#loadConst([I)I:0") "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#prev([II)I:0" ["pitfall.PitBoundsMinusOne#prev([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0") "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0") "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#prev([II)I:0") "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0" ["pitfall.PitBoundsMinusOne#storeBefore([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0") "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0") "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeBefore([III)V:0") "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0" ["pitfall.PitBoundsMinusOne#storeConst([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0") "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V" (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0") "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMinusOne#storeConst([I)V:0") "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOne.fromEnd

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOne.lastOfEmpty

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOne.loadBefore

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOne.loadBeforeBool

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOne.loadBeforeLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I" _root_.pitfall.PitBoundsMinusOne.loadConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I" _root_.pitfall.PitBoundsMinusOne.prev

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOne.storeBefore

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V" _root_.pitfall.PitBoundsMinusOne.storeConst

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOne.fromEnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOne.fromEnd _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#fromEnd([II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.fromEnd.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#fromEnd([II)I" _root_.pitfall.PitBoundsMinusOne.fromEnd [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOne.lastOfEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOne.lastOfEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.lastOfEmpty.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#lastOfEmpty([I)I" _root_.pitfall.PitBoundsMinusOne.lastOfEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOne.loadBefore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOne.loadBefore _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#loadBefore([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.loadBefore.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBefore([II)I" _root_.pitfall.PitBoundsMinusOne.loadBefore [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOne.loadBeforeBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOne.loadBeforeBool _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.isub,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.loadBeforeBool.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeBool([ZI)Z" _root_.pitfall.PitBoundsMinusOne.loadBeforeBool [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.loadBeforeByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeByte([BI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeByte [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeChar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.loadBeforeChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeChar([CI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeChar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOne.loadBeforeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOne.loadBeforeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.loadBeforeLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeLong([JI)J" _root_.pitfall.PitBoundsMinusOne.loadBeforeLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeShort _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.loadBeforeShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadBeforeShort([SI)I" _root_.pitfall.PitBoundsMinusOne.loadBeforeShort [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadConst([I)I" _root_.pitfall.PitBoundsMinusOne.loadConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#loadConst([I)I" _root_.pitfall.PitBoundsMinusOne.loadConst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#loadConst([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.loadConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#loadConst([I)I" _root_.pitfall.PitBoundsMinusOne.loadConst [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#prev([II)I" _root_.pitfall.PitBoundsMinusOne.prev _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#prev([II)I" _root_.pitfall.PitBoundsMinusOne.prev _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#prev([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.prev.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#prev([II)I" _root_.pitfall.PitBoundsMinusOne.prev [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOne.storeBefore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOne.storeBefore _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#storeBefore([III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.storeBefore.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeBefore([III)V" _root_.pitfall.PitBoundsMinusOne.storeBefore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#storeConst([I)V" _root_.pitfall.PitBoundsMinusOne.storeConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMinusOne#storeConst([I)V" _root_.pitfall.PitBoundsMinusOne.storeConst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMinusOne#storeConst([I)V"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsMinusOne.storeConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMinusOne#storeConst([I)V" _root_.pitfall.PitBoundsMinusOne.storeConst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
