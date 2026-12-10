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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_active_leaf "active:tricky.WhileTrueBreak#bitLength(I)I:0" ["tricky.WhileTrueBreak#bitLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0") "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0") "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#bitLength(I)I:0") "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_words _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_active_leaf "active:tricky.WhileTrueBreak#countDown(I)I:0" ["tricky.WhileTrueBreak#countDown(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0") "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0") "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#countDown(I)I:0") "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_words _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_active_leaf "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0" ["tricky.WhileTrueBreak#firstPow2Above(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0") "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0") "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#firstPow2Above(I)I:0") "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_words _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_active_leaf "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0" ["tricky.WhileTrueBreak#gcdBreak(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0") "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J" (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J" (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0") "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#gcdBreak(JJ)J:0") "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_active_leaf "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0" ["tricky.WhileTrueBreak#sqrtFloor(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0") "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I" (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0") "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.WhileTrueBreak#sqrtFloor(I)I:0") "tricky.WhileTrueBreak#sqrtFloor(I)I"

achates_tv_words _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.bitLength.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.WhileTrueBreak.bitLength.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.bitLength.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.countDown.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.WhileTrueBreak.countDown.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.countDown.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.firstPow2Above.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.WhileTrueBreak.firstPow2Above.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.firstPow2Above.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.gcdBreak.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.WhileTrueBreak.gcdBreak.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.gcdBreak.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.sqrtFloor.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.WhileTrueBreak.sqrtFloor.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.WhileTrueBreak.sqrtFloor.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I" _root_.tricky.WhileTrueBreak.bitLength

achates_tv_scalar_entry _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I" _root_.tricky.WhileTrueBreak.countDown

achates_tv_scalar_entry _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I" _root_.tricky.WhileTrueBreak.firstPow2Above

achates_tv_scalar_entry _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J" _root_.tricky.WhileTrueBreak.gcdBreak

achates_tv_scalar_entry _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I" _root_.tricky.WhileTrueBreak.sqrtFloor

-- tv-method: "tricky.WhileTrueBreak#bitLength(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.iushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.WhileTrueBreak.bitLength.tv : _root_.Sem.tv _root_.Ir.doc "tricky.WhileTrueBreak#bitLength(I)I" _root_.tricky.WhileTrueBreak.bitLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.WhileTrueBreak#countDown(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.WhileTrueBreak.countDown.tv : _root_.Sem.tv _root_.Ir.doc "tricky.WhileTrueBreak#countDown(I)I" _root_.tricky.WhileTrueBreak.countDown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.WhileTrueBreak#firstPow2Above(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.icmple,op.ishl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.WhileTrueBreak.firstPow2Above.tv : _root_.Sem.tv _root_.Ir.doc "tricky.WhileTrueBreak#firstPow2Above(I)I" _root_.tricky.WhileTrueBreak.firstPow2Above [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.WhileTrueBreak#gcdBreak(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.WhileTrueBreak.gcdBreak.tv : _root_.Sem.tv _root_.Ir.doc "tricky.WhileTrueBreak#gcdBreak(JJ)J" _root_.tricky.WhileTrueBreak.gcdBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.WhileTrueBreak#sqrtFloor(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.WhileTrueBreak.sqrtFloor.tv : _root_.Sem.tv _root_.Ir.doc "tricky.WhileTrueBreak#sqrtFloor(I)I" _root_.tricky.WhileTrueBreak.sqrtFloor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
