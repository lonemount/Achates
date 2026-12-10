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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#boolOps([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#byteGrid(I)[[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#byteOps([BII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#byteRet(BI)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#charGrid([[CII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#charOps([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#charRet(CI)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#countTrue([Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#cube(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#longArr([JIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#longGrid(II)[[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#mixed(SCB)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#shortOps([SII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#shortVoid([SS)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Narrow#sumBytes([B)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolOps([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteGrid(I)[[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteOps([BII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteRet(BI)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charGrid([[CII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charOps([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charRet(CI)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#countTrue([Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#cube(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#longArr([JIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#longGrid(II)[[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#mixed(SCB)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortOps([SII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortVoid([SS)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#sumBytes([B)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#boolOps([ZI)Z"

achates_tv_active_leaf "active:review.Narrow#boolOps([ZI)Z:0" ["review.Narrow#boolOps([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0") "review.Narrow#boolOps([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#boolOps([ZI)Z") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#boolOps([ZI)Z" (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#boolOps([ZI)Z" (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#boolOps([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#boolOps([ZI)Z"

achates_tv_route_record _root_.Ir.doc "review.Narrow#boolOps([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0") "review.Narrow#boolOps([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#boolOps([ZI)Z:0") "review.Narrow#boolOps([ZI)Z"

achates_tv_words _root_.Ir.doc "review.Narrow#boolOps([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#byteGrid(I)[[B"

achates_tv_active_leaf "active:review.Narrow#byteGrid(I)[[B:0" ["review.Narrow#byteGrid(I)[[B"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0") "review.Narrow#byteGrid(I)[[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#byteGrid(I)[[B") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#byteGrid(I)[[B" (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#byteGrid(I)[[B" (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#byteGrid(I)[[B"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#byteGrid(I)[[B"

achates_tv_route_record _root_.Ir.doc "review.Narrow#byteGrid(I)[[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0") "review.Narrow#byteGrid(I)[[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteGrid(I)[[B:0") "review.Narrow#byteGrid(I)[[B"

achates_tv_words _root_.Ir.doc "review.Narrow#byteGrid(I)[[B"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#byteOps([BII)I"

achates_tv_active_leaf "active:review.Narrow#byteOps([BII)I:0" ["review.Narrow#byteOps([BII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0") "review.Narrow#byteOps([BII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#byteOps([BII)I") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#byteOps([BII)I" (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#byteOps([BII)I" (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#byteOps([BII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#byteOps([BII)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#byteOps([BII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0") "review.Narrow#byteOps([BII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteOps([BII)I:0") "review.Narrow#byteOps([BII)I"

achates_tv_words _root_.Ir.doc "review.Narrow#byteOps([BII)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#byteRet(BI)B"

achates_tv_active_leaf "active:review.Narrow#byteRet(BI)B:0" ["review.Narrow#byteRet(BI)B"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0") "review.Narrow#byteRet(BI)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#byteRet(BI)B") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#byteRet(BI)B" (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#byteRet(BI)B" (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#byteRet(BI)B"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#byteRet(BI)B"

achates_tv_route_record _root_.Ir.doc "review.Narrow#byteRet(BI)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0") "review.Narrow#byteRet(BI)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#byteRet(BI)B:0") "review.Narrow#byteRet(BI)B"

achates_tv_words _root_.Ir.doc "review.Narrow#byteRet(BI)B"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#charGrid([[CII)I"

achates_tv_active_leaf "active:review.Narrow#charGrid([[CII)I:0" ["review.Narrow#charGrid([[CII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0") "review.Narrow#charGrid([[CII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#charGrid([[CII)I") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#charGrid([[CII)I" (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#charGrid([[CII)I" (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#charGrid([[CII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#charGrid([[CII)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#charGrid([[CII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0") "review.Narrow#charGrid([[CII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charGrid([[CII)I:0") "review.Narrow#charGrid([[CII)I"

