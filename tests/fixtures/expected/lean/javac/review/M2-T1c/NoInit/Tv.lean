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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.NoInit#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.NoInitEnum#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.NoInitIface#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.NoInitImpl#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.NoInitLambda#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.NoInitNest$Inner#g(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.NoInitRecord#f(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.NoInit#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.NoInitEnum#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.NoInitIface#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.NoInitImpl#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.NoInitLambda#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.NoInitNest$Inner#g(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.NoInitRecord#f(I)I"

achates_tv_activation_root _root_.Ir.doc "p.NoInit#f(I)I"

achates_tv_active_leaf "active:p.NoInit#f(I)I:0" ["p.NoInit#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.NoInit#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.NoInit#f(I)I:0") "p.NoInit#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.NoInit#f(I)I") (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInit#f(I)I:0") (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.NoInit#f(I)I" (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.NoInit#f(I)I" (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_reads _root_.Ir.doc "p.NoInit#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.NoInit#f(I)I"

achates_tv_route_record _root_.Ir.doc "p.NoInit#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInit#f(I)I:0") "p.NoInit#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInit#f(I)I:0") (achates_tv_active% "active:p.NoInit#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInit#f(I)I:0") "p.NoInit#f(I)I"

achates_tv_words _root_.Ir.doc "p.NoInit#f(I)I"

achates_tv_activation_root _root_.Ir.doc "p.NoInitEnum#f(I)I"

achates_tv_active_leaf "active:p.NoInitEnum#f(I)I:0" ["p.NoInitEnum#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.NoInitEnum#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.NoInitEnum#f(I)I:0") "p.NoInitEnum#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.NoInitEnum#f(I)I") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.NoInitEnum#f(I)I" (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.NoInitEnum#f(I)I" (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_reads _root_.Ir.doc "p.NoInitEnum#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.NoInitEnum#f(I)I"

achates_tv_route_record _root_.Ir.doc "p.NoInitEnum#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0") "p.NoInitEnum#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitEnum#f(I)I:0") "p.NoInitEnum#f(I)I"

achates_tv_words _root_.Ir.doc "p.NoInitEnum#f(I)I"

achates_tv_activation_root _root_.Ir.doc "p.NoInitIface#f(I)I"

achates_tv_active_leaf "active:p.NoInitIface#f(I)I:0" ["p.NoInitIface#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.NoInitIface#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.NoInitIface#f(I)I:0") "p.NoInitIface#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.NoInitIface#f(I)I") (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitIface#f(I)I:0") (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.NoInitIface#f(I)I" (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.NoInitIface#f(I)I" (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_reads _root_.Ir.doc "p.NoInitIface#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.NoInitIface#f(I)I"

achates_tv_route_record _root_.Ir.doc "p.NoInitIface#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitIface#f(I)I:0") "p.NoInitIface#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitIface#f(I)I:0") (achates_tv_active% "active:p.NoInitIface#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitIface#f(I)I:0") "p.NoInitIface#f(I)I"

achates_tv_words _root_.Ir.doc "p.NoInitIface#f(I)I"

achates_tv_activation_root _root_.Ir.doc "p.NoInitImpl#f(I)I"

achates_tv_active_leaf "active:p.NoInitImpl#f(I)I:0" ["p.NoInitImpl#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.NoInitImpl#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.NoInitImpl#f(I)I:0") "p.NoInitImpl#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.NoInitImpl#f(I)I") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.NoInitImpl#f(I)I" (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.NoInitImpl#f(I)I" (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_reads _root_.Ir.doc "p.NoInitImpl#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.NoInitImpl#f(I)I"

achates_tv_route_record _root_.Ir.doc "p.NoInitImpl#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0") "p.NoInitImpl#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitImpl#f(I)I:0") "p.NoInitImpl#f(I)I"

achates_tv_words _root_.Ir.doc "p.NoInitImpl#f(I)I"

achates_tv_activation_root _root_.Ir.doc "p.NoInitLambda#f(I)I"

achates_tv_active_leaf "active:p.NoInitLambda#f(I)I:0" ["p.NoInitLambda#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.NoInitLambda#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.NoInitLambda#f(I)I:0") "p.NoInitLambda#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.NoInitLambda#f(I)I") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.NoInitLambda#f(I)I" (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.NoInitLambda#f(I)I" (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_reads _root_.Ir.doc "p.NoInitLambda#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.NoInitLambda#f(I)I"

