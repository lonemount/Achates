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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadBool#p(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadBool#p(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadBool#p(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadBool#r(JZ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadBool#p(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadBool#p(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadBool#p(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadBool#r(JZ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadBool#p(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadBool#p(I)I:0" ["spec.NamesOverloadBool#p(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0") "spec.NamesOverloadBool#p(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadBool#p(I)I") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadBool#p(I)I" (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadBool#p(I)I" (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadBool#p(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadBool#p(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadBool#p(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0") "spec.NamesOverloadBool#p(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(I)I:0") "spec.NamesOverloadBool#p(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadBool#p(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z"

achates_tv_active_leaf "active:spec.NamesOverloadBool#p(Z)Z:0" ["spec.NamesOverloadBool#p(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0") "spec.NamesOverloadBool#p(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z" (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z" (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0") "spec.NamesOverloadBool#p(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(Z)Z:0") "spec.NamesOverloadBool#p(Z)Z"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I"

achates_tv_active_leaf "active:spec.NamesOverloadBool#p(ZI)I:0" ["spec.NamesOverloadBool#p(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0") "spec.NamesOverloadBool#p(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I" (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I" (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0") "spec.NamesOverloadBool#p(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZI)I:0") "spec.NamesOverloadBool#p(ZI)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_active_leaf "active:spec.NamesOverloadBool#p(ZZ)Z:0" ["spec.NamesOverloadBool#p(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0") "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z" (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z" (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0") "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#p(ZZ)Z:0") "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J"

achates_tv_active_leaf "active:spec.NamesOverloadBool#r(JZ)J:0" ["spec.NamesOverloadBool#r(JZ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0") "spec.NamesOverloadBool#r(JZ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J" (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J" (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0") "spec.NamesOverloadBool#r(JZ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(JZ)J:0") "spec.NamesOverloadBool#r(JZ)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_active_leaf "active:spec.NamesOverloadBool#r(ZJ)J:0" ["spec.NamesOverloadBool#r(ZJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0") "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J" (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J" (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0") "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadBool#r(ZJ)J:0") "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadBool#p(I)I" _root_.spec.NamesOverloadBool.p_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z" _root_.spec.NamesOverloadBool.p_Z_Z

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I" _root_.spec.NamesOverloadBool.p_ZI_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z" _root_.spec.NamesOverloadBool.p_ZZ_Z

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J" _root_.spec.NamesOverloadBool.r_JZ_J

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J" _root_.spec.NamesOverloadBool.r_ZJ_J

-- tv-method: "spec.NamesOverloadBool#p(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadBool.p_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadBool#p(I)I" _root_.spec.NamesOverloadBool.p_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadBool#p(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.NamesOverloadBool.p_Z_Z.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadBool#p(Z)Z" _root_.spec.NamesOverloadBool.p_Z_Z [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadBool#p(ZI)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.imul,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.NamesOverloadBool.p_ZI_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadBool#p(ZI)I" _root_.spec.NamesOverloadBool.p_ZI_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadBool#p(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.NamesOverloadBool.p_ZZ_Z.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadBool#p(ZZ)Z" _root_.spec.NamesOverloadBool.p_ZZ_Z [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadBool#r(JZ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.lsub,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.NamesOverloadBool.r_JZ_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadBool#r(JZ)J" _root_.spec.NamesOverloadBool.r_JZ_J [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadBool#r(ZJ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ladd,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.NamesOverloadBool.r_ZJ_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadBool#r(ZJ)J" _root_.spec.NamesOverloadBool.r_ZJ_J [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