achates_tv_words _root_.Ir.doc "review.Narrow#charGrid([[CII)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#charOps([CI)I"

achates_tv_active_leaf "active:review.Narrow#charOps([CI)I:0" ["review.Narrow#charOps([CI)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#charOps([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#charOps([CI)I:0") "review.Narrow#charOps([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#charOps([CI)I") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#charOps([CI)I" (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#charOps([CI)I" (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#charOps([CI)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#charOps([CI)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#charOps([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0") "review.Narrow#charOps([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charOps([CI)I:0") "review.Narrow#charOps([CI)I"

achates_tv_words _root_.Ir.doc "review.Narrow#charOps([CI)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#charRet(CI)C"

achates_tv_active_leaf "active:review.Narrow#charRet(CI)C:0" ["review.Narrow#charRet(CI)C"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#charRet(CI)C:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#charRet(CI)C:0") "review.Narrow#charRet(CI)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#charRet(CI)C") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#charRet(CI)C" (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#charRet(CI)C" (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#charRet(CI)C"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#charRet(CI)C"

achates_tv_route_record _root_.Ir.doc "review.Narrow#charRet(CI)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0") "review.Narrow#charRet(CI)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#charRet(CI)C:0") "review.Narrow#charRet(CI)C"

achates_tv_words _root_.Ir.doc "review.Narrow#charRet(CI)C"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#countTrue([Z)I"

achates_tv_active_leaf "active:review.Narrow#countTrue([Z)I:0" ["review.Narrow#countTrue([Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0") "review.Narrow#countTrue([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#countTrue([Z)I") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#countTrue([Z)I" (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#countTrue([Z)I" (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#countTrue([Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#countTrue([Z)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#countTrue([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0") "review.Narrow#countTrue([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#countTrue([Z)I:0") "review.Narrow#countTrue([Z)I"

achates_tv_words _root_.Ir.doc "review.Narrow#countTrue([Z)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#cube(III)I"

achates_tv_active_leaf "active:review.Narrow#cube(III)I:0" ["review.Narrow#cube(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#cube(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#cube(III)I:0") "review.Narrow#cube(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#cube(III)I") (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cube(III)I:0") (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#cube(III)I" (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#cube(III)I" (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#cube(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#cube(III)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#cube(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cube(III)I:0") "review.Narrow#cube(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cube(III)I:0") (achates_tv_active% "active:review.Narrow#cube(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#cube(III)I:0") "review.Narrow#cube(III)I"

achates_tv_words _root_.Ir.doc "review.Narrow#cube(III)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#longArr([JIJ)J"

achates_tv_active_leaf "active:review.Narrow#longArr([JIJ)J:0" ["review.Narrow#longArr([JIJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0") "review.Narrow#longArr([JIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#longArr([JIJ)J") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#longArr([JIJ)J" (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#longArr([JIJ)J" (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#longArr([JIJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#longArr([JIJ)J"

achates_tv_route_record _root_.Ir.doc "review.Narrow#longArr([JIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0") "review.Narrow#longArr([JIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longArr([JIJ)J:0") "review.Narrow#longArr([JIJ)J"

achates_tv_words _root_.Ir.doc "review.Narrow#longArr([JIJ)J"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#longGrid(II)[[J"

achates_tv_active_leaf "active:review.Narrow#longGrid(II)[[J:0" ["review.Narrow#longGrid(II)[[J"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0") "review.Narrow#longGrid(II)[[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#longGrid(II)[[J") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#longGrid(II)[[J" (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#longGrid(II)[[J" (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#longGrid(II)[[J"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#longGrid(II)[[J"

achates_tv_route_record _root_.Ir.doc "review.Narrow#longGrid(II)[[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0") "review.Narrow#longGrid(II)[[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#longGrid(II)[[J:0") "review.Narrow#longGrid(II)[[J"

achates_tv_words _root_.Ir.doc "review.Narrow#longGrid(II)[[J"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#mixed(SCB)S"

