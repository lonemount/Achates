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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 21

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 22

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 22 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#alenAssign([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#alenPop([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#boolParam([ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#boolRet(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#boolStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#byteRet(I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#byteStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#charRet(I)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#charStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#multiOne(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#multiThree(III)[[[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#narrowIinc(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#narrowIstore(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#narrowSlotReuse(BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#newPop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#readPop([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#shortRet(I)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stores#shortStore(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#alenAssign([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#alenPop([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#boolParam([ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#boolRet(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#boolStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#byteRet(I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#byteStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#charRet(I)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#charStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#multiOne(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#multiThree(III)[[[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#narrowIinc(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#narrowIstore(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#narrowSlotReuse(BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#newPop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#readPop([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#shortRet(I)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#shortStore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#alenAssign([I[I)I"

achates_tv_active_leaf "active:review.Stores#alenAssign([I[I)I:0" ["review.Stores#alenAssign([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0") "review.Stores#alenAssign([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#alenAssign([I[I)I") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#alenAssign([I[I)I" (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#alenAssign([I[I)I" (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#alenAssign([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#alenAssign([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#alenAssign([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0") "review.Stores#alenAssign([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenAssign([I[I)I:0") "review.Stores#alenAssign([I[I)I"

achates_tv_words _root_.Ir.doc "review.Stores#alenAssign([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#alenPop([I)I"

achates_tv_active_leaf "active:review.Stores#alenPop([I)I:0" ["review.Stores#alenPop([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#alenPop([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#alenPop([I)I:0") "review.Stores#alenPop([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#alenPop([I)I") (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenPop([I)I:0") (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#alenPop([I)I" (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#alenPop([I)I" (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#alenPop([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#alenPop([I)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#alenPop([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenPop([I)I:0") "review.Stores#alenPop([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenPop([I)I:0") (achates_tv_active% "active:review.Stores#alenPop([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#alenPop([I)I:0") "review.Stores#alenPop([I)I"

achates_tv_words _root_.Ir.doc "review.Stores#alenPop([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#boolParam([ZII)I"

achates_tv_active_leaf "active:review.Stores#boolParam([ZII)I:0" ["review.Stores#boolParam([ZII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0") "review.Stores#boolParam([ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#boolParam([ZII)I") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#boolParam([ZII)I" (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#boolParam([ZII)I" (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#boolParam([ZII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#boolParam([ZII)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#boolParam([ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0") "review.Stores#boolParam([ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolParam([ZII)I:0") "review.Stores#boolParam([ZII)I"

achates_tv_words _root_.Ir.doc "review.Stores#boolParam([ZII)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#boolRet(I)Z"

achates_tv_active_leaf "active:review.Stores#boolRet(I)Z:0" ["review.Stores#boolRet(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#boolRet(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#boolRet(I)Z:0") "review.Stores#boolRet(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#boolRet(I)Z") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#boolRet(I)Z" (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#boolRet(I)Z" (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.Stores#boolRet(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#boolRet(I)Z"

achates_tv_route_record _root_.Ir.doc "review.Stores#boolRet(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0") "review.Stores#boolRet(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolRet(I)Z:0") "review.Stores#boolRet(I)Z"

achates_tv_words _root_.Ir.doc "review.Stores#boolRet(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.Stores#boolStore(I)I"