achates_tv_route_record _root_.Ir.doc "p.NoInitLambda#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0") "p.NoInitLambda#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitLambda#f(I)I:0") "p.NoInitLambda#f(I)I"

achates_tv_words _root_.Ir.doc "p.NoInitLambda#f(I)I"

achates_tv_activation_root _root_.Ir.doc "p.NoInitNest$Inner#g(I)I"

achates_tv_active_leaf "active:p.NoInitNest$Inner#g(I)I:0" ["p.NoInitNest$Inner#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0") "p.NoInitNest$Inner#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.NoInitNest$Inner#g(I)I") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.NoInitNest$Inner#g(I)I" (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.NoInitNest$Inner#g(I)I" (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_reads _root_.Ir.doc "p.NoInitNest$Inner#g(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.NoInitNest$Inner#g(I)I"

achates_tv_route_record _root_.Ir.doc "p.NoInitNest$Inner#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0") "p.NoInitNest$Inner#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitNest$Inner#g(I)I:0") "p.NoInitNest$Inner#g(I)I"

achates_tv_words _root_.Ir.doc "p.NoInitNest$Inner#g(I)I"

achates_tv_activation_root _root_.Ir.doc "p.NoInitRecord#f(I)I"

achates_tv_active_leaf "active:p.NoInitRecord#f(I)I:0" ["p.NoInitRecord#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.NoInitRecord#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.NoInitRecord#f(I)I:0") "p.NoInitRecord#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.NoInitRecord#f(I)I") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.NoInitRecord#f(I)I" (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.NoInitRecord#f(I)I" (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_reads _root_.Ir.doc "p.NoInitRecord#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.NoInitRecord#f(I)I"

achates_tv_route_record _root_.Ir.doc "p.NoInitRecord#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0") "p.NoInitRecord#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.NoInitRecord#f(I)I:0") "p.NoInitRecord#f(I)I"

achates_tv_words _root_.Ir.doc "p.NoInitRecord#f(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "p.NoInit#f(I)I" _root_.p.NoInit.f

achates_tv_scalar_entry _root_.Ir.doc "p.NoInitEnum#f(I)I" _root_.p.NoInitEnum.f

achates_tv_scalar_entry _root_.Ir.doc "p.NoInitIface#f(I)I" _root_.p.NoInitIface.f

achates_tv_scalar_entry _root_.Ir.doc "p.NoInitImpl#f(I)I" _root_.p.NoInitImpl.f

achates_tv_scalar_entry _root_.Ir.doc "p.NoInitLambda#f(I)I" _root_.p.NoInitLambda.f

achates_tv_scalar_entry _root_.Ir.doc "p.NoInitNest$Inner#g(I)I" _root_.p.«NoInitNest$Inner».g

achates_tv_scalar_entry _root_.Ir.doc "p.NoInitRecord#f(I)I" _root_.p.NoInitRecord.f

-- tv-method: "p.NoInit#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.NoInit.f.tv : _root_.Sem.tv _root_.Ir.doc "p.NoInit#f(I)I" _root_.p.NoInit.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.NoInitEnum#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.NoInitEnum.f.tv : _root_.Sem.tv _root_.Ir.doc "p.NoInitEnum#f(I)I" _root_.p.NoInitEnum.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.NoInitIface#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.NoInitIface.f.tv : _root_.Sem.tv _root_.Ir.doc "p.NoInitIface#f(I)I" _root_.p.NoInitIface.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.NoInitImpl#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.NoInitImpl.f.tv : _root_.Sem.tv _root_.Ir.doc "p.NoInitImpl#f(I)I" _root_.p.NoInitImpl.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.NoInitLambda#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.NoInitLambda.f.tv : _root_.Sem.tv _root_.Ir.doc "p.NoInitLambda#f(I)I" _root_.p.NoInitLambda.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.NoInitNest$Inner#g(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.«NoInitNest$Inner».g.tv : _root_.Sem.tv _root_.Ir.doc "p.NoInitNest$Inner#g(I)I" _root_.p.«NoInitNest$Inner».g [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.NoInitRecord#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.NoInitRecord.f.tv : _root_.Sem.tv _root_.Ir.doc "p.NoInitRecord#f(I)I" _root_.p.NoInitRecord.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