achates_tv_active_leaf "active:review.Narrow#mixed(SCB)S:0" ["review.Narrow#mixed(SCB)S"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0") "review.Narrow#mixed(SCB)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#mixed(SCB)S") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#mixed(SCB)S" (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#mixed(SCB)S" (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#mixed(SCB)S"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#mixed(SCB)S"

achates_tv_route_record _root_.Ir.doc "review.Narrow#mixed(SCB)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0") "review.Narrow#mixed(SCB)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#mixed(SCB)S:0") "review.Narrow#mixed(SCB)S"

achates_tv_words _root_.Ir.doc "review.Narrow#mixed(SCB)S"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#shortOps([SII)I"

achates_tv_active_leaf "active:review.Narrow#shortOps([SII)I:0" ["review.Narrow#shortOps([SII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0") "review.Narrow#shortOps([SII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#shortOps([SII)I") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#shortOps([SII)I" (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#shortOps([SII)I" (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#shortOps([SII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#shortOps([SII)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#shortOps([SII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0") "review.Narrow#shortOps([SII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortOps([SII)I:0") "review.Narrow#shortOps([SII)I"

achates_tv_words _root_.Ir.doc "review.Narrow#shortOps([SII)I"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#shortVoid([SS)V"

achates_tv_active_leaf "active:review.Narrow#shortVoid([SS)V:0" ["review.Narrow#shortVoid([SS)V"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0") "review.Narrow#shortVoid([SS)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#shortVoid([SS)V") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#shortVoid([SS)V" (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#shortVoid([SS)V" (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#shortVoid([SS)V"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#shortVoid([SS)V"

achates_tv_route_record _root_.Ir.doc "review.Narrow#shortVoid([SS)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0") "review.Narrow#shortVoid([SS)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#shortVoid([SS)V:0") "review.Narrow#shortVoid([SS)V"

achates_tv_words _root_.Ir.doc "review.Narrow#shortVoid([SS)V"

achates_tv_activation_root _root_.Ir.doc "review.Narrow#sumBytes([B)I"

achates_tv_active_leaf "active:review.Narrow#sumBytes([B)I:0" ["review.Narrow#sumBytes([B)I"]

achates_tv_order_key (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0") "review.Narrow#sumBytes([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Narrow#sumBytes([B)I") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Narrow#sumBytes([B)I" (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Narrow#sumBytes([B)I" (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_reads _root_.Ir.doc "review.Narrow#sumBytes([B)I"

achates_tv_empty_reads _root_.Ir.doc "review.Narrow#sumBytes([B)I"

achates_tv_route_record _root_.Ir.doc "review.Narrow#sumBytes([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0") "review.Narrow#sumBytes([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Narrow#sumBytes([B)I:0") "review.Narrow#sumBytes([B)I"

achates_tv_words _root_.Ir.doc "review.Narrow#sumBytes([B)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.countTrue.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.sumBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Narrow.sumBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Narrow.sumBytes.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#boolOps([ZI)Z" _root_.review.Narrow.boolOps

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#byteGrid(I)[[B" _root_.review.Narrow.byteGrid

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#byteOps([BII)I" _root_.review.Narrow.byteOps

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#byteRet(BI)B" _root_.review.Narrow.byteRet

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#charGrid([[CII)I" _root_.review.Narrow.charGrid

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#charOps([CI)I" _root_.review.Narrow.charOps

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#charRet(CI)C" _root_.review.Narrow.charRet

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#countTrue([Z)I" _root_.review.Narrow.countTrue

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#cube(III)I" _root_.review.Narrow.cube

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#longArr([JIJ)J" _root_.review.Narrow.longArr

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#longGrid(II)[[J" _root_.review.Narrow.longGrid

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#mixed(SCB)S" _root_.review.Narrow.mixed

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#shortOps([SII)I" _root_.review.Narrow.shortOps

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#shortVoid([SS)V" _root_.review.Narrow.shortVoid

