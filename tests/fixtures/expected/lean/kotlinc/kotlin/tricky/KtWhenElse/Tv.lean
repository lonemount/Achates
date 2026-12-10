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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenElseKt#nested(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenElseKt#pick(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenElseKt#nested(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenElseKt#pick(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_active_leaf "active:tricky.KtWhenElseKt#asArgument(I)I:0" ["tricky.KtWhenElseKt#asArgument(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0") "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I" (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I" (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0") "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#asArgument(I)I:0") "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I"

achates_tv_active_leaf "active:tricky.KtWhenElseKt#nested(II)I:0" ["tricky.KtWhenElseKt#nested(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0") "tricky.KtWhenElseKt#nested(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I" (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I" (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0") "tricky.KtWhenElseKt#nested(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#nested(II)I:0") "tricky.KtWhenElseKt#nested(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I"

achates_tv_active_leaf "active:tricky.KtWhenElseKt#pick(I)I:0" ["tricky.KtWhenElseKt#pick(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0") "tricky.KtWhenElseKt#pick(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I" (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I" (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0") "tricky.KtWhenElseKt#pick(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pick(I)I:0") "tricky.KtWhenElseKt#pick(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_active_leaf "active:tricky.KtWhenElseKt#pickLong(I)J:0" ["tricky.KtWhenElseKt#pickLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0") "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J" (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J" (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0") "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#pickLong(I)J:0") "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_active_leaf "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0" ["tricky.KtWhenElseKt#returnedInBranch(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0") "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I" (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I" (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0") "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenElseKt#returnedInBranch(I)I:0") "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I" _root_.tricky.KtWhenElseKt.asArgument

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I" _root_.tricky.KtWhenElseKt.nested

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I" _root_.tricky.KtWhenElseKt.pick

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J" _root_.tricky.KtWhenElseKt.pickLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I" _root_.tricky.KtWhenElseKt.returnedInBranch

-- tv-method: "tricky.KtWhenElseKt#asArgument(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenElseKt.asArgument.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenElseKt#asArgument(I)I" _root_.tricky.KtWhenElseKt.asArgument [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenElseKt#nested(II)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenElseKt.nested.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenElseKt#nested(II)I" _root_.tricky.KtWhenElseKt.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenElseKt#pick(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenElseKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenElseKt#pick(I)I" _root_.tricky.KtWhenElseKt.pick [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenElseKt#pickLong(I)J"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem tricky.KtWhenElseKt.pickLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenElseKt#pickLong(I)J" _root_.tricky.KtWhenElseKt.pickLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenElseKt#returnedInBranch(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenElseKt.returnedInBranch.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenElseKt#returnedInBranch(I)I" _root_.tricky.KtWhenElseKt.returnedInBranch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
