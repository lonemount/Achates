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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchFallthrough#fall(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchFallthrough#fall(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_active_leaf "active:tricky.SwitchFallthrough#emptyCases(I)I:0" ["tricky.SwitchFallthrough#emptyCases(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0") "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I" (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I" (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0") "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#emptyCases(I)I:0") "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I"

achates_tv_active_leaf "active:tricky.SwitchFallthrough#fall(I)I:0" ["tricky.SwitchFallthrough#fall(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0") "tricky.SwitchFallthrough#fall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I" (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I" (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0") "tricky.SwitchFallthrough#fall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fall(I)I:0") "tricky.SwitchFallthrough#fall(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_active_leaf "active:tricky.SwitchFallthrough#fallLong(I)J:0" ["tricky.SwitchFallthrough#fallLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0") "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J" (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J" (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0") "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallLong(I)J:0") "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_active_leaf "active:tricky.SwitchFallthrough#fallToDefault(I)I:0" ["tricky.SwitchFallthrough#fallToDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0") "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I" (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I" (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0") "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchFallthrough#fallToDefault(I)I:0") "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I" _root_.tricky.SwitchFallthrough.emptyCases

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I" _root_.tricky.SwitchFallthrough.fall

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J" _root_.tricky.SwitchFallthrough.fallLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I" _root_.tricky.SwitchFallthrough.fallToDefault

-- tv-method: "tricky.SwitchFallthrough#emptyCases(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchFallthrough.emptyCases.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchFallthrough#emptyCases(I)I" _root_.tricky.SwitchFallthrough.emptyCases [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchFallthrough#fall(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchFallthrough.fall.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchFallthrough#fall(I)I" _root_.tricky.SwitchFallthrough.fall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchFallthrough#fallLong(I)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,op.lshl,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem tricky.SwitchFallthrough.fallLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchFallthrough#fallLong(I)J" _root_.tricky.SwitchFallthrough.fallLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchFallthrough#fallToDefault(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchFallthrough.fallToDefault.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchFallthrough#fallToDefault(I)I" _root_.tricky.SwitchFallthrough.fallToDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
