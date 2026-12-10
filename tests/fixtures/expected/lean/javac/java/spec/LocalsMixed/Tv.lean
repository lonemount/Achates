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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsMixed#afterLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsMixed#afterLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J"

achates_tv_active_leaf "active:spec.LocalsMixed#afterLong(JI)J:0" ["spec.LocalsMixed#afterLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0") "spec.LocalsMixed#afterLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J" (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J" (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0") "spec.LocalsMixed#afterLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#afterLong(JI)J:0") "spec.LocalsMixed#afterLong(JI)J"

achates_tv_words _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_active_leaf "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0" ["spec.LocalsMixed#beforeAndAfter(IJI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0") "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I" (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I" (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0") "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#beforeAndAfter(IJI)I:0") "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_words _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_active_leaf "active:spec.LocalsMixed#mix(IJIJ)J:0" ["spec.LocalsMixed#mix(IJIJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0") "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J" (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J" (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0") "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mix(IJIJ)J:0") "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_words _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_active_leaf "active:spec.LocalsMixed#mixInt(IJIJ)I:0" ["spec.LocalsMixed#mixInt(IJIJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0") "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I" (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I" (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0") "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#mixInt(IJIJ)I:0") "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_words _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_active_leaf "active:spec.LocalsMixed#widenMix(IIJ)J:0" ["spec.LocalsMixed#widenMix(IIJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0") "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J" (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J" (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0") "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsMixed#widenMix(IIJ)J:0") "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_words _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J" _root_.spec.LocalsMixed.afterLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I" _root_.spec.LocalsMixed.beforeAndAfter

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J" _root_.spec.LocalsMixed.mix

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I" _root_.spec.LocalsMixed.mixInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J" _root_.spec.LocalsMixed.widenMix

-- tv-method: "spec.LocalsMixed#afterLong(JI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.imul,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsMixed.afterLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsMixed#afterLong(JI)J" _root_.spec.LocalsMixed.afterLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsMixed#beforeAndAfter(IJI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.iadd,op.l2i,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsMixed.beforeAndAfter.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsMixed#beforeAndAfter(IJI)I" _root_.spec.LocalsMixed.beforeAndAfter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsMixed#mix(IJIJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.iadd,op.ladd,op.lmul,op.lsub,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsMixed.mix.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsMixed#mix(IJIJ)J" _root_.spec.LocalsMixed.mix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsMixed#mixInt(IJIJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.isub,op.ixor,op.l2i,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsMixed.mixInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsMixed#mixInt(IJIJ)I" _root_.spec.LocalsMixed.mixInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsMixed#widenMix(IIJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsMixed.widenMix.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsMixed#widenMix(IIJ)J" _root_.spec.LocalsMixed.widenMix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
