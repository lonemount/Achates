import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_active_leaf "active:ownership.OwnNullReturnKt#maybe(I)[I:0" ["ownership.OwnNullReturnKt#maybe(I)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0") "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I" (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I" (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0") "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#maybe(I)[I:0") "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_active_leaf "active:ownership.OwnNullReturnKt#nothing()[I:0" ["ownership.OwnNullReturnKt#nothing()[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0") "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I" (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I" (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0") "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnNullReturnKt#nothing()[I:0") "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_words _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I" _root_.ownership.OwnNullReturnKt.maybe

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I" _root_.ownership.OwnNullReturnKt.nothing

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNullReturnKt#maybe(I)[I" _root_.ownership.OwnNullReturnKt.maybe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNullReturnKt#maybe(I)[I" _root_.ownership.OwnNullReturnKt.maybe _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnNullReturnKt#maybe(I)[I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.newarray,flag.nullable,op.icmpgt,place.local,stmt.assign,stmt.check.newsize,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnNullReturnKt.maybe.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnNullReturnKt#maybe(I)[I" _root_.ownership.OwnNullReturnKt.maybe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNullReturnKt#nothing()[I" _root_.ownership.OwnNullReturnKt.nothing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnNullReturnKt#nothing()[I" _root_.ownership.OwnNullReturnKt.nothing _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnNullReturnKt#nothing()[I"
-- tv-kinds: expr.const,flag.nullable,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnNullReturnKt.nothing.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnNullReturnKt#nothing()[I" _root_.ownership.OwnNullReturnKt.nothing [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
