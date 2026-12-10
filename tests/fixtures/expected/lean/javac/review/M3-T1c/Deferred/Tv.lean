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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#arr(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#boolOk(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsArr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsBoolOk(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsCaller(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsI2b(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsLenOfNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsNullLocal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsPlain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsRetShort(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsV(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#callsViaTwo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#i2bBody(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#lenOfNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#longOnly(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#nullLocal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#ofChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#plain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#retBool(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#retShort(I)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#v()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Deferred#viaTwo(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#arr(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#boolOk(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsArr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsBoolOk(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsCaller(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsI2b(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsLenOfNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsNullLocal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsPlain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsRetShort(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsV(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsViaTwo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#i2bBody(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#lenOfNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#longOnly(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#nullLocal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#ofChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#plain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#retBool(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#retShort(I)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#v()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#viaTwo(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#arr(I)[I"

achates_tv_active_leaf "active:review.Deferred#arr(I)[I:0" ["review.Deferred#arr(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#arr(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#arr(I)[I:0") "review.Deferred#arr(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#arr(I)[I") (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#arr(I)[I:0") (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#arr(I)[I" (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#arr(I)[I" (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#arr(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#arr(I)[I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#arr(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#arr(I)[I:0") "review.Deferred#arr(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#arr(I)[I:0") (achates_tv_active% "active:review.Deferred#arr(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#arr(I)[I:0") "review.Deferred#arr(I)[I"

achates_tv_words _root_.Ir.doc "review.Deferred#arr(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#boolOk(Z)I"

achates_tv_active_leaf "active:review.Deferred#boolOk(Z)I:0" ["review.Deferred#boolOk(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0") "review.Deferred#boolOk(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#boolOk(Z)I") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#boolOk(Z)I" (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#boolOk(Z)I" (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#boolOk(Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#boolOk(Z)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#boolOk(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0") "review.Deferred#boolOk(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#boolOk(Z)I:0") "review.Deferred#boolOk(Z)I"

achates_tv_words _root_.Ir.doc "review.Deferred#boolOk(Z)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsArr(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsArr(I)I" "review.Deferred#arr(I)[I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsArr(I)I" "review.Deferred#callsArr(I)I" "review.Deferred#arr(I)[I"

achates_tv_active_leaf "active:review.Deferred#callsArr(I)I:0" ["review.Deferred#arr(I)[I", "review.Deferred#callsArr(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") "review.Deferred#arr(I)[I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") "review.Deferred#callsArr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#arr(I)[I") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsArr(I)I") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsArr(I)I" (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsArr(I)I" (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsArr(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsArr(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsArr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") "review.Deferred#arr(I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") "review.Deferred#callsArr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsArr(I)I:0") "review.Deferred#callsArr(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsArr(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsBoolOk(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsBoolOk(I)I" "review.Deferred#boolOk(Z)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsBoolOk(I)I" "review.Deferred#callsBoolOk(I)I" "review.Deferred#boolOk(Z)I"

achates_tv_active_leaf "active:review.Deferred#callsBoolOk(I)I:0" ["review.Deferred#boolOk(Z)I", "review.Deferred#callsBoolOk(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") "review.Deferred#boolOk(Z)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") "review.Deferred#callsBoolOk(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#boolOk(Z)I") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsBoolOk(I)I") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsBoolOk(I)I" (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsBoolOk(I)I" (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsBoolOk(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsBoolOk(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsBoolOk(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") "review.Deferred#boolOk(Z)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") "review.Deferred#callsBoolOk(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsBoolOk(I)I:0") "review.Deferred#callsBoolOk(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsBoolOk(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsCaller(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsCaller(I)I" "review.Deferred#callsLenOfNew(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsCaller(I)I" "review.Deferred#callsCaller(I)I" "review.Deferred#callsLenOfNew(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I" "review.Deferred#lenOfNew(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsCaller(I)I" "review.Deferred#callsLenOfNew(I)I" "review.Deferred#lenOfNew(I)I"

