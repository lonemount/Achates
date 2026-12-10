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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootClasses#plain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec._hyg#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec._private#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec._root_#f(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootClasses#plain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec._hyg#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec._private#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec._root_#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I"

achates_tv_active_leaf "active:spec.NamesHygRootClasses#plain(I)I:0" ["spec.NamesHygRootClasses#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0") "spec.NamesHygRootClasses#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I" (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I" (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0") "spec.NamesHygRootClasses#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootClasses#plain(I)I:0") "spec.NamesHygRootClasses#plain(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec._hyg#f(II)I"

achates_tv_active_leaf "active:spec._hyg#f(II)I:0" ["spec._hyg#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec._hyg#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec._hyg#f(II)I:0") "spec._hyg#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec._hyg#f(II)I") (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._hyg#f(II)I:0") (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec._hyg#f(II)I" (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec._hyg#f(II)I" (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec._hyg#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec._hyg#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec._hyg#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._hyg#f(II)I:0") "spec._hyg#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._hyg#f(II)I:0") (achates_tv_active% "active:spec._hyg#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._hyg#f(II)I:0") "spec._hyg#f(II)I"

achates_tv_words _root_.Ir.doc "spec._hyg#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec._private#f(I)I"

achates_tv_active_leaf "active:spec._private#f(I)I:0" ["spec._private#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec._private#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec._private#f(I)I:0") "spec._private#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec._private#f(I)I") (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._private#f(I)I:0") (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec._private#f(I)I" (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec._private#f(I)I" (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec._private#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec._private#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec._private#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._private#f(I)I:0") "spec._private#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._private#f(I)I:0") (achates_tv_active% "active:spec._private#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._private#f(I)I:0") "spec._private#f(I)I"

achates_tv_words _root_.Ir.doc "spec._private#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec._root_#f(II)I"

achates_tv_active_leaf "active:spec._root_#f(II)I:0" ["spec._root_#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec._root_#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec._root_#f(II)I:0") "spec._root_#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec._root_#f(II)I") (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._root_#f(II)I:0") (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec._root_#f(II)I" (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec._root_#f(II)I" (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec._root_#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec._root_#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec._root_#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._root_#f(II)I:0") "spec._root_#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._root_#f(II)I:0") (achates_tv_active% "active:spec._root_#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._root_#f(II)I:0") "spec._root_#f(II)I"

achates_tv_words _root_.Ir.doc "spec._root_#f(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I" _root_.spec.NamesHygRootClasses.plain

achates_tv_scalar_entry _root_.Ir.doc "spec._hyg#f(II)I" _root_.spec.«_hyg_».f

achates_tv_scalar_entry _root_.Ir.doc "spec._private#f(I)I" _root_.spec.«_private».f

achates_tv_scalar_entry _root_.Ir.doc "spec._root_#f(II)I" _root_.spec.«_root__».f

-- tv-method: "spec.NamesHygRootClasses#plain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootClasses.plain.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootClasses#plain(I)I" _root_.spec.NamesHygRootClasses.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec._hyg#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.«_hyg_».f.tv : _root_.Sem.tv _root_.Ir.doc "spec._hyg#f(II)I" _root_.spec.«_hyg_».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec._private#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«_private».f.tv : _root_.Sem.tv _root_.Ir.doc "spec._private#f(I)I" _root_.spec.«_private».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec._root_#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.«_root__».f.tv : _root_.Sem.tv _root_.Ir.doc "spec._root_#f(II)I" _root_.spec.«_root__».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