achates_tv_active_leaf "active:review.Stores#boolStore(I)I:0" ["review.Stores#boolStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#boolStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#boolStore(I)I:0") "review.Stores#boolStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#boolStore(I)I") (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolStore(I)I:0") (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#boolStore(I)I" (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#boolStore(I)I" (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#boolStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#boolStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#boolStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolStore(I)I:0") "review.Stores#boolStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolStore(I)I:0") (achates_tv_active% "active:review.Stores#boolStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#boolStore(I)I:0") "review.Stores#boolStore(I)I"

achates_tv_words _root_.Ir.doc "review.Stores#boolStore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#byteRet(I)B"

achates_tv_active_leaf "active:review.Stores#byteRet(I)B:0" ["review.Stores#byteRet(I)B"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#byteRet(I)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#byteRet(I)B:0") "review.Stores#byteRet(I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#byteRet(I)B") (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteRet(I)B:0") (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#byteRet(I)B" (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#byteRet(I)B" (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_reads _root_.Ir.doc "review.Stores#byteRet(I)B"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#byteRet(I)B"

achates_tv_route_record _root_.Ir.doc "review.Stores#byteRet(I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteRet(I)B:0") "review.Stores#byteRet(I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteRet(I)B:0") (achates_tv_active% "active:review.Stores#byteRet(I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteRet(I)B:0") "review.Stores#byteRet(I)B"

achates_tv_words _root_.Ir.doc "review.Stores#byteRet(I)B"

achates_tv_activation_root _root_.Ir.doc "review.Stores#byteStore(I)I"

achates_tv_active_leaf "active:review.Stores#byteStore(I)I:0" ["review.Stores#byteStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#byteStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#byteStore(I)I:0") "review.Stores#byteStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#byteStore(I)I") (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteStore(I)I:0") (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#byteStore(I)I" (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#byteStore(I)I" (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#byteStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#byteStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#byteStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteStore(I)I:0") "review.Stores#byteStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteStore(I)I:0") (achates_tv_active% "active:review.Stores#byteStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#byteStore(I)I:0") "review.Stores#byteStore(I)I"

achates_tv_words _root_.Ir.doc "review.Stores#byteStore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#charRet(I)C"

achates_tv_active_leaf "active:review.Stores#charRet(I)C:0" ["review.Stores#charRet(I)C"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#charRet(I)C:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#charRet(I)C:0") "review.Stores#charRet(I)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#charRet(I)C") (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charRet(I)C:0") (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#charRet(I)C" (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#charRet(I)C" (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_reads _root_.Ir.doc "review.Stores#charRet(I)C"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#charRet(I)C"

achates_tv_route_record _root_.Ir.doc "review.Stores#charRet(I)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charRet(I)C:0") "review.Stores#charRet(I)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charRet(I)C:0") (achates_tv_active% "active:review.Stores#charRet(I)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charRet(I)C:0") "review.Stores#charRet(I)C"

achates_tv_words _root_.Ir.doc "review.Stores#charRet(I)C"

achates_tv_activation_root _root_.Ir.doc "review.Stores#charStore(I)I"

achates_tv_active_leaf "active:review.Stores#charStore(I)I:0" ["review.Stores#charStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#charStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#charStore(I)I:0") "review.Stores#charStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#charStore(I)I") (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charStore(I)I:0") (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#charStore(I)I" (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#charStore(I)I" (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#charStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#charStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#charStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charStore(I)I:0") "review.Stores#charStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charStore(I)I:0") (achates_tv_active% "active:review.Stores#charStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#charStore(I)I:0") "review.Stores#charStore(I)I"

achates_tv_words _root_.Ir.doc "review.Stores#charStore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#multiOne(I)[I"

achates_tv_active_leaf "active:review.Stores#multiOne(I)[I:0" ["review.Stores#multiOne(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#multiOne(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#multiOne(I)[I:0") "review.Stores#multiOne(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#multiOne(I)[I") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#multiOne(I)[I" (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#multiOne(I)[I" (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#multiOne(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#multiOne(I)[I"

achates_tv_route_record _root_.Ir.doc "review.Stores#multiOne(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0") "review.Stores#multiOne(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiOne(I)[I:0") "review.Stores#multiOne(I)[I"

achates_tv_words _root_.Ir.doc "review.Stores#multiOne(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#multiThree(III)[[[J"

achates_tv_active_leaf "active:review.Stores#multiThree(III)[[[J:0" ["review.Stores#multiThree(III)[[[J"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0") "review.Stores#multiThree(III)[[[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#multiThree(III)[[[J") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#multiThree(III)[[[J" (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#multiThree(III)[[[J" (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_reads _root_.Ir.doc "review.Stores#multiThree(III)[[[J"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#multiThree(III)[[[J"

achates_tv_route_record _root_.Ir.doc "review.Stores#multiThree(III)[[[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0") "review.Stores#multiThree(III)[[[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#multiThree(III)[[[J:0") "review.Stores#multiThree(III)[[[J"

achates_tv_words _root_.Ir.doc "review.Stores#multiThree(III)[[[J"

achates_tv_activation_root _root_.Ir.doc "review.Stores#narrowIinc(B)I"

achates_tv_active_leaf "active:review.Stores#narrowIinc(B)I:0" ["review.Stores#narrowIinc(B)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0") "review.Stores#narrowIinc(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#narrowIinc(B)I") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#narrowIinc(B)I" (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#narrowIinc(B)I" (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#narrowIinc(B)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#narrowIinc(B)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#narrowIinc(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0") "review.Stores#narrowIinc(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIinc(B)I:0") "review.Stores#narrowIinc(B)I"

achates_tv_words _root_.Ir.doc "review.Stores#narrowIinc(B)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#narrowIstore(B)I"