achates_tv_active_leaf "active:review.Deferred#callsCaller(I)I:0" ["review.Deferred#callsCaller(I)I", "review.Deferred#callsLenOfNew(I)I", "review.Deferred#lenOfNew(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") "review.Deferred#callsCaller(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") "review.Deferred#callsLenOfNew(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") "review.Deferred#lenOfNew(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsCaller(I)I") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#lenOfNew(I)I") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsCaller(I)I" (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsCaller(I)I" (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsCaller(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsCaller(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsCaller(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#lenOfNew(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") "review.Deferred#callsCaller(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") "review.Deferred#callsLenOfNew(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") "review.Deferred#lenOfNew(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsCaller(I)I:0") "review.Deferred#callsCaller(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsCaller(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsI2b(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsI2b(I)I" "review.Deferred#i2bBody(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsI2b(I)I" "review.Deferred#callsI2b(I)I" "review.Deferred#i2bBody(I)I"

achates_tv_active_leaf "active:review.Deferred#callsI2b(I)I:0" ["review.Deferred#callsI2b(I)I", "review.Deferred#i2bBody(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") "review.Deferred#callsI2b(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") "review.Deferred#i2bBody(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsI2b(I)I") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#i2bBody(I)I") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsI2b(I)I" (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsI2b(I)I" (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsI2b(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsI2b(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsI2b(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#i2bBody(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") "review.Deferred#callsI2b(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") "review.Deferred#i2bBody(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsI2b(I)I:0") "review.Deferred#callsI2b(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsI2b(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I" "review.Deferred#callsLenOfNew(I)I" "review.Deferred#lenOfNew(I)I"

achates_tv_active_leaf "active:review.Deferred#callsLenOfNew(I)I:0" ["review.Deferred#callsLenOfNew(I)I", "review.Deferred#lenOfNew(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") "review.Deferred#callsLenOfNew(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") "review.Deferred#lenOfNew(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#lenOfNew(I)I") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I" (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I" (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") "review.Deferred#callsLenOfNew(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") "review.Deferred#lenOfNew(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsLenOfNew(I)I:0") "review.Deferred#callsLenOfNew(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsNullLocal(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsNullLocal(I)I" "review.Deferred#nullLocal(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsNullLocal(I)I" "review.Deferred#callsNullLocal(I)I" "review.Deferred#nullLocal(I)I"

achates_tv_active_leaf "active:review.Deferred#callsNullLocal(I)I:0" ["review.Deferred#callsNullLocal(I)I", "review.Deferred#nullLocal(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") "review.Deferred#callsNullLocal(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsNullLocal(I)I") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#nullLocal(I)I") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsNullLocal(I)I" (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsNullLocal(I)I" (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsNullLocal(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsNullLocal(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsNullLocal(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#nullLocal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") "review.Deferred#callsNullLocal(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsNullLocal(I)I:0") "review.Deferred#callsNullLocal(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsNullLocal(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsPlain(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsPlain(I)I" "review.Deferred#plain(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsPlain(I)I" "review.Deferred#callsPlain(I)I" "review.Deferred#plain(I)I"

achates_tv_active_leaf "active:review.Deferred#callsPlain(I)I:0" ["review.Deferred#callsPlain(I)I", "review.Deferred#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") "review.Deferred#callsPlain(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") "review.Deferred#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsPlain(I)I") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#plain(I)I") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsPlain(I)I" (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsPlain(I)I" (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsPlain(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsPlain(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsPlain(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") "review.Deferred#callsPlain(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") "review.Deferred#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsPlain(I)I:0") "review.Deferred#callsPlain(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsPlain(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsRetShort(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsRetShort(I)I" "review.Deferred#retShort(I)S"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsRetShort(I)I" "review.Deferred#callsRetShort(I)I" "review.Deferred#retShort(I)S"

