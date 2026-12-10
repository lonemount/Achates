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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0" ["pitfall.PitNullFirstLocal#eqLocal([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0") "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0") "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#eqLocal([I)I:0") "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstLocal#neLocal([I)I:0" ["pitfall.PitNullFirstLocal#neLocal([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0") "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0") "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#neLocal([I)I:0") "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_active_leaf "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0" ["pitfall.PitNullFirstLocal#rowsLocal([[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0") "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0") "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#rowsLocal([[I)I:0") "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_active_leaf "active:pitfall.PitNullFirstLocal#twoLocals()I:0" ["pitfall.PitNullFirstLocal#twoLocals()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0") "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I" (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0") "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullFirstLocal#twoLocals()I:0") "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I" _root_.pitfall.PitNullFirstLocal.eqLocal

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I" _root_.pitfall.PitNullFirstLocal.neLocal

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I" _root_.pitfall.PitNullFirstLocal.rowsLocal

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I" _root_.pitfall.PitNullFirstLocal.twoLocals

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#eqLocal([I)I" _root_.pitfall.PitNullFirstLocal.eqLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#eqLocal([I)I" _root_.pitfall.PitNullFirstLocal.eqLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstLocal#eqLocal([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullFirstLocal.eqLocal.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstLocal#eqLocal([I)I" _root_.pitfall.PitNullFirstLocal.eqLocal [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#neLocal([I)I" _root_.pitfall.PitNullFirstLocal.neLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#neLocal([I)I" _root_.pitfall.PitNullFirstLocal.neLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstLocal#neLocal([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullFirstLocal.neLocal.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstLocal#neLocal([I)I" _root_.pitfall.PitNullFirstLocal.neLocal [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#rowsLocal([[I)I" _root_.pitfall.PitNullFirstLocal.rowsLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#rowsLocal([[I)I" _root_.pitfall.PitNullFirstLocal.rowsLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstLocal#rowsLocal([[I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullFirstLocal.rowsLocal.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstLocal#rowsLocal([[I)I" _root_.pitfall.PitNullFirstLocal.rowsLocal [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#twoLocals()I" _root_.pitfall.PitNullFirstLocal.twoLocals _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullFirstLocal#twoLocals()I" _root_.pitfall.PitNullFirstLocal.twoLocals _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullFirstLocal#twoLocals()I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullFirstLocal.twoLocals.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullFirstLocal#twoLocals()I" _root_.pitfall.PitNullFirstLocal.twoLocals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
