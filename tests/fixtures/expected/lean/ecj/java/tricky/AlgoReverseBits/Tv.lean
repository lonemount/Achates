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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z" "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z" "tricky.AlgoReverseBits#palindrome(I)Z" "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoReverseBits#palindrome(I)Z:0" ["tricky.AlgoReverseBits#palindrome(I)Z", "tricky.AlgoReverseBits#reverseLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z" (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z" (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#palindrome(I)Z:0") "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_active_leaf "active:tricky.AlgoReverseBits#reverseLong(J)J:0" ["tricky.AlgoReverseBits#reverseLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0") "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J" (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J" (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0") "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLong(J)J:0") "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoReverseBits#reverseLoop(I)I:0" ["tricky.AlgoReverseBits#reverseLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0") "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I" (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I" (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0") "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseLoop(I)I:0") "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_active_leaf "active:tricky.AlgoReverseBits#reverseMasks(I)I:0" ["tricky.AlgoReverseBits#reverseMasks(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0") "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I" (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I" (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0") "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoReverseBits#reverseMasks(I)I:0") "tricky.AlgoReverseBits#reverseMasks(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBits.reverseLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoReverseBits.reverseLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBits.reverseLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBits.reverseLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoReverseBits.reverseLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoReverseBits.reverseLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z" _root_.tricky.AlgoReverseBits.palindrome

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J" _root_.tricky.AlgoReverseBits.reverseLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I" _root_.tricky.AlgoReverseBits.reverseLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I" _root_.tricky.AlgoReverseBits.reverseMasks

-- tv-method: "tricky.AlgoReverseBits#reverseLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.ior,op.ishl,op.iushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoReverseBits.reverseLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBits#reverseLoop(I)I" _root_.tricky.AlgoReverseBits.reverseLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoReverseBits#palindrome(I)Z"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.AlgoReverseBits.palindrome.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBits#palindrome(I)Z" _root_.tricky.AlgoReverseBits.palindrome [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoReverseBits#reverseLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.land,op.lor,op.lshl,op.lushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoReverseBits.reverseLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBits#reverseLong(J)J" _root_.tricky.AlgoReverseBits.reverseLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoReverseBits#reverseMasks(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ior,op.ishl,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoReverseBits.reverseMasks.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoReverseBits#reverseMasks(I)I" _root_.tricky.AlgoReverseBits.reverseMasks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