achates_tv_active_leaf "active:review.Deferred#callsRetShort(I)I:0" ["review.Deferred#callsRetShort(I)I", "review.Deferred#retShort(I)S"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") "review.Deferred#callsRetShort(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") "review.Deferred#retShort(I)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsRetShort(I)I") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#retShort(I)S") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsRetShort(I)I" (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsRetShort(I)I" (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsRetShort(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsRetShort(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsRetShort(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#retShort(I)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") "review.Deferred#callsRetShort(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") "review.Deferred#retShort(I)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsRetShort(I)I:0") "review.Deferred#callsRetShort(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsRetShort(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsV(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsV(I)I" "review.Deferred#v()V"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsV(I)I" "review.Deferred#callsV(I)I" "review.Deferred#v()V"

achates_tv_active_leaf "active:review.Deferred#callsV(I)I:0" ["review.Deferred#callsV(I)I", "review.Deferred#v()V"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsV(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsV(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsV(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsV(I)I:0") "review.Deferred#callsV(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsV(I)I:0") "review.Deferred#v()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsV(I)I") (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#v()V") (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsV(I)I:0") (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsV(I)I" (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsV(I)I" (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsV(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsV(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsV(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#v()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsV(I)I:0") "review.Deferred#callsV(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsV(I)I:0") "review.Deferred#v()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsV(I)I:0") (achates_tv_active% "active:review.Deferred#callsV(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsV(I)I:0") "review.Deferred#callsV(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsV(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#callsViaTwo(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" "review.Deferred#viaTwo(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" "review.Deferred#callsViaTwo(I)I" "review.Deferred#viaTwo(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Deferred#viaTwo(I)I" "review.Deferred#callsNullLocal(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" "review.Deferred#viaTwo(I)I" "review.Deferred#callsNullLocal(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" "review.Deferred#callsNullLocal(I)I" "review.Deferred#nullLocal(I)I"

achates_tv_active_leaf "active:review.Deferred#callsViaTwo(I)I:0" ["review.Deferred#callsNullLocal(I)I", "review.Deferred#callsViaTwo(I)I", "review.Deferred#nullLocal(I)I", "review.Deferred#viaTwo(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#callsNullLocal(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#callsViaTwo(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#viaTwo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsNullLocal(I)I") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsViaTwo(I)I") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#nullLocal(I)I") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#viaTwo(I)I") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#callsViaTwo(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#callsViaTwo(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#callsViaTwo(I)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#viaTwo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#callsNullLocal(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#callsViaTwo(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#viaTwo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#callsViaTwo(I)I:0") "review.Deferred#callsViaTwo(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#callsViaTwo(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#i2bBody(I)I"

achates_tv_active_leaf "active:review.Deferred#i2bBody(I)I:0" ["review.Deferred#i2bBody(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0") "review.Deferred#i2bBody(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#i2bBody(I)I") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#i2bBody(I)I" (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#i2bBody(I)I" (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#i2bBody(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#i2bBody(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0") "review.Deferred#i2bBody(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#i2bBody(I)I:0") "review.Deferred#i2bBody(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#i2bBody(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#lenOfNew(I)I"

achates_tv_active_leaf "active:review.Deferred#lenOfNew(I)I:0" ["review.Deferred#lenOfNew(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0") "review.Deferred#lenOfNew(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#lenOfNew(I)I") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#lenOfNew(I)I" (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#lenOfNew(I)I" (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#lenOfNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#lenOfNew(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0") "review.Deferred#lenOfNew(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#lenOfNew(I)I:0") "review.Deferred#lenOfNew(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#lenOfNew(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#longOnly(J)J"

achates_tv_active_leaf "active:review.Deferred#longOnly(J)J:0" ["review.Deferred#longOnly(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#longOnly(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#longOnly(J)J:0") "review.Deferred#longOnly(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#longOnly(J)J") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#longOnly(J)J" (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#longOnly(J)J" (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#longOnly(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#longOnly(J)J"

achates_tv_route_record _root_.Ir.doc "review.Deferred#longOnly(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0") "review.Deferred#longOnly(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#longOnly(J)J:0") "review.Deferred#longOnly(J)J"

achates_tv_words _root_.Ir.doc "review.Deferred#longOnly(J)J"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#nullLocal(I)I"

achates_tv_active_leaf "active:review.Deferred#nullLocal(I)I:0" ["review.Deferred#nullLocal(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#nullLocal(I)I") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#nullLocal(I)I" (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#nullLocal(I)I" (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#nullLocal(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#nullLocal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#nullLocal(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#nullLocal(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#ofChar(C)I"

achates_tv_active_leaf "active:review.Deferred#ofChar(C)I:0" ["review.Deferred#ofChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#ofChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#ofChar(C)I:0") "review.Deferred#ofChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#ofChar(C)I") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#ofChar(C)I" (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#ofChar(C)I" (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#ofChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#ofChar(C)I"

achates_tv_route_record _root_.Ir.doc "review.Deferred#ofChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0") "review.Deferred#ofChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#ofChar(C)I:0") "review.Deferred#ofChar(C)I"

achates_tv_words _root_.Ir.doc "review.Deferred#ofChar(C)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#plain(I)I"

