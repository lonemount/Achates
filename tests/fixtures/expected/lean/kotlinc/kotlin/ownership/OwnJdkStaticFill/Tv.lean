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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V" "ownership.OwnJdkStaticFillKt#fillAny([II)V" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0" ["java.util.Arrays#fill([II)V", "ownership.OwnJdkStaticFillKt#fillAny([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V" (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V" (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#fillAny([II)V:0") "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" "ownership.OwnJdkStaticFillKt#readInto([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnJdkStaticFillKt#readInto([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_read_leaf "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" "ownership.OwnJdkStaticFillKt#readInto([II)V" (_root_.Sem.FieldKey.mk "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" (achates_tv_read% "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V") (achates_tv_read% "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") (achates_tv_read% "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" (achates_tv_read% "read:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkStaticFillKt#readInto([II)V:0") "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V" _root_.ownership.OwnJdkStaticFillKt.fillAny

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" _root_.ownership.OwnJdkStaticFillKt.readInto

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkStaticFillKt#fillAny([II)V" _root_.ownership.OwnJdkStaticFillKt.fillAny _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkStaticFillKt#fillAny([II)V" _root_.ownership.OwnJdkStaticFillKt.fillAny _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkStaticFillKt#fillAny([II)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnJdkStaticFillKt.fillAny.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkStaticFillKt#fillAny([II)V" _root_.ownership.OwnJdkStaticFillKt.fillAny [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkStaticFillKt#readInto([II)V" _root_.ownership.OwnJdkStaticFillKt.readInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkStaticFillKt#readInto([II)V" _root_.ownership.OwnJdkStaticFillKt.readInto _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkStaticFillKt#readInto([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,place.static,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnJdkStaticFillKt.readInto.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkStaticFillKt#readInto([II)V" _root_.ownership.OwnJdkStaticFillKt.readInto [0] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
