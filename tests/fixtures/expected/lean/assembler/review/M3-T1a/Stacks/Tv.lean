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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stacks#deepByte(I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stacks#dupx1Ref([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Stacks#swapRefs([I[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#deepByte(I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dupx1Ref([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#swapRefs([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stacks#deepByte(I)B"

achates_tv_active_leaf "active:review.Stacks#deepByte(I)B:0" ["review.Stacks#deepByte(I)B"]

achates_tv_order_key (achates_tv_active% "active:review.Stacks#deepByte(I)B:0") 0

achates_tv_order (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stacks#deepByte(I)B:0") "review.Stacks#deepByte(I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stacks#deepByte(I)B") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_activation_included _root_.Ir.doc "review.Stacks#deepByte(I)B" (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stacks#deepByte(I)B" (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_reads _root_.Ir.doc "review.Stacks#deepByte(I)B"

achates_tv_empty_reads _root_.Ir.doc "review.Stacks#deepByte(I)B"

achates_tv_route_record _root_.Ir.doc "review.Stacks#deepByte(I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0") "review.Stacks#deepByte(I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#deepByte(I)B:0") "review.Stacks#deepByte(I)B"

achates_tv_words _root_.Ir.doc "review.Stacks#deepByte(I)B"

achates_tv_activation_root _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_active_leaf "active:review.Stacks#dup2x1Ref(I[II)I:0" ["review.Stacks#dup2x1Ref(I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0") "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I" (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I" (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0") "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x1Ref(I[II)I:0") "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_words _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_active_leaf "active:review.Stacks#dup2x2Form3(J[JI)J:0" ["review.Stacks#dup2x2Form3(J[JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0") "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J" (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J" (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_reads _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_route_record _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0") "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form3(J[JI)J:0") "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_words _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J"

achates_tv_activation_root _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_active_leaf "active:review.Stacks#dup2x2Form4([JIJJ)J:0" ["review.Stacks#dup2x2Form4([JIJJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0") "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J" (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J" (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_reads _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_route_record _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0") "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dup2x2Form4([JIJJ)J:0") "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_words _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J"

achates_tv_activation_root _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I"

achates_tv_active_leaf "active:review.Stacks#dupx1Ref([I[I)I:0" ["review.Stacks#dupx1Ref([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0") "review.Stacks#dupx1Ref([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I" (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I" (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0") "review.Stacks#dupx1Ref([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#dupx1Ref([I[I)I:0") "review.Stacks#dupx1Ref([I[I)I"

achates_tv_words _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Stacks#swapRefs([I[I)I"

achates_tv_active_leaf "active:review.Stacks#swapRefs([I[I)I:0" ["review.Stacks#swapRefs([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0") "review.Stacks#swapRefs([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Stacks#swapRefs([I[I)I") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Stacks#swapRefs([I[I)I" (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Stacks#swapRefs([I[I)I" (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Stacks#swapRefs([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Stacks#swapRefs([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Stacks#swapRefs([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0") "review.Stacks#swapRefs([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Stacks#swapRefs([I[I)I:0") "review.Stacks#swapRefs([I[I)I"

achates_tv_words _root_.Ir.doc "review.Stacks#swapRefs([I[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Stacks#deepByte(I)B" _root_.review.Stacks.deepByte

achates_tv_scalar_entry _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I" _root_.review.Stacks.dup2x1Ref

achates_tv_scalar_entry _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J" _root_.review.Stacks.dup2x2Form3

achates_tv_scalar_entry _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J" _root_.review.Stacks.dup2x2Form4

achates_tv_scalar_entry _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I" _root_.review.Stacks.dupx1Ref

achates_tv_scalar_entry _root_.Ir.doc "review.Stacks#swapRefs([I[I)I" _root_.review.Stacks.swapRefs

-- tv-method: "review.Stacks#deepByte(I)B"
-- tv-kinds: expr.conv,expr.load,expr.unop,op.ineg,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Stacks.deepByte.tv : _root_.Sem.tv _root_.Ir.doc "review.Stacks#deepByte(I)B" _root_.review.Stacks.deepByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x1Ref(I[II)I" _root_.review.Stacks.dup2x1Ref _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x1Ref(I[II)I" _root_.review.Stacks.dup2x1Ref _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stacks#dup2x1Ref(I[II)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stacks.dup2x1Ref.tv : _root_.Sem.tv _root_.Ir.doc "review.Stacks#dup2x1Ref(I[II)I" _root_.review.Stacks.dup2x1Ref [1] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x2Form3(J[JI)J" _root_.review.Stacks.dup2x2Form3 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x2Form3(J[JI)J" _root_.review.Stacks.dup2x2Form3 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stacks#dup2x2Form3(J[JI)J"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem review.Stacks.dup2x2Form3.tv : _root_.Sem.tv _root_.Ir.doc "review.Stacks#dup2x2Form3(J[JI)J" _root_.review.Stacks.dup2x2Form3 [1] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x2Form4([JIJJ)J" _root_.review.Stacks.dup2x2Form4 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dup2x2Form4([JIJJ)J" _root_.review.Stacks.dup2x2Form4 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stacks#dup2x2Form4([JIJJ)J"
-- tv-kinds: expr.load,place.local,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.Stacks.dup2x2Form4.tv : _root_.Sem.tv _root_.Ir.doc "review.Stacks#dup2x2Form4([JIJJ)J" _root_.review.Stacks.dup2x2Form4 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dupx1Ref([I[I)I" _root_.review.Stacks.dupx1Ref _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#dupx1Ref([I[I)I" _root_.review.Stacks.dupx1Ref _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stacks#dupx1Ref([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.isub,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stacks.dupx1Ref.tv : _root_.Sem.tv _root_.Ir.doc "review.Stacks#dupx1Ref([I[I)I" _root_.review.Stacks.dupx1Ref [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#swapRefs([I[I)I" _root_.review.Stacks.swapRefs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Stacks#swapRefs([I[I)I" _root_.review.Stacks.swapRefs _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Stacks#swapRefs([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Stacks.swapRefs.tv : _root_.Sem.tv _root_.Ir.doc "review.Stacks#swapRefs([I[I)I" _root_.review.Stacks.swapRefs [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
