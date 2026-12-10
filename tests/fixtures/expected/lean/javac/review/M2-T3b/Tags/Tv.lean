import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Tags#exits(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Tags#exits(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Tags#exits(II)I"

achates_tv_active_leaf "active:rv.Tags#exits(II)I:0" ["rv.Tags#exits(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Tags#exits(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Tags#exits(II)I:0") "rv.Tags#exits(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Tags#exits(II)I") (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Tags#exits(II)I:0") (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Tags#exits(II)I" (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Tags#exits(II)I" (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Tags#exits(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Tags#exits(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Tags#exits(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Tags#exits(II)I:0") "rv.Tags#exits(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Tags#exits(II)I:0") (achates_tv_active% "active:rv.Tags#exits(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Tags#exits(II)I:0") "rv.Tags#exits(II)I"

achates_tv_words _root_.Ir.doc "rv.Tags#exits(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Tags.exits.loop37 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Tags.exits.loop37
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Tags.exits.loop37

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "rv.Tags#exits(II)I" _root_.rv.Tags.exits

-- tv-method: "rv.Tags#exits(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.imul,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem rv.Tags.exits.tv : _root_.Sem.tv _root_.Ir.doc "rv.Tags#exits(II)I" _root_.rv.Tags.exits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