achates_tv_active_leaf "active:review.Stores#narrowIstore(B)I:0" ["review.Stores#narrowIstore(B)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0") "review.Stores#narrowIstore(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#narrowIstore(B)I") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#narrowIstore(B)I" (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#narrowIstore(B)I" (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#narrowIstore(B)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#narrowIstore(B)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#narrowIstore(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0") "review.Stores#narrowIstore(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowIstore(B)I:0") "review.Stores#narrowIstore(B)I"

achates_tv_words _root_.Ir.doc "review.Stores#narrowIstore(B)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I"

achates_tv_active_leaf "active:review.Stores#narrowSlotReuse(BI)I:0" ["review.Stores#narrowSlotReuse(BI)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0") "review.Stores#narrowSlotReuse(BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I" (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I" (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0") "review.Stores#narrowSlotReuse(BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#narrowSlotReuse(BI)I:0") "review.Stores#narrowSlotReuse(BI)I"

achates_tv_words _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#newPop(I)I"

achates_tv_active_leaf "active:review.Stores#newPop(I)I:0" ["review.Stores#newPop(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#newPop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#newPop(I)I:0") "review.Stores#newPop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#newPop(I)I") (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#newPop(I)I:0") (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#newPop(I)I" (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#newPop(I)I" (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#newPop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#newPop(I)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#newPop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#newPop(I)I:0") "review.Stores#newPop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#newPop(I)I:0") (achates_tv_active% "active:review.Stores#newPop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#newPop(I)I:0") "review.Stores#newPop(I)I"

achates_tv_words _root_.Ir.doc "review.Stores#newPop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#readPop([II)I"

achates_tv_active_leaf "active:review.Stores#readPop([II)I:0" ["review.Stores#readPop([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#readPop([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#readPop([II)I:0") "review.Stores#readPop([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#readPop([II)I") (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#readPop([II)I:0") (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#readPop([II)I" (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#readPop([II)I" (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#readPop([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#readPop([II)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#readPop([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#readPop([II)I:0") "review.Stores#readPop([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#readPop([II)I:0") (achates_tv_active% "active:review.Stores#readPop([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#readPop([II)I:0") "review.Stores#readPop([II)I"

achates_tv_words _root_.Ir.doc "review.Stores#readPop([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stores#shortRet(I)S"

achates_tv_active_leaf "active:review.Stores#shortRet(I)S:0" ["review.Stores#shortRet(I)S"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#shortRet(I)S:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#shortRet(I)S:0") "review.Stores#shortRet(I)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#shortRet(I)S") (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortRet(I)S:0") (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#shortRet(I)S" (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#shortRet(I)S" (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_reads _root_.Ir.doc "review.Stores#shortRet(I)S"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#shortRet(I)S"

achates_tv_route_record _root_.Ir.doc "review.Stores#shortRet(I)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortRet(I)S:0") "review.Stores#shortRet(I)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortRet(I)S:0") (achates_tv_active% "active:review.Stores#shortRet(I)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortRet(I)S:0") "review.Stores#shortRet(I)S"

achates_tv_words _root_.Ir.doc "review.Stores#shortRet(I)S"

achates_tv_activation_root _root_.Ir.doc "review.Stores#shortStore(I)I"

