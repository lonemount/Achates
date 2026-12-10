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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_active_leaf "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0" ["review.JoinLen#lenOfParamInLoop([[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0") "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V" (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V" (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_route_record _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0") "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#lenOfParamInLoop([[I[II)V:0") "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_words _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_active_leaf "active:review.JoinLen#sameParam([[I[I[II)V:0" ["review.JoinLen#sameParam([[I[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0") "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V" (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V" (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_route_record _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0") "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#sameParam([[I[I[II)V:0") "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_words _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_active_leaf "active:review.JoinLen#threeWay([[I[I[II)V:0" ["review.JoinLen#threeWay([[I[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0") "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V" (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V" (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_route_record _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0") "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#threeWay([[I[I[II)V:0") "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_words _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_active_leaf "active:review.JoinLen#twoParams([[I[I[II)V:0" ["review.JoinLen#twoParams([[I[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0") "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V" (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V" (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_route_record _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0") "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JoinLen#twoParams([[I[I[II)V:0") "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_words _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.JoinLen.lenOfParamInLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.JoinLen.lenOfParamInLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.JoinLen.lenOfParamInLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V" _root_.review.JoinLen.lenOfParamInLoop

achates_tv_scalar_entry _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V" _root_.review.JoinLen.sameParam

achates_tv_scalar_entry _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V" _root_.review.JoinLen.threeWay

achates_tv_scalar_entry _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V" _root_.review.JoinLen.twoParams

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#lenOfParamInLoop([[I[II)V" _root_.review.JoinLen.lenOfParamInLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#lenOfParamInLoop([[I[II)V" _root_.review.JoinLen.lenOfParamInLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JoinLen#lenOfParamInLoop([[I[II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JoinLen.lenOfParamInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.JoinLen#lenOfParamInLoop([[I[II)V" _root_.review.JoinLen.lenOfParamInLoop [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#sameParam([[I[I[II)V" _root_.review.JoinLen.sameParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#sameParam([[I[I[II)V" _root_.review.JoinLen.sameParam _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JoinLen#sameParam([[I[I[II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iand,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JoinLen.sameParam.tv : _root_.Sem.tv _root_.Ir.doc "review.JoinLen#sameParam([[I[I[II)V" _root_.review.JoinLen.sameParam [0] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#threeWay([[I[I[II)V" _root_.review.JoinLen.threeWay _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#threeWay([[I[I[II)V" _root_.review.JoinLen.threeWay _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JoinLen#threeWay([[I[I[II)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JoinLen.threeWay.tv : _root_.Sem.tv _root_.Ir.doc "review.JoinLen#threeWay([[I[I[II)V" _root_.review.JoinLen.threeWay [0] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#twoParams([[I[I[II)V" _root_.review.JoinLen.twoParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JoinLen#twoParams([[I[I[II)V" _root_.review.JoinLen.twoParams _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JoinLen#twoParams([[I[I[II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iand,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JoinLen.twoParams.tv : _root_.Sem.tv _root_.Ir.doc "review.JoinLen#twoParams([[I[I[II)V" _root_.review.JoinLen.twoParams [0] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
