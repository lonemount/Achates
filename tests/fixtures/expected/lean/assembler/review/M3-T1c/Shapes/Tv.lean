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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Shapes#arr(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Shapes#arrayArgReducible([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Shapes#num(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Shapes#takes([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#arr(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#arrayArgReducible([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#num(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#takes([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Shapes#arr(I)[I"

achates_tv_active_leaf "active:review.Shapes#arr(I)[I:0" ["review.Shapes#arr(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Shapes#arr(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Shapes#arr(I)[I:0") "review.Shapes#arr(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Shapes#arr(I)[I") (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arr(I)[I:0") (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Shapes#arr(I)[I" (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Shapes#arr(I)[I" (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Shapes#arr(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Shapes#arr(I)[I"

achates_tv_route_record _root_.Ir.doc "review.Shapes#arr(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arr(I)[I:0") "review.Shapes#arr(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arr(I)[I:0") (achates_tv_active% "active:review.Shapes#arr(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arr(I)[I:0") "review.Shapes#arr(I)[I"

achates_tv_words _root_.Ir.doc "review.Shapes#arr(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I"

achates_tv_activation_edge _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I" "review.Shapes#takes([I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I" "review.Shapes#arrayArgReducible([II)I" "review.Shapes#takes([I)I"

achates_tv_active_leaf "active:review.Shapes#arrayArgReducible([II)I:0" ["review.Shapes#arrayArgReducible([II)I", "review.Shapes#takes([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") "review.Shapes#arrayArgReducible([II)I"

achates_tv_reached_member (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") "review.Shapes#takes([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Shapes#takes([I)I") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I" (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I" (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I"

achates_tv_route_record _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I"

achates_tv_route_record _root_.Ir.doc "review.Shapes#takes([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") "review.Shapes#arrayArgReducible([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") "review.Shapes#takes([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#arrayArgReducible([II)I:0") "review.Shapes#arrayArgReducible([II)I"

achates_tv_words _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Shapes#num(I)I"

achates_tv_active_leaf "active:review.Shapes#num(I)I:0" ["review.Shapes#num(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Shapes#num(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Shapes#num(I)I:0") "review.Shapes#num(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Shapes#num(I)I") (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#num(I)I:0") (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Shapes#num(I)I" (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Shapes#num(I)I" (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Shapes#num(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Shapes#num(I)I"

achates_tv_route_record _root_.Ir.doc "review.Shapes#num(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#num(I)I:0") "review.Shapes#num(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#num(I)I:0") (achates_tv_active% "active:review.Shapes#num(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#num(I)I:0") "review.Shapes#num(I)I"

achates_tv_words _root_.Ir.doc "review.Shapes#num(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Shapes#takes([I)I"

achates_tv_active_leaf "active:review.Shapes#takes([I)I:0" ["review.Shapes#takes([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Shapes#takes([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Shapes#takes([I)I:0") "review.Shapes#takes([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Shapes#takes([I)I") (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#takes([I)I:0") (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Shapes#takes([I)I" (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Shapes#takes([I)I" (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Shapes#takes([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Shapes#takes([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#takes([I)I:0") "review.Shapes#takes([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#takes([I)I:0") (achates_tv_active% "active:review.Shapes#takes([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Shapes#takes([I)I:0") "review.Shapes#takes([I)I"

achates_tv_words _root_.Ir.doc "review.Shapes#takes([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Shapes#arr(I)[I" _root_.review.Shapes.arr

achates_tv_scalar_entry _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I" _root_.review.Shapes.arrayArgReducible

achates_tv_scalar_entry _root_.Ir.doc "review.Shapes#num(I)I" _root_.review.Shapes.num

achates_tv_scalar_entry _root_.Ir.doc "review.Shapes#takes([I)I" _root_.review.Shapes.takes

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#arr(I)[I" _root_.review.Shapes.arr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#arr(I)[I" _root_.review.Shapes.arr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Shapes#arr(I)[I"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Shapes.arr.tv : _root_.Sem.tv _root_.Ir.doc "review.Shapes#arr(I)[I" _root_.review.Shapes.arr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#takes([I)I" _root_.review.Shapes.takes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#takes([I)I" _root_.review.Shapes.takes _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Shapes#takes([I)I"
-- tv-kinds: expr.const,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Shapes.takes.tv : _root_.Sem.tv _root_.Ir.doc "review.Shapes#takes([I)I" _root_.review.Shapes.takes [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#arrayArgReducible([II)I" _root_.review.Shapes.arrayArgReducible _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Shapes#arrayArgReducible([II)I" _root_.review.Shapes.arrayArgReducible _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Shapes#arrayArgReducible([II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Shapes.arrayArgReducible.tv : _root_.Sem.tv _root_.Ir.doc "review.Shapes#arrayArgReducible([II)I" _root_.review.Shapes.arrayArgReducible [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Shapes#num(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Shapes.num.tv : _root_.Sem.tv _root_.Ir.doc "review.Shapes#num(I)I" _root_.review.Shapes.num [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
