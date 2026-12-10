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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkItfMethodref#absRef(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#absRef(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I" "spec.JdkItfMethodref#absRef(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkItfMethodref#absRef(I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkItfMethodref#absRef(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") "spec.JdkItfMethodref#absRef(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I" (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I" (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") "spec.JdkItfMethodref#absRef(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#absRef(I)I:0") "spec.JdkItfMethodref#absRef(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I" "spec.JdkItfMethodref#bitCountRef(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkItfMethodref#bitCountRef(I)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkItfMethodref#bitCountRef(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I" (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I" (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#bitCountRef(I)I:0") "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I" "spec.JdkItfMethodref#maxRef(II)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:spec.JdkItfMethodref#maxRef(II)I:0" ["java.lang.Math#max(II)I", "spec.JdkItfMethodref#maxRef(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I" (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I" (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkItfMethodref#maxRef(II)I:0") "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I" _root_.spec.JdkItfMethodref.absRef

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I" _root_.spec.JdkItfMethodref.bitCountRef

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I" _root_.spec.JdkItfMethodref.maxRef

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#absRef(I)I" _root_.spec.JdkItfMethodref.absRef _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#absRef(I)I" _root_.spec.JdkItfMethodref.absRef _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkItfMethodref#absRef(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkItfMethodref.absRef.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkItfMethodref#absRef(I)I" _root_.spec.JdkItfMethodref.absRef [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#bitCountRef(I)I" _root_.spec.JdkItfMethodref.bitCountRef _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#bitCountRef(I)I" _root_.spec.JdkItfMethodref.bitCountRef _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkItfMethodref#bitCountRef(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkItfMethodref.bitCountRef.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkItfMethodref#bitCountRef(I)I" _root_.spec.JdkItfMethodref.bitCountRef [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#maxRef(II)I" _root_.spec.JdkItfMethodref.maxRef _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkItfMethodref#maxRef(II)I" _root_.spec.JdkItfMethodref.maxRef _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkItfMethodref#maxRef(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkItfMethodref.maxRef.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkItfMethodref#maxRef(II)I" _root_.spec.JdkItfMethodref.maxRef [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
