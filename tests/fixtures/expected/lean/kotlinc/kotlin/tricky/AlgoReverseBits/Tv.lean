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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z" "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z" "tricky.AlgoReverseBitsKt#palindrome(I)Z" "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0" ["tricky.AlgoReverseBitsKt#palindrome(I)Z", "tricky.AlgoReverseBitsKt#reverseLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#palindrome(I)Z:0") "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_active_leaf "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0" ["tricky.AlgoReverseBitsKt#reverseLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0") "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0") "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLong(J)J:0") "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0" ["tricky.AlgoReverseBitsKt#reverseLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0") "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0") "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseLoop(I)I:0") "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_active_leaf "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0" ["tricky.AlgoReverseBitsKt#reverseMasks(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0") "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I" (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0") "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBitsKt#reverseMasks(I)I:0") "tricky.AlgoReverseBitsKt#reverseMasks(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBitsKt.reverseLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoReverseBitsKt.reverseLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBitsKt.reverseLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBitsKt.reverseLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoReverseBitsKt.reverseLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBitsKt.reverseLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z" _root_.tricky.AlgoReverseBitsKt.palindrome

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J" _root_.tricky.AlgoReverseBitsKt.reverseLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I" _root_.tricky.AlgoReverseBitsKt.reverseLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I" _root_.tricky.AlgoReverseBitsKt.reverseMasks

-- tv-method: "tricky.AlgoReverseBitsKt#reverseLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.ior,op.ishl,op.iushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoReverseBitsKt.reverseLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLoop(I)I" _root_.tricky.AlgoReverseBitsKt.reverseLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoReverseBitsKt#palindrome(I)Z"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.AlgoReverseBitsKt.palindrome.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBitsKt#palindrome(I)Z" _root_.tricky.AlgoReverseBitsKt.palindrome [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoReverseBitsKt#reverseLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.land,op.lor,op.lshl,op.lushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoReverseBitsKt.reverseLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseLong(J)J" _root_.tricky.AlgoReverseBitsKt.reverseLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoReverseBitsKt#reverseMasks(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ior,op.ishl,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoReverseBitsKt.reverseMasks.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBitsKt#reverseMasks(I)I" _root_.tricky.AlgoReverseBitsKt.reverseMasks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
