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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_active_leaf "active:ownership.OwnFreshReturn#fresh(I)[I:0" ["ownership.OwnFreshReturn#fresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0") "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I" (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I" (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0") "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#fresh(I)[I:0") "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_active_leaf "active:ownership.OwnFreshReturn#freshByte(I)[B:0" ["ownership.OwnFreshReturn#freshByte(I)[B"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0") "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B" (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B" (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0") "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshByte(I)[B:0") "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_active_leaf "active:ownership.OwnFreshReturn#freshConst()[I:0" ["ownership.OwnFreshReturn#freshConst()[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0") "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I" (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I" (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0") "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshConst()[I:0") "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_active_leaf "active:ownership.OwnFreshReturn#freshLong(I)[J:0" ["ownership.OwnFreshReturn#freshLong(I)[J"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0") "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J" (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J" (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0") "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshReturn#freshLong(I)[J:0") "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I" _root_.ownership.OwnFreshReturn.fresh

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B" _root_.ownership.OwnFreshReturn.freshByte

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I" _root_.ownership.OwnFreshReturn.freshConst

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J" _root_.ownership.OwnFreshReturn.freshLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#fresh(I)[I" _root_.ownership.OwnFreshReturn.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#fresh(I)[I" _root_.ownership.OwnFreshReturn.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshReturn#fresh(I)[I"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnFreshReturn.fresh.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshReturn#fresh(I)[I" _root_.ownership.OwnFreshReturn.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshByte(I)[B" _root_.ownership.OwnFreshReturn.freshByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshByte(I)[B" _root_.ownership.OwnFreshReturn.freshByte _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshReturn#freshByte(I)[B"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnFreshReturn.freshByte.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshReturn#freshByte(I)[B" _root_.ownership.OwnFreshReturn.freshByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshConst()[I" _root_.ownership.OwnFreshReturn.freshConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshConst()[I" _root_.ownership.OwnFreshReturn.freshConst _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshReturn#freshConst()[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnFreshReturn.freshConst.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshReturn#freshConst()[I" _root_.ownership.OwnFreshReturn.freshConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshLong(I)[J" _root_.ownership.OwnFreshReturn.freshLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshReturn#freshLong(I)[J" _root_.ownership.OwnFreshReturn.freshLong _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshReturn#freshLong(I)[J"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem ownership.OwnFreshReturn.freshLong.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshReturn#freshLong(I)[J" _root_.ownership.OwnFreshReturn.freshLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
