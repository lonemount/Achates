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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "JInt.Java#idiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "Java.A#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "Java.Java#idiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "Java.Java#ldiv(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "Java.Java#quot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesPackageJava#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesPackageJava#rem(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "JInt.Java#idiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "Java.A#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "Java.Java#idiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "Java.Java#ldiv(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "Java.Java#quot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesPackageJava#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesPackageJava#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "JInt.Java#idiv(II)I"

achates_tv_active_leaf "active:JInt.Java#idiv(II)I:0" ["JInt.Java#idiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:JInt.Java#idiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:JInt.Java#idiv(II)I:0") "JInt.Java#idiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "JInt.Java#idiv(II)I") (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:JInt.Java#idiv(II)I:0") (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "JInt.Java#idiv(II)I" (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "JInt.Java#idiv(II)I" (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_reads _root_.Ir.doc "JInt.Java#idiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "JInt.Java#idiv(II)I"

achates_tv_route_record _root_.Ir.doc "JInt.Java#idiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:JInt.Java#idiv(II)I:0") "JInt.Java#idiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:JInt.Java#idiv(II)I:0") (achates_tv_active% "active:JInt.Java#idiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:JInt.Java#idiv(II)I:0") "JInt.Java#idiv(II)I"

achates_tv_words _root_.Ir.doc "JInt.Java#idiv(II)I"

achates_tv_activation_root _root_.Ir.doc "Java.A#f(I)I"

achates_tv_active_leaf "active:Java.A#f(I)I:0" ["Java.A#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:Java.A#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:Java.A#f(I)I:0") "Java.A#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "Java.A#f(I)I") (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.A#f(I)I:0") (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "Java.A#f(I)I" (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "Java.A#f(I)I" (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_reads _root_.Ir.doc "Java.A#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "Java.A#f(I)I"

achates_tv_route_record _root_.Ir.doc "Java.A#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.A#f(I)I:0") "Java.A#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.A#f(I)I:0") (achates_tv_active% "active:Java.A#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.A#f(I)I:0") "Java.A#f(I)I"

achates_tv_words _root_.Ir.doc "Java.A#f(I)I"

achates_tv_activation_root _root_.Ir.doc "Java.Java#idiv(II)I"

achates_tv_active_leaf "active:Java.Java#idiv(II)I:0" ["Java.Java#idiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:Java.Java#idiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:Java.Java#idiv(II)I:0") "Java.Java#idiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "Java.Java#idiv(II)I") (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#idiv(II)I:0") (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "Java.Java#idiv(II)I" (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "Java.Java#idiv(II)I" (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_reads _root_.Ir.doc "Java.Java#idiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "Java.Java#idiv(II)I"

achates_tv_route_record _root_.Ir.doc "Java.Java#idiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#idiv(II)I:0") "Java.Java#idiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#idiv(II)I:0") (achates_tv_active% "active:Java.Java#idiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#idiv(II)I:0") "Java.Java#idiv(II)I"

achates_tv_words _root_.Ir.doc "Java.Java#idiv(II)I"

achates_tv_activation_root _root_.Ir.doc "Java.Java#ldiv(JJ)J"

achates_tv_active_leaf "active:Java.Java#ldiv(JJ)J:0" ["Java.Java#ldiv(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0") "Java.Java#ldiv(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "Java.Java#ldiv(JJ)J") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "Java.Java#ldiv(JJ)J" (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "Java.Java#ldiv(JJ)J" (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_reads _root_.Ir.doc "Java.Java#ldiv(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "Java.Java#ldiv(JJ)J"

achates_tv_route_record _root_.Ir.doc "Java.Java#ldiv(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0") "Java.Java#ldiv(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#ldiv(JJ)J:0") "Java.Java#ldiv(JJ)J"

achates_tv_words _root_.Ir.doc "Java.Java#ldiv(JJ)J"

achates_tv_activation_root _root_.Ir.doc "Java.Java#quot(II)I"

achates_tv_active_leaf "active:Java.Java#quot(II)I:0" ["Java.Java#quot(II)I"]

achates_tv_order_key (achates_tv_active% "active:Java.Java#quot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:Java.Java#quot(II)I:0") "Java.Java#quot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "Java.Java#quot(II)I") (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#quot(II)I:0") (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "Java.Java#quot(II)I" (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "Java.Java#quot(II)I" (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_reads _root_.Ir.doc "Java.Java#quot(II)I"

achates_tv_empty_reads _root_.Ir.doc "Java.Java#quot(II)I"

achates_tv_route_record _root_.Ir.doc "Java.Java#quot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#quot(II)I:0") "Java.Java#quot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#quot(II)I:0") (achates_tv_active% "active:Java.Java#quot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Java.Java#quot(II)I:0") "Java.Java#quot(II)I"

achates_tv_words _root_.Ir.doc "Java.Java#quot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesPackageJava#div(II)I"

achates_tv_active_leaf "active:spec.NamesPackageJava#div(II)I:0" ["spec.NamesPackageJava#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0") "spec.NamesPackageJava#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesPackageJava#div(II)I") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesPackageJava#div(II)I" (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesPackageJava#div(II)I" (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesPackageJava#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesPackageJava#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesPackageJava#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0") "spec.NamesPackageJava#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#div(II)I:0") "spec.NamesPackageJava#div(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesPackageJava#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J"

achates_tv_active_leaf "active:spec.NamesPackageJava#rem(JJ)J:0" ["spec.NamesPackageJava#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0") "spec.NamesPackageJava#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J" (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J" (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0") "spec.NamesPackageJava#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageJava#rem(JJ)J:0") "spec.NamesPackageJava#rem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "JInt.Java#idiv(II)I" _root_.JInt.Java.idiv

achates_tv_scalar_entry _root_.Ir.doc "Java.A#f(I)I" _root_.Java.A.f

achates_tv_scalar_entry _root_.Ir.doc "Java.Java#idiv(II)I" _root_.Java.Java.idiv

achates_tv_scalar_entry _root_.Ir.doc "Java.Java#ldiv(JJ)J" _root_.Java.Java.ldiv

achates_tv_scalar_entry _root_.Ir.doc "Java.Java#quot(II)I" _root_.Java.Java.quot

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesPackageJava#div(II)I" _root_.spec.NamesPackageJava.div

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J" _root_.spec.NamesPackageJava.rem

-- tv-method: "JInt.Java#idiv(II)I"
-- tv-kinds: expr.binop,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem JInt.Java.idiv.tv : _root_.Sem.tv _root_.Ir.doc "JInt.Java#idiv(II)I" _root_.JInt.Java.idiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "Java.A#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem Java.A.f.tv : _root_.Sem.tv _root_.Ir.doc "Java.A#f(I)I" _root_.Java.A.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "Java.Java#idiv(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem Java.Java.idiv.tv : _root_.Sem.tv _root_.Ir.doc "Java.Java#idiv(II)I" _root_.Java.Java.idiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "Java.Java#ldiv(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem Java.Java.ldiv.tv : _root_.Sem.tv _root_.Ir.doc "Java.Java#ldiv(JJ)J" _root_.Java.Java.ldiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "Java.Java#quot(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem Java.Java.quot.tv : _root_.Sem.tv _root_.Ir.doc "Java.Java#quot(II)I" _root_.Java.Java.quot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesPackageJava#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesPackageJava.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesPackageJava#div(II)I" _root_.spec.NamesPackageJava.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesPackageJava#rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesPackageJava.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesPackageJava#rem(JJ)J" _root_.spec.NamesPackageJava.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
