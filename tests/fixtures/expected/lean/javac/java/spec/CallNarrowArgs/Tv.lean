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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#inc(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#make(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgs#useC(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Cell#<init>(BSC)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Cell#set(BSC)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Cell#sum()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Cell"

achates_tv_class_position _root_.Ir.doc "spec.Cell"

achates_tv_word_vertex _root_.Ir.doc "spec.Cell"

achates_tv_word_class_closed _root_.Ir.doc "spec.Cell"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#inc(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#make(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#useC(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#<init>(BSC)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#set(BSC)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#sum()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#fromArray([B[S[CI)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0" ["spec.CallNarrowArgs#fromArray([B[S[CI)I", "spec.CallNarrowArgs#sumB(BB)I", "spec.CallNarrowArgs#sumS(SS)I", "spec.CallNarrowArgs#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromArray([B[S[CI)I:0") "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" "spec.CallNarrowArgs#inc(B)B"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" "spec.CallNarrowArgs#fromCall(B)I" "spec.CallNarrowArgs#inc(B)B"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" "spec.CallNarrowArgs#fromCall(B)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromCall(B)I:0" ["spec.CallNarrowArgs#fromCall(B)I", "spec.CallNarrowArgs#inc(B)B", "spec.CallNarrowArgs#sumB(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") "spec.CallNarrowArgs#inc(B)B"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") "spec.CallNarrowArgs#inc(B)B"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromCall(B)I:0") "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#fromConst()I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromConst()I:0" ["spec.CallNarrowArgs#fromConst()I", "spec.CallNarrowArgs#sumB(BB)I", "spec.CallNarrowArgs#sumS(SS)I", "spec.CallNarrowArgs#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#fromConst()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#fromConst()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConst()I:0") "spec.CallNarrowArgs#fromConst()I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#fromConv(I)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromConv(I)I:0" ["spec.CallNarrowArgs#fromConv(I)I", "spec.CallNarrowArgs#sumB(BB)I", "spec.CallNarrowArgs#sumS(SS)I", "spec.CallNarrowArgs#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromConv(I)I:0") "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0" ["spec.CallNarrowArgs#fromField(Lspec/Cell;)I", "spec.CallNarrowArgs#sumB(BB)I", "spec.CallNarrowArgs#sumS(SS)I", "spec.CallNarrowArgs#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#fromLocals(I)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromLocals(I)I:0" ["spec.CallNarrowArgs#fromLocals(I)I", "spec.CallNarrowArgs#sumB(BB)I", "spec.CallNarrowArgs#sumS(SS)I", "spec.CallNarrowArgs#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromLocals(I)I:0") "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#fromParam(BBSC)I" "spec.CallNarrowArgs#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromParam(BBSC)I:0" ["spec.CallNarrowArgs#fromParam(BBSC)I", "spec.CallNarrowArgs#sumB(BB)I", "spec.CallNarrowArgs#sumS(SS)I", "spec.CallNarrowArgs#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromParam(BBSC)I:0") "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I" "spec.CallNarrowArgs#fromTernary(ZBB)I" "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0" ["spec.CallNarrowArgs#fromTernary(ZBB)I", "spec.CallNarrowArgs#sumB(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromTernary(ZBB)I:0") "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I" "spec.CallNarrowArgs#fromWiden(BB)I" "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#fromWiden(BB)I:0" ["spec.CallNarrowArgs#fromWiden(BB)I", "spec.CallNarrowArgs#sumS(SS)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I" (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#fromWiden(BB)I:0") "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B"

achates_tv_active_leaf "active:spec.CallNarrowArgs#inc(B)B:0" ["spec.CallNarrowArgs#inc(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0") "spec.CallNarrowArgs#inc(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B" (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B" (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0") "spec.CallNarrowArgs#inc(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#inc(B)B:0") "spec.CallNarrowArgs#inc(B)B"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#make(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" "spec.Cell#<init>(BSC)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" "spec.CallNarrowArgs#make(I)I" "spec.Cell#<init>(BSC)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" "spec.Cell#sum()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" "spec.CallNarrowArgs#make(I)I" "spec.Cell#sum()I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#make(I)I:0" ["spec.CallNarrowArgs#make(I)I", "spec.Cell#<init>(BSC)V", "spec.Cell#sum()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") "spec.CallNarrowArgs#make(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") "spec.Cell#<init>(BSC)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") "spec.Cell#sum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#make(I)I") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#<init>(BSC)V") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#sum()I") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#make(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#make(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#make(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Cell#<init>(BSC)V"