achates_tv_active_leaf "active:review.Deferred#plain(I)I:0" ["review.Deferred#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#plain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#plain(I)I:0") "review.Deferred#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#plain(I)I") (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#plain(I)I:0") (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#plain(I)I" (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#plain(I)I" (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#plain(I)I:0") "review.Deferred#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#plain(I)I:0") (achates_tv_active% "active:review.Deferred#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#plain(I)I:0") "review.Deferred#plain(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#retBool(I)Z"

achates_tv_active_leaf "active:review.Deferred#retBool(I)Z:0" ["review.Deferred#retBool(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#retBool(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#retBool(I)Z:0") "review.Deferred#retBool(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#retBool(I)Z") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#retBool(I)Z" (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#retBool(I)Z" (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#retBool(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#retBool(I)Z"

achates_tv_route_record _root_.Ir.doc "review.Deferred#retBool(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0") "review.Deferred#retBool(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retBool(I)Z:0") "review.Deferred#retBool(I)Z"

achates_tv_words _root_.Ir.doc "review.Deferred#retBool(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#retShort(I)S"

achates_tv_active_leaf "active:review.Deferred#retShort(I)S:0" ["review.Deferred#retShort(I)S"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#retShort(I)S:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#retShort(I)S:0") "review.Deferred#retShort(I)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#retShort(I)S") (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retShort(I)S:0") (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#retShort(I)S" (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#retShort(I)S" (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#retShort(I)S"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#retShort(I)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retShort(I)S:0") "review.Deferred#retShort(I)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retShort(I)S:0") (achates_tv_active% "active:review.Deferred#retShort(I)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#retShort(I)S:0") "review.Deferred#retShort(I)S"

achates_tv_words _root_.Ir.doc "review.Deferred#retShort(I)S"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#v()V"

achates_tv_active_leaf "active:review.Deferred#v()V:0" ["review.Deferred#v()V"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#v()V:0") 0

achates_tv_order (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#v()V:0") "review.Deferred#v()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#v()V") (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#v()V:0") (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#v()V" (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#v()V" (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#v()V"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#v()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#v()V:0") "review.Deferred#v()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#v()V:0") (achates_tv_active% "active:review.Deferred#v()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#v()V:0") "review.Deferred#v()V"

achates_tv_words _root_.Ir.doc "review.Deferred#v()V"

achates_tv_activation_root _root_.Ir.doc "review.Deferred#viaTwo(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#viaTwo(I)I" "review.Deferred#viaTwo(I)I" "review.Deferred#callsNullLocal(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Deferred#viaTwo(I)I" "review.Deferred#callsNullLocal(I)I" "review.Deferred#nullLocal(I)I"

achates_tv_active_leaf "active:review.Deferred#viaTwo(I)I:0" ["review.Deferred#callsNullLocal(I)I", "review.Deferred#nullLocal(I)I", "review.Deferred#viaTwo(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") "review.Deferred#callsNullLocal(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") "review.Deferred#viaTwo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#callsNullLocal(I)I") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#nullLocal(I)I") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Deferred#viaTwo(I)I") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Deferred#viaTwo(I)I" (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Deferred#viaTwo(I)I" (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Deferred#viaTwo(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Deferred#viaTwo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") "review.Deferred#callsNullLocal(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") "review.Deferred#nullLocal(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") "review.Deferred#viaTwo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Deferred#viaTwo(I)I:0") "review.Deferred#viaTwo(I)I"

achates_tv_words _root_.Ir.doc "review.Deferred#viaTwo(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#arr(I)[I" _root_.review.Deferred.arr

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#boolOk(Z)I" _root_.review.Deferred.boolOk

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsArr(I)I" _root_.review.Deferred.callsArr

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsBoolOk(I)I" _root_.review.Deferred.callsBoolOk

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsCaller(I)I" _root_.review.Deferred.callsCaller

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsI2b(I)I" _root_.review.Deferred.callsI2b

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I" _root_.review.Deferred.callsLenOfNew

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsNullLocal(I)I" _root_.review.Deferred.callsNullLocal

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsPlain(I)I" _root_.review.Deferred.callsPlain

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsRetShort(I)I" _root_.review.Deferred.callsRetShort

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsV(I)I" _root_.review.Deferred.callsV

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" _root_.review.Deferred.callsViaTwo

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#i2bBody(I)I" _root_.review.Deferred.i2bBody

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#lenOfNew(I)I" _root_.review.Deferred.lenOfNew

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#longOnly(J)J" _root_.review.Deferred.longOnly

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#nullLocal(I)I" _root_.review.Deferred.nullLocal

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#ofChar(C)I" _root_.review.Deferred.ofChar

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#plain(I)I" _root_.review.Deferred.plain

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#retBool(I)Z" _root_.review.Deferred.retBool

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#retShort(I)S" _root_.review.Deferred.retShort

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#v()V" _root_.review.Deferred.v

achates_tv_scalar_entry _root_.Ir.doc "review.Deferred#viaTwo(I)I" _root_.review.Deferred.viaTwo

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#arr(I)[I" _root_.review.Deferred.arr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#arr(I)[I" _root_.review.Deferred.arr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#arr(I)[I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.newarray,op.icmpge,place.local,stmt.assign,stmt.check.newsize,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Deferred.arr.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#arr(I)[I" _root_.review.Deferred.arr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#boolOk(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Deferred.boolOk.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#boolOk(Z)I" _root_.review.Deferred.boolOk [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsArr(I)I" _root_.review.Deferred.callsArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsArr(I)I" _root_.review.Deferred.callsArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#callsArr(I)I"
-- tv-kinds: call.static,expr.alen,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Deferred.callsArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsArr(I)I" _root_.review.Deferred.callsArr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#callsBoolOk(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsBoolOk.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsBoolOk(I)I" _root_.review.Deferred.callsBoolOk [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#lenOfNew(I)I" _root_.review.Deferred.lenOfNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#lenOfNew(I)I" _root_.review.Deferred.lenOfNew _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#lenOfNew(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,expr.newarray,op.icmpge,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Deferred.lenOfNew.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#lenOfNew(I)I" _root_.review.Deferred.lenOfNew [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsLenOfNew(I)I" _root_.review.Deferred.callsLenOfNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsLenOfNew(I)I" _root_.review.Deferred.callsLenOfNew _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#callsLenOfNew(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsLenOfNew.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsLenOfNew(I)I" _root_.review.Deferred.callsLenOfNew [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsCaller(I)I" _root_.review.Deferred.callsCaller _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsCaller(I)I" _root_.review.Deferred.callsCaller _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#callsCaller(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsCaller.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsCaller(I)I" _root_.review.Deferred.callsCaller [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#i2bBody(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.i2bBody.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#i2bBody(I)I" _root_.review.Deferred.i2bBody [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#callsI2b(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsI2b.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsI2b(I)I" _root_.review.Deferred.callsI2b [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#nullLocal(I)I" _root_.review.Deferred.nullLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#nullLocal(I)I" _root_.review.Deferred.nullLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#nullLocal(I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Deferred.nullLocal.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#nullLocal(I)I" _root_.review.Deferred.nullLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsNullLocal(I)I" _root_.review.Deferred.callsNullLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsNullLocal(I)I" _root_.review.Deferred.callsNullLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#callsNullLocal(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsNullLocal.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsNullLocal(I)I" _root_.review.Deferred.callsNullLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#plain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.plain.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#plain(I)I" _root_.review.Deferred.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#callsPlain(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsPlain.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsPlain(I)I" _root_.review.Deferred.callsPlain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#retShort(I)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.imul,op.toShort,place.local,stmt.return,type.I,type.S
-- tv-covered: yes
theorem review.Deferred.retShort.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#retShort(I)S" _root_.review.Deferred.retShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#callsRetShort(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsRetShort.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsRetShort(I)I" _root_.review.Deferred.callsRetShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#v()V"
-- tv-kinds: stmt.return,type.V
-- tv-covered: yes
theorem review.Deferred.v.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#v()V" _root_.review.Deferred.v [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#callsV(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsV.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsV(I)I" _root_.review.Deferred.callsV [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#viaTwo(I)I" _root_.review.Deferred.viaTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#viaTwo(I)I" _root_.review.Deferred.viaTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#viaTwo(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.viaTwo.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#viaTwo(I)I" _root_.review.Deferred.viaTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsViaTwo(I)I" _root_.review.Deferred.callsViaTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Deferred#callsViaTwo(I)I" _root_.review.Deferred.callsViaTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Deferred#callsViaTwo(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Deferred.callsViaTwo.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#callsViaTwo(I)I" _root_.review.Deferred.callsViaTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#longOnly(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem review.Deferred.longOnly.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#longOnly(J)J" _root_.review.Deferred.longOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#ofChar(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem review.Deferred.ofChar.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#ofChar(C)I" _root_.review.Deferred.ofChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Deferred#retBool(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Deferred.retBool.tv : _root_.Sem.tv _root_.Ir.doc "review.Deferred#retBool(I)Z" _root_.review.Deferred.retBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
