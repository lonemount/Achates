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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#make(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgsKt#useC(C)I"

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

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#make(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#<init>(BSC)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#set(BSC)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#sum()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0" ["spec.CallNarrowArgsKt#fromArray([B[S[CI)I", "spec.CallNarrowArgsKt#sumB(BB)I", "spec.CallNarrowArgsKt#sumS(SS)I", "spec.CallNarrowArgsKt#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromArray([B[S[CI)I:0") "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" "spec.CallNarrowArgsKt#fromCall(B)I" "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" "spec.CallNarrowArgsKt#fromCall(B)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromCall(B)I:0" ["spec.CallNarrowArgsKt#fromCall(B)I", "spec.CallNarrowArgsKt#inc(B)B", "spec.CallNarrowArgsKt#sumB(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromCall(B)I:0") "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#fromConst()I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromConst()I:0" ["spec.CallNarrowArgsKt#fromConst()I", "spec.CallNarrowArgsKt#sumB(BB)I", "spec.CallNarrowArgsKt#sumS(SS)I", "spec.CallNarrowArgsKt#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConst()I:0") "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#fromConv(I)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromConv(I)I:0" ["spec.CallNarrowArgsKt#fromConv(I)I", "spec.CallNarrowArgsKt#sumB(BB)I", "spec.CallNarrowArgsKt#sumS(SS)I", "spec.CallNarrowArgsKt#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromConv(I)I:0") "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0" ["spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I", "spec.CallNarrowArgsKt#sumB(BB)I", "spec.CallNarrowArgsKt#sumS(SS)I", "spec.CallNarrowArgsKt#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I:0") "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#fromLocals(I)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromLocals(I)I:0" ["spec.CallNarrowArgsKt#fromLocals(I)I", "spec.CallNarrowArgsKt#sumB(BB)I", "spec.CallNarrowArgsKt#sumS(SS)I", "spec.CallNarrowArgsKt#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromLocals(I)I:0") "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#fromParam(BBSC)I" "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0" ["spec.CallNarrowArgsKt#fromParam(BBSC)I", "spec.CallNarrowArgsKt#sumB(BB)I", "spec.CallNarrowArgsKt#sumS(SS)I", "spec.CallNarrowArgsKt#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromParam(BBSC)I:0") "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I" "spec.CallNarrowArgsKt#fromTernary(ZBB)I" "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0" ["spec.CallNarrowArgsKt#fromTernary(ZBB)I", "spec.CallNarrowArgsKt#sumB(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromTernary(ZBB)I:0") "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I" "spec.CallNarrowArgsKt#fromWiden(BB)I" "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0" ["spec.CallNarrowArgsKt#fromWiden(BB)I", "spec.CallNarrowArgsKt#sumS(SS)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#fromWiden(BB)I:0") "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#inc(B)B:0" ["spec.CallNarrowArgsKt#inc(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0") "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B" (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B" (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0") "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#inc(B)B:0") "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" "spec.Cell#<init>(BSC)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" "spec.CallNarrowArgsKt#make(I)I" "spec.Cell#<init>(BSC)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" "spec.Cell#sum()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" "spec.CallNarrowArgsKt#make(I)I" "spec.Cell#sum()I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#make(I)I:0" ["spec.CallNarrowArgsKt#make(I)I", "spec.Cell#<init>(BSC)V", "spec.Cell#sum()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") "spec.CallNarrowArgsKt#make(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") "spec.Cell#<init>(BSC)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") "spec.Cell#sum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#<init>(BSC)V") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#sum()I") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Cell#<init>(BSC)V"

