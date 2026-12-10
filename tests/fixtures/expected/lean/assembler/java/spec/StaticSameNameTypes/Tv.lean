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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticSameNameTypes#lengths()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#lengths()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I"

achates_tv_active_leaf "active:spec.StaticSameNameTypes#lengths()I:0" ["spec.StaticSameNameTypes#lengths()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0") "spec.StaticSameNameTypes#lengths()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I"

achates_tv_read_leaf "read:spec.StaticSameNameTypes#lengths()I:0" [(_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .I)), (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0") 0

achates_tv_order_key (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0") 1

achates_tv_order_merge (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0") 0 2

achates_tv_order (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" "spec.StaticSameNameTypes#lengths()I" (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0") (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .I))

achates_tv_read_origin _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" "spec.StaticSameNameTypes#lengths()I" (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0") (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .J))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" (achates_tv_record% _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I") (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0") (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" (achates_tv_read% "read:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0") "spec.StaticSameNameTypes#lengths()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#lengths()I:0") "spec.StaticSameNameTypes#lengths()I"

achates_tv_words _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_active_leaf "active:spec.StaticSameNameTypes#readInts(I)I:0" ["spec.StaticSameNameTypes#readInts(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0") "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_read_leaf "read:spec.StaticSameNameTypes#readInts(I)I:0" [(_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticSameNameTypes#readInts(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" "spec.StaticSameNameTypes#readInts(I)I" (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticSameNameTypes#readInts(I)I:0") (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" (achates_tv_read% "read:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" (achates_tv_record% _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I") (achates_tv_read% "read:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0") (achates_tv_read% "read:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" (achates_tv_read% "read:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0") "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readInts(I)I:0") "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_words _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_active_leaf "active:spec.StaticSameNameTypes#readLongs(I)J:0" ["spec.StaticSameNameTypes#readLongs(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0") "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_read_leaf "read:spec.StaticSameNameTypes#readLongs(I)J:0" [(_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.StaticSameNameTypes#readLongs(I)J:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" "spec.StaticSameNameTypes#readLongs(I)J" (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticSameNameTypes#readLongs(I)J:0") (_root_.Sem.FieldKey.mk "spec.SnPair" "T" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" (achates_tv_read% "read:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" (achates_tv_record% _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J") (achates_tv_read% "read:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0") (achates_tv_read% "read:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" (achates_tv_read% "read:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_route_record _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0") "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticSameNameTypes#readLongs(I)J:0") "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_words _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" _root_.spec.StaticSameNameTypes.lengths

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" _root_.spec.StaticSameNameTypes.readInts

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" _root_.spec.StaticSameNameTypes.readLongs

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#lengths()I" _root_.spec.StaticSameNameTypes.lengths _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#lengths()I" _root_.spec.StaticSameNameTypes.lengths _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticSameNameTypes#lengths()I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.StaticSameNameTypes.lengths.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticSameNameTypes#lengths()I" _root_.spec.StaticSameNameTypes.lengths [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#readInts(I)I" _root_.spec.StaticSameNameTypes.readInts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#readInts(I)I" _root_.spec.StaticSameNameTypes.readInts _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticSameNameTypes#readInts(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.StaticSameNameTypes.readInts.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticSameNameTypes#readInts(I)I" _root_.spec.StaticSameNameTypes.readInts [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#readLongs(I)J" _root_.spec.StaticSameNameTypes.readLongs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticSameNameTypes#readLongs(I)J" _root_.spec.StaticSameNameTypes.readLongs _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticSameNameTypes#readLongs(I)J"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.StaticSameNameTypes.readLongs.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticSameNameTypes#readLongs(I)J" _root_.spec.StaticSameNameTypes.readLongs [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