achates_tv_active_leaf "active:review.Stores#shortStore(I)I:0" ["review.Stores#shortStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stores#shortStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stores#shortStore(I)I:0") "review.Stores#shortStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stores#shortStore(I)I") (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortStore(I)I:0") (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stores#shortStore(I)I" (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stores#shortStore(I)I" (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stores#shortStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stores#shortStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.Stores#shortStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortStore(I)I:0") "review.Stores#shortStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortStore(I)I:0") (achates_tv_active% "active:review.Stores#shortStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stores#shortStore(I)I:0") "review.Stores#shortStore(I)I"

achates_tv_words _root_.Ir.doc "review.Stores#shortStore(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#alenAssign([I[I)I" _root_.review.Stores.alenAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#alenPop([I)I" _root_.review.Stores.alenPop

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#boolParam([ZII)I" _root_.review.Stores.boolParam

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#boolRet(I)Z" _root_.review.Stores.boolRet

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#boolStore(I)I" _root_.review.Stores.boolStore

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#byteRet(I)B" _root_.review.Stores.byteRet

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#byteStore(I)I" _root_.review.Stores.byteStore

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#charRet(I)C" _root_.review.Stores.charRet

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#charStore(I)I" _root_.review.Stores.charStore

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#multiOne(I)[I" _root_.review.Stores.multiOne

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#multiThree(III)[[[J" _root_.review.Stores.multiThree

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#narrowIinc(B)I" _root_.review.Stores.narrowIinc

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#narrowIstore(B)I" _root_.review.Stores.narrowIstore

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I" _root_.review.Stores.narrowSlotReuse

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#newPop(I)I" _root_.review.Stores.newPop

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#readPop([II)I" _root_.review.Stores.readPop

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#shortRet(I)S" _root_.review.Stores.shortRet

achates_tv_scalar_entry _root_.Ir.doc "review.Stores#shortStore(I)I" _root_.review.Stores.shortStore

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#alenAssign([I[I)I" _root_.review.Stores.alenAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#alenAssign([I[I)I" _root_.review.Stores.alenAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#alenAssign([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.alenAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#alenAssign([I[I)I" _root_.review.Stores.alenAssign [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#alenPop([I)I" _root_.review.Stores.alenPop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#alenPop([I)I" _root_.review.Stores.alenPop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#alenPop([I)I"
-- tv-kinds: expr.const,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.alenPop.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#alenPop([I)I" _root_.review.Stores.alenPop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#boolParam([ZII)I" _root_.review.Stores.boolParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#boolParam([ZII)I" _root_.review.Stores.boolParam _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#boolParam([ZII)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stores.boolParam.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#boolParam([ZII)I" _root_.review.Stores.boolParam [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Stores#boolRet(I)Z"
-- tv-kinds: expr.conv,expr.load,op.toBool,place.local,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Stores.boolRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#boolRet(I)Z" _root_.review.Stores.boolRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#boolStore(I)I" _root_.review.Stores.boolStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#boolStore(I)I" _root_.review.Stores.boolStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#boolStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Stores.boolStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#boolStore(I)I" _root_.review.Stores.boolStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Stores#byteRet(I)B"
-- tv-kinds: expr.conv,expr.load,op.toByte,place.local,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Stores.byteRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#byteRet(I)B" _root_.review.Stores.byteRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#byteStore(I)I" _root_.review.Stores.byteStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#byteStore(I)I" _root_.review.Stores.byteStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#byteStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.byteStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#byteStore(I)I" _root_.review.Stores.byteStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Stores#charRet(I)C"
-- tv-kinds: expr.conv,expr.load,op.toChar,place.local,stmt.return,type.C,type.I
-- tv-covered: yes
theorem review.Stores.charRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#charRet(I)C" _root_.review.Stores.charRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#charStore(I)I" _root_.review.Stores.charStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#charStore(I)I" _root_.review.Stores.charStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#charStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.charStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#charStore(I)I" _root_.review.Stores.charStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#multiOne(I)[I" _root_.review.Stores.multiOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#multiOne(I)[I" _root_.review.Stores.multiOne _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#multiOne(I)[I"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.multiOne.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#multiOne(I)[I" _root_.review.Stores.multiOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#multiThree(III)[[[J" _root_.review.Stores.multiThree _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#multiThree(III)[[[J" _root_.review.Stores.multiThree _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#multiThree(III)[[[J"
-- tv-kinds: expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.Stores.multiThree.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#multiThree(III)[[[J" _root_.review.Stores.multiThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Stores#narrowIinc(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Stores.narrowIinc.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#narrowIinc(B)I" _root_.review.Stores.narrowIinc [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Stores#narrowIstore(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Stores.narrowIstore.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#narrowIstore(B)I" _root_.review.Stores.narrowIstore [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#narrowSlotReuse(BI)I" _root_.review.Stores.narrowSlotReuse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#narrowSlotReuse(BI)I" _root_.review.Stores.narrowSlotReuse _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#narrowSlotReuse(BI)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.iadd,op.ofByte,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.narrowSlotReuse.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#narrowSlotReuse(BI)I" _root_.review.Stores.narrowSlotReuse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#newPop(I)I" _root_.review.Stores.newPop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#newPop(I)I" _root_.review.Stores.newPop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#newPop(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.newPop.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#newPop(I)I" _root_.review.Stores.newPop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#readPop([II)I" _root_.review.Stores.readPop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#readPop([II)I" _root_.review.Stores.readPop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#readPop([II)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stores.readPop.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#readPop([II)I" _root_.review.Stores.readPop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Stores#shortRet(I)S"
-- tv-kinds: expr.conv,expr.load,op.toShort,place.local,stmt.return,type.I,type.S
-- tv-covered: yes
theorem review.Stores.shortRet.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#shortRet(I)S" _root_.review.Stores.shortRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#shortStore(I)I" _root_.review.Stores.shortStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stores#shortStore(I)I" _root_.review.Stores.shortStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stores#shortStore(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr
-- tv-covered: yes
theorem review.Stores.shortStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Stores#shortStore(I)I" _root_.review.Stores.shortStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
