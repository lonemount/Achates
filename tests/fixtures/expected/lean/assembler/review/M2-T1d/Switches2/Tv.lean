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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches2#emptyLookup(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches2#keyToDefault(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches2#longUnder(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches2#maxHigh(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches2#sameArms(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches2#emptyLookup(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches2#keyToDefault(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches2#longUnder(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches2#maxHigh(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches2#sameArms(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches2#emptyLookup(I)I"

achates_tv_active_leaf "active:review.Switches2#emptyLookup(I)I:0" ["review.Switches2#emptyLookup(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0") "review.Switches2#emptyLookup(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches2#emptyLookup(I)I") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches2#emptyLookup(I)I" (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches2#emptyLookup(I)I" (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches2#emptyLookup(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches2#emptyLookup(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches2#emptyLookup(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0") "review.Switches2#emptyLookup(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#emptyLookup(I)I:0") "review.Switches2#emptyLookup(I)I"

achates_tv_words _root_.Ir.doc "review.Switches2#emptyLookup(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches2#keyToDefault(I)I"

achates_tv_active_leaf "active:review.Switches2#keyToDefault(I)I:0" ["review.Switches2#keyToDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0") "review.Switches2#keyToDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches2#keyToDefault(I)I") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches2#keyToDefault(I)I" (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches2#keyToDefault(I)I" (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches2#keyToDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches2#keyToDefault(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches2#keyToDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0") "review.Switches2#keyToDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#keyToDefault(I)I:0") "review.Switches2#keyToDefault(I)I"

achates_tv_words _root_.Ir.doc "review.Switches2#keyToDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches2#longUnder(JI)J"

achates_tv_active_leaf "active:review.Switches2#longUnder(JI)J:0" ["review.Switches2#longUnder(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0") "review.Switches2#longUnder(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches2#longUnder(JI)J") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches2#longUnder(JI)J" (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches2#longUnder(JI)J" (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.Switches2#longUnder(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.Switches2#longUnder(JI)J"

achates_tv_route_record _root_.Ir.doc "review.Switches2#longUnder(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0") "review.Switches2#longUnder(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#longUnder(JI)J:0") "review.Switches2#longUnder(JI)J"

achates_tv_words _root_.Ir.doc "review.Switches2#longUnder(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.Switches2#maxHigh(I)I"

achates_tv_active_leaf "active:review.Switches2#maxHigh(I)I:0" ["review.Switches2#maxHigh(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0") "review.Switches2#maxHigh(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches2#maxHigh(I)I") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches2#maxHigh(I)I" (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches2#maxHigh(I)I" (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches2#maxHigh(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches2#maxHigh(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches2#maxHigh(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0") "review.Switches2#maxHigh(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#maxHigh(I)I:0") "review.Switches2#maxHigh(I)I"

achates_tv_words _root_.Ir.doc "review.Switches2#maxHigh(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches2#sameArms(II)I"

achates_tv_active_leaf "active:review.Switches2#sameArms(II)I:0" ["review.Switches2#sameArms(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches2#sameArms(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches2#sameArms(II)I:0") "review.Switches2#sameArms(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches2#sameArms(II)I") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches2#sameArms(II)I" (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches2#sameArms(II)I" (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches2#sameArms(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches2#sameArms(II)I"

achates_tv_route_record _root_.Ir.doc "review.Switches2#sameArms(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0") "review.Switches2#sameArms(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches2#sameArms(II)I:0") "review.Switches2#sameArms(II)I"

achates_tv_words _root_.Ir.doc "review.Switches2#sameArms(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Switches2#emptyLookup(I)I" _root_.review.Switches2.emptyLookup

achates_tv_scalar_entry _root_.Ir.doc "review.Switches2#keyToDefault(I)I" _root_.review.Switches2.keyToDefault

achates_tv_scalar_entry _root_.Ir.doc "review.Switches2#longUnder(JI)J" _root_.review.Switches2.longUnder

achates_tv_scalar_entry _root_.Ir.doc "review.Switches2#maxHigh(I)I" _root_.review.Switches2.maxHigh

achates_tv_scalar_entry _root_.Ir.doc "review.Switches2#sameArms(II)I" _root_.review.Switches2.sameArms

-- tv-method: "review.Switches2#emptyLookup(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches2.emptyLookup.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches2#emptyLookup(I)I" _root_.review.Switches2.emptyLookup [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches2#keyToDefault(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches2.keyToDefault.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches2#keyToDefault(I)I" _root_.review.Switches2.keyToDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches2#longUnder(JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.ladd,op.lmul,op.lneg,place.local,stmt.assign,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem review.Switches2.longUnder.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches2#longUnder(JI)J" _root_.review.Switches2.longUnder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches2#maxHigh(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches2.maxHigh.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches2#maxHigh(I)I" _root_.review.Switches2.maxHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches2#sameArms(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Switches2.sameArms.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches2#sameArms(II)I" _root_.review.Switches2.sameArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
