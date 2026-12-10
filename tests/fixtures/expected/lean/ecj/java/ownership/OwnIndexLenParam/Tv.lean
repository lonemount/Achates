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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_active_leaf "active:ownership.OwnIndexLenParam#last([[II)V:0" ["ownership.OwnIndexLenParam#last([[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0") "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V" (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V" (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0") "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#last([[II)V:0") "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_active_leaf "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0" ["ownership.OwnIndexLenParam#lenOfParam([[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0") "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V" (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V" (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0") "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#lenOfParam([[I[II)V:0") "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_active_leaf "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0" ["ownership.OwnIndexLenParam#twoParams([[I[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0") "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V" (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V" (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0") "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIndexLenParam#twoParams([[I[I[II)V:0") "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V" _root_.ownership.OwnIndexLenParam.last

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V" _root_.ownership.OwnIndexLenParam.lenOfParam

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V" _root_.ownership.OwnIndexLenParam.twoParams

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#last([[II)V" _root_.ownership.OwnIndexLenParam.last _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#last([[II)V" _root_.ownership.OwnIndexLenParam.last _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIndexLenParam#last([[II)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnIndexLenParam.last.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIndexLenParam#last([[II)V" _root_.ownership.OwnIndexLenParam.last [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#lenOfParam([[I[II)V" _root_.ownership.OwnIndexLenParam.lenOfParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#lenOfParam([[I[II)V" _root_.ownership.OwnIndexLenParam.lenOfParam _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIndexLenParam#lenOfParam([[I[II)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnIndexLenParam.lenOfParam.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIndexLenParam#lenOfParam([[I[II)V" _root_.ownership.OwnIndexLenParam.lenOfParam [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#twoParams([[I[I[II)V" _root_.ownership.OwnIndexLenParam.twoParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIndexLenParam#twoParams([[I[I[II)V" _root_.ownership.OwnIndexLenParam.twoParams _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIndexLenParam#twoParams([[I[I[II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iand,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnIndexLenParam.twoParams.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIndexLenParam#twoParams([[I[I[II)V" _root_.ownership.OwnIndexLenParam.twoParams [0] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
