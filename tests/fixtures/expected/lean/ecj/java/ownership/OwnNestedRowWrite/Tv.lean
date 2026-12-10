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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_active_leaf "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0" ["ownership.OwnNestedRowWrite#cube([[[IIIII)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0") "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V" (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V" (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0") "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#cube([[[IIIII)V:0") "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_words _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_active_leaf "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0" ["ownership.OwnNestedRowWrite#rowAdd([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0") "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V" (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V" (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0") "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowAdd([[IIII)V:0") "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_words _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_active_leaf "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0" ["ownership.OwnNestedRowWrite#rowWrite([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0") "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V" (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V" (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0") "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNestedRowWrite#rowWrite([[IIII)V:0") "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_words _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V" _root_.ownership.OwnNestedRowWrite.cube

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowAdd

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowWrite

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#cube([[[IIIII)V" _root_.ownership.OwnNestedRowWrite.cube _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#cube([[[IIIII)V" _root_.ownership.OwnNestedRowWrite.cube _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnNestedRowWrite#cube([[[IIIII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnNestedRowWrite.cube.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnNestedRowWrite#cube([[[IIIII)V" _root_.ownership.OwnNestedRowWrite.cube [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#rowAdd([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowAdd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#rowAdd([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowAdd _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnNestedRowWrite#rowAdd([[IIII)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnNestedRowWrite.rowAdd.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnNestedRowWrite#rowAdd([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowAdd [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#rowWrite([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNestedRowWrite#rowWrite([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnNestedRowWrite#rowWrite([[IIII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnNestedRowWrite.rowWrite.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnNestedRowWrite#rowWrite([[IIII)V" _root_.ownership.OwnNestedRowWrite.rowWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
