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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_active_leaf "active:spec.LocalsSlotReuse#reuse(IJ)J:0" ["spec.LocalsSlotReuse#reuse(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0") "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J" (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J" (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0") "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuse(IJ)J:0") "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_words _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_active_leaf "active:spec.LocalsSlotReuse#reuseBack(JI)I:0" ["spec.LocalsSlotReuse#reuseBack(JI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0") "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I" (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I" (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0") "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseBack(JI)I:0") "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_words _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_active_leaf "active:spec.LocalsSlotReuse#reuseThree(II)J:0" ["spec.LocalsSlotReuse#reuseThree(II)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0") "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J" (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J" (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0") "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsSlotReuse#reuseThree(II)J:0") "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_words _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J" _root_.spec.LocalsSlotReuse.reuse

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I" _root_.spec.LocalsSlotReuse.reuseBack

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J" _root_.spec.LocalsSlotReuse.reuseThree

-- tv-method: "spec.LocalsSlotReuse#reuse(IJ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.ixor,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsSlotReuse.reuse.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsSlotReuse#reuse(IJ)J" _root_.spec.LocalsSlotReuse.reuse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsSlotReuse#reuseBack(JI)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.imul,op.l2i,op.lmul,op.lsub,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsSlotReuse.reuseBack.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsSlotReuse#reuseBack(JI)I" _root_.spec.LocalsSlotReuse.reuseBack [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsSlotReuse#reuseThree(II)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.isub,op.ladd,op.lmul,op.lshl,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsSlotReuse.reuseThree.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsSlotReuse#reuseThree(II)J" _root_.spec.LocalsSlotReuse.reuseThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