achates_tv_route_record _root_.Ir.doc "spec.Cell#sum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") "spec.CallNarrowArgsKt#make(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") "spec.Cell#<init>(BSC)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") "spec.Cell#sum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#make(I)I:0") "spec.CallNarrowArgsKt#make(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" "spec.Cell#set(BSC)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" "spec.Cell#set(BSC)V"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0" ["spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V", "spec.Cell#set(BSC)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") "spec.Cell#set(BSC)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#set(BSC)V") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "spec.Cell#set(BSC)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") "spec.Cell#set(BSC)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V:0") "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#sumB(BB)I:0" ["spec.CallNarrowArgsKt#sumB(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumB(BB)I:0") "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#sumS(SS)I:0" ["spec.CallNarrowArgsKt#sumS(SS)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#sumS(SS)I:0") "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgsKt#useC(C)I:0" ["spec.CallNarrowArgsKt#useC(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I" (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgsKt#useC(C)I:0") "spec.CallNarrowArgsKt#useC(C)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I"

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

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgsKt.fromArray

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" _root_.spec.CallNarrowArgsKt.fromCall

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" _root_.spec.CallNarrowArgsKt.fromConst

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" _root_.spec.CallNarrowArgsKt.fromConv

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgsKt.fromField

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" _root_.spec.CallNarrowArgsKt.fromLocals

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" _root_.spec.CallNarrowArgsKt.fromParam

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I" _root_.spec.CallNarrowArgsKt.fromTernary

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I" _root_.spec.CallNarrowArgsKt.fromWiden

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B" _root_.spec.CallNarrowArgsKt.inc

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" _root_.spec.CallNarrowArgsKt.make

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgsKt.setAll

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I" _root_.spec.CallNarrowArgsKt.sumB

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I" _root_.spec.CallNarrowArgsKt.sumS

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I" _root_.spec.CallNarrowArgsKt.useC

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#<init>(BSC)V" _root_.spec.Cell.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#set(BSC)V" _root_.spec.Cell.set

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#sum()I" _root_.spec.Cell.sum

-- tv-method: "spec.CallNarrowArgsKt#sumB(BB)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.sumB.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#sumB(BB)I" _root_.spec.CallNarrowArgsKt.sumB [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#useC(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.useC.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#useC(C)I" _root_.spec.CallNarrowArgsKt.useC [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#sumS(SS)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.imul,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.sumS.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#sumS(SS)I" _root_.spec.CallNarrowArgsKt.sumS [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgsKt.fromArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgsKt.fromArray _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgsKt#fromArray([B[S[CI)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromArray.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromArray([B[S[CI)I" _root_.spec.CallNarrowArgsKt.fromArray [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#inc(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.inc.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#inc(B)B" _root_.spec.CallNarrowArgsKt.inc [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#fromCall(B)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromCall(B)I" _root_.spec.CallNarrowArgsKt.fromCall [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#fromConst()I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromConst()I" _root_.spec.CallNarrowArgsKt.fromConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#fromConv(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.i2s,op.iadd,op.ishr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromConv.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromConv(I)I" _root_.spec.CallNarrowArgsKt.fromConv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgsKt.fromField _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgsKt.fromField _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.i2s,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromField.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I" _root_.spec.CallNarrowArgsKt.fromField [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#fromLocals(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.i2s,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromLocals.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromLocals(I)I" _root_.spec.CallNarrowArgsKt.fromLocals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#fromParam(BBSC)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromParam(BBSC)I" _root_.spec.CallNarrowArgsKt.fromParam [] [(.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#fromTernary(ZBB)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromTernary.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromTernary(ZBB)I" _root_.spec.CallNarrowArgsKt.fromTernary [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgsKt#fromWiden(BB)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.i2s,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.fromWiden.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#fromWiden(BB)I" _root_.spec.CallNarrowArgsKt.fromWiden [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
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

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#make(I)I" _root_.spec.CallNarrowArgsKt.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#make(I)I" _root_.spec.CallNarrowArgsKt.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgsKt#make(I)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.conv,expr.load,expr.new,op.i2b,op.i2c,op.i2s,op.imul,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#make(I)I" _root_.spec.CallNarrowArgsKt.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#set(BSC)V" _root_.spec.Cell.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#set(BSC)V" _root_.spec.Cell.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Cell#set(BSC)V"
-- tv-kinds: expr.conv,expr.load,op.ofByte,op.ofChar,op.ofShort,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.C,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Cell.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.Cell#set(BSC)V" _root_.spec.Cell.set [0] [(.nonnull 0), (.unshared 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgsKt.setAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgsKt.setAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V"
-- tv-kinds: call.exact,expr.conv,expr.load,op.i2b,op.i2c,op.i2s,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallNarrowArgsKt.setAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V" _root_.spec.CallNarrowArgsKt.setAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