achates_tv_route_record _root_.Ir.doc "spec.Cell#sum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") "spec.CallNarrowArgs#make(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") "spec.Cell#<init>(BSC)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") "spec.Cell#sum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#make(I)I:0") "spec.CallNarrowArgs#make(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#make(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" "spec.Cell#set(BSC)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" "spec.Cell#set(BSC)V"

achates_tv_active_leaf "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0" ["spec.CallNarrowArgs#setAll(Lspec/Cell;I)V", "spec.Cell#set(BSC)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") "spec.Cell#set(BSC)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#set(BSC)V") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "spec.Cell#set(BSC)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") "spec.Cell#set(BSC)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#setAll(Lspec/Cell;I)V:0") "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#sumB(BB)I:0" ["spec.CallNarrowArgs#sumB(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I" (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I" (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumB(BB)I:0") "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#sumS(SS)I:0" ["spec.CallNarrowArgs#sumS(SS)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I" (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I" (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#sumS(SS)I:0") "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgs#useC(C)I:0" ["spec.CallNarrowArgs#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I" (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I" (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgs#useC(C)I:0") "spec.CallNarrowArgs#useC(C)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.Cell#<init>(BSC)V"

achates_tv_active_leaf "active:spec.Cell#<init>(BSC)V:0" ["spec.Cell#<init>(BSC)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0") "spec.Cell#<init>(BSC)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#<init>(BSC)V") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Cell#<init>(BSC)V" (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Cell#<init>(BSC)V" (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_reads _root_.Ir.doc "spec.Cell#<init>(BSC)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Cell#<init>(BSC)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0") "spec.Cell#<init>(BSC)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(BSC)V:0") "spec.Cell#<init>(BSC)V"

achates_tv_words _root_.Ir.doc "spec.Cell#<init>(BSC)V"

achates_tv_activation_root _root_.Ir.doc "spec.Cell#set(BSC)V"

achates_tv_active_leaf "active:spec.Cell#set(BSC)V:0" ["spec.Cell#set(BSC)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Cell#set(BSC)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Cell#set(BSC)V:0") "spec.Cell#set(BSC)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#set(BSC)V") (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#set(BSC)V:0") (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Cell#set(BSC)V" (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Cell#set(BSC)V" (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_reads _root_.Ir.doc "spec.Cell#set(BSC)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Cell#set(BSC)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#set(BSC)V:0") "spec.Cell#set(BSC)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#set(BSC)V:0") (achates_tv_active% "active:spec.Cell#set(BSC)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#set(BSC)V:0") "spec.Cell#set(BSC)V"

achates_tv_words _root_.Ir.doc "spec.Cell#set(BSC)V"

achates_tv_activation_root _root_.Ir.doc "spec.Cell#sum()I"

achates_tv_active_leaf "active:spec.Cell#sum()I:0" ["spec.Cell#sum()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Cell#sum()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Cell#sum()I:0") "spec.Cell#sum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#sum()I") (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#sum()I:0") (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Cell#sum()I" (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Cell#sum()I" (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_reads _root_.Ir.doc "spec.Cell#sum()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Cell#sum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#sum()I:0") "spec.Cell#sum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#sum()I:0") (achates_tv_active% "active:spec.Cell#sum()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#sum()I:0") "spec.Cell#sum()I"

achates_tv_words _root_.Ir.doc "spec.Cell#sum()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Cell"

achates_tv_subclass_index _root_.Ir.doc "spec.Cell"

achates_tv_class_node_index _root_.Ir.doc "spec.Cell"

achates_tv_class_last _root_.Ir.doc "spec.Cell"

achates_tv_tree_root _root_.Ir.doc "spec.Cell"

achates_tv_class_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_names _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Cell"

achates_tv_variant_selected _root_.Ir.doc "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Cell"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgs.fromArray

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" _root_.spec.CallNarrowArgs.fromCall

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" _root_.spec.CallNarrowArgs.fromConst

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" _root_.spec.CallNarrowArgs.fromConv

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgs.fromField

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" _root_.spec.CallNarrowArgs.fromLocals

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" _root_.spec.CallNarrowArgs.fromParam

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I" _root_.spec.CallNarrowArgs.fromTernary

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I" _root_.spec.CallNarrowArgs.fromWiden

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B" _root_.spec.CallNarrowArgs.inc

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" _root_.spec.CallNarrowArgs.make

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgs.setAll

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I" _root_.spec.CallNarrowArgs.sumB

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I" _root_.spec.CallNarrowArgs.sumS

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I" _root_.spec.CallNarrowArgs.useC

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#<init>(BSC)V" _root_.spec.Cell.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#set(BSC)V" _root_.spec.Cell.set

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#sum()I" _root_.spec.Cell.sum

-- tv-method: "spec.CallNarrowArgs#sumB(BB)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.sumB.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#sumB(BB)I" _root_.spec.CallNarrowArgs.sumB [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#useC(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.useC.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#useC(C)I" _root_.spec.CallNarrowArgs.useC [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#sumS(SS)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.imul,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.CallNarrowArgs.sumS.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#sumS(SS)I" _root_.spec.CallNarrowArgs.sumS [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgs.fromArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgs.fromArray _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgs#fromArray([B[S[CI)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromArray.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgs.fromArray [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#inc(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.inc.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#inc(B)B" _root_.spec.CallNarrowArgs.inc [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#fromCall(B)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromCall(B)I" _root_.spec.CallNarrowArgs.fromCall [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#fromConst()I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromConst()I" _root_.spec.CallNarrowArgs.fromConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#fromConv(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.i2s,op.iadd,op.ishr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromConv.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromConv(I)I" _root_.spec.CallNarrowArgs.fromConv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgs.fromField _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgs.fromField _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgs#fromField(Lspec/Cell;)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.i2s,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromField.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgs.fromField [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#fromLocals(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.i2s,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromLocals.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromLocals(I)I" _root_.spec.CallNarrowArgs.fromLocals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#fromParam(BBSC)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromParam(BBSC)I" _root_.spec.CallNarrowArgs.fromParam [] [(.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#fromTernary(ZBB)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromTernary.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromTernary(ZBB)I" _root_.spec.CallNarrowArgs.fromTernary [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgs#fromWiden(BB)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.i2s,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgs.fromWiden.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#fromWiden(BB)I" _root_.spec.CallNarrowArgs.fromWiden [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#<init>(BSC)V" _root_.spec.Cell.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#<init>(BSC)V" _root_.spec.Cell.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Cell#<init>(BSC)V"
-- tv-kinds: constructor,expr.conv,expr.load,op.ofByte,op.ofChar,op.ofShort,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.C,type.I,type.S,type.V,type.cls
-- tv-covered: yes
theorem spec.Cell.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Cell#<init>(BSC)V" _root_.spec.Cell.new [] [(.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#sum()I" _root_.spec.Cell.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#sum()I" _root_.spec.Cell.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Cell#sum()I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.Cell.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.Cell#sum()I" _root_.spec.Cell.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#make(I)I" _root_.spec.CallNarrowArgs.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#make(I)I" _root_.spec.CallNarrowArgs.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgs#make(I)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.conv,expr.load,expr.new,op.i2b,op.i2c,op.i2s,op.imul,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.CallNarrowArgs.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#make(I)I" _root_.spec.CallNarrowArgs.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#set(BSC)V" _root_.spec.Cell.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#set(BSC)V" _root_.spec.Cell.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Cell#set(BSC)V"
-- tv-kinds: expr.conv,expr.load,op.ofByte,op.ofChar,op.ofShort,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.C,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Cell.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.Cell#set(BSC)V" _root_.spec.Cell.set [0] [(.nonnull 0), (.unshared 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgs.setAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgs.setAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V"
-- tv-kinds: call.exact,expr.conv,expr.load,op.i2b,op.i2c,op.i2s,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallNarrowArgs.setAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgs#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgs.setAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