achates_tv_scalar_entry _root_.Ir.doc "review.Narrow#sumBytes([B)I" _root_.review.Narrow.sumBytes

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolOps([ZI)Z" _root_.review.Narrow.boolOps _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#boolOps([ZI)Z" _root_.review.Narrow.boolOps _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#boolOps([ZI)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmple,op.icmpne,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.boolOps.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#boolOps([ZI)Z" _root_.review.Narrow.boolOps [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteGrid(I)[[B" _root_.review.Narrow.byteGrid _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteGrid(I)[[B" _root_.review.Narrow.byteGrid _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#byteGrid(I)[[B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,expr.multianewarray,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem review.Narrow.byteGrid.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#byteGrid(I)[[B" _root_.review.Narrow.byteGrid [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteOps([BII)I" _root_.review.Narrow.byteOps _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#byteOps([BII)I" _root_.review.Narrow.byteOps _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#byteOps([BII)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.byteOps.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#byteOps([BII)I" _root_.review.Narrow.byteOps [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#byteRet(BI)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.imul,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Narrow.byteRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#byteRet(BI)B" _root_.review.Narrow.byteRet [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charGrid([[CII)I" _root_.review.Narrow.charGrid _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charGrid([[CII)I" _root_.review.Narrow.charGrid _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#charGrid([[CII)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.imul,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.charGrid.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#charGrid([[CII)I" _root_.review.Narrow.charGrid [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charOps([CI)I" _root_.review.Narrow.charOps _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#charOps([CI)I" _root_.review.Narrow.charOps _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#charOps([CI)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.charOps.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#charOps([CI)I" _root_.review.Narrow.charOps [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#charRet(CI)C"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem review.Narrow.charRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#charRet(CI)C" _root_.review.Narrow.charRet [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#countTrue([Z)I" _root_.review.Narrow.countTrue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#countTrue([Z)I" _root_.review.Narrow.countTrue _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#countTrue([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Narrow.countTrue.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#countTrue([Z)I" _root_.review.Narrow.countTrue [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#cube(III)I" _root_.review.Narrow.cube _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#cube(III)I" _root_.review.Narrow.cube _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#cube(III)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.imul,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Narrow.cube.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#cube(III)I" _root_.review.Narrow.cube [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#longArr([JIJ)J" _root_.review.Narrow.longArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#longArr([JIJ)J" _root_.review.Narrow.longArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#longArr([JIJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.longArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#longArr([JIJ)J" _root_.review.Narrow.longArr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#longGrid(II)[[J" _root_.review.Narrow.longGrid _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#longGrid(II)[[J" _root_.review.Narrow.longGrid _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#longGrid(II)[[J"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.multianewarray,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.Narrow.longGrid.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#longGrid(II)[[J" _root_.review.Narrow.longGrid [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Narrow#mixed(SCB)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,op.ofByte,op.ofChar,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem review.Narrow.mixed.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#mixed(SCB)S" _root_.review.Narrow.mixed [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortOps([SII)I" _root_.review.Narrow.shortOps _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortOps([SII)I" _root_.review.Narrow.shortOps _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#shortOps([SII)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.imul,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.shortOps.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#shortOps([SII)I" _root_.review.Narrow.shortOps [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortVoid([SS)V" _root_.review.Narrow.shortVoid _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#shortVoid([SS)V" _root_.review.Narrow.shortVoid _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#shortVoid([SS)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Narrow.shortVoid.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#shortVoid([SS)V" _root_.review.Narrow.shortVoid [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#sumBytes([B)I" _root_.review.Narrow.sumBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Narrow#sumBytes([B)I" _root_.review.Narrow.sumBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Narrow#sumBytes([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem review.Narrow.sumBytes.tv : _root_.Sem.tv _root_.Ir.doc "review.Narrow#sumBytes([B)I" _root_.review.Narrow.sumBytes [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
