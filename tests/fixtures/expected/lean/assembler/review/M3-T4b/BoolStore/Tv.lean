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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.BoolStore#boolTwo([ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.BoolStore#byteWide([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.BoolStore#charNeg([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.BoolStore#dupStore([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.BoolStore#paramAssign([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.BoolStore#shortWide([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.BoolStore#voidWrite([II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#boolTwo([ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#byteWide([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#charNeg([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#dupStore([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#paramAssign([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#shortWide([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#voidWrite([II)V"

achates_tv_activation_root _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I"

achates_tv_active_leaf "active:review.BoolStore#boolTwo([ZI)I:0" ["review.BoolStore#boolTwo([ZI)I"]

achates_tv_order_key (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0") "review.BoolStore#boolTwo([ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I" (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I" (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_reads _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I"

achates_tv_empty_reads _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I"

achates_tv_route_record _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0") "review.BoolStore#boolTwo([ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#boolTwo([ZI)I:0") "review.BoolStore#boolTwo([ZI)I"

achates_tv_words _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I"

achates_tv_activation_root _root_.Ir.doc "review.BoolStore#byteWide([BI)I"

achates_tv_active_leaf "active:review.BoolStore#byteWide([BI)I:0" ["review.BoolStore#byteWide([BI)I"]

achates_tv_order_key (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0") "review.BoolStore#byteWide([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.BoolStore#byteWide([BI)I") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.BoolStore#byteWide([BI)I" (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.BoolStore#byteWide([BI)I" (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_reads _root_.Ir.doc "review.BoolStore#byteWide([BI)I"

achates_tv_empty_reads _root_.Ir.doc "review.BoolStore#byteWide([BI)I"

achates_tv_route_record _root_.Ir.doc "review.BoolStore#byteWide([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0") "review.BoolStore#byteWide([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#byteWide([BI)I:0") "review.BoolStore#byteWide([BI)I"

achates_tv_words _root_.Ir.doc "review.BoolStore#byteWide([BI)I"

achates_tv_activation_root _root_.Ir.doc "review.BoolStore#charNeg([CI)I"

achates_tv_active_leaf "active:review.BoolStore#charNeg([CI)I:0" ["review.BoolStore#charNeg([CI)I"]

achates_tv_order_key (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0") "review.BoolStore#charNeg([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.BoolStore#charNeg([CI)I") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.BoolStore#charNeg([CI)I" (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.BoolStore#charNeg([CI)I" (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_reads _root_.Ir.doc "review.BoolStore#charNeg([CI)I"

achates_tv_empty_reads _root_.Ir.doc "review.BoolStore#charNeg([CI)I"

achates_tv_route_record _root_.Ir.doc "review.BoolStore#charNeg([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0") "review.BoolStore#charNeg([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#charNeg([CI)I:0") "review.BoolStore#charNeg([CI)I"

achates_tv_words _root_.Ir.doc "review.BoolStore#charNeg([CI)I"

achates_tv_activation_root _root_.Ir.doc "review.BoolStore#dupStore([II)I"

achates_tv_active_leaf "active:review.BoolStore#dupStore([II)I:0" ["review.BoolStore#dupStore([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0") "review.BoolStore#dupStore([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.BoolStore#dupStore([II)I") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.BoolStore#dupStore([II)I" (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.BoolStore#dupStore([II)I" (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_reads _root_.Ir.doc "review.BoolStore#dupStore([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.BoolStore#dupStore([II)I"

achates_tv_route_record _root_.Ir.doc "review.BoolStore#dupStore([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0") "review.BoolStore#dupStore([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#dupStore([II)I:0") "review.BoolStore#dupStore([II)I"

achates_tv_words _root_.Ir.doc "review.BoolStore#dupStore([II)I"

achates_tv_activation_root _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I"

achates_tv_active_leaf "active:review.BoolStore#paramAssign([I[I)I:0" ["review.BoolStore#paramAssign([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0") "review.BoolStore#paramAssign([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I" (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I" (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0") "review.BoolStore#paramAssign([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#paramAssign([I[I)I:0") "review.BoolStore#paramAssign([I[I)I"

achates_tv_words _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.BoolStore#shortWide([SI)I"

achates_tv_active_leaf "active:review.BoolStore#shortWide([SI)I:0" ["review.BoolStore#shortWide([SI)I"]

achates_tv_order_key (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0") "review.BoolStore#shortWide([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.BoolStore#shortWide([SI)I") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.BoolStore#shortWide([SI)I" (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.BoolStore#shortWide([SI)I" (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_reads _root_.Ir.doc "review.BoolStore#shortWide([SI)I"

achates_tv_empty_reads _root_.Ir.doc "review.BoolStore#shortWide([SI)I"

achates_tv_route_record _root_.Ir.doc "review.BoolStore#shortWide([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0") "review.BoolStore#shortWide([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#shortWide([SI)I:0") "review.BoolStore#shortWide([SI)I"

achates_tv_words _root_.Ir.doc "review.BoolStore#shortWide([SI)I"

achates_tv_activation_root _root_.Ir.doc "review.BoolStore#voidWrite([II)V"

achates_tv_active_leaf "active:review.BoolStore#voidWrite([II)V:0" ["review.BoolStore#voidWrite([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0") "review.BoolStore#voidWrite([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.BoolStore#voidWrite([II)V") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.BoolStore#voidWrite([II)V" (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.BoolStore#voidWrite([II)V" (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_reads _root_.Ir.doc "review.BoolStore#voidWrite([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.BoolStore#voidWrite([II)V"

achates_tv_route_record _root_.Ir.doc "review.BoolStore#voidWrite([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0") "review.BoolStore#voidWrite([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.BoolStore#voidWrite([II)V:0") "review.BoolStore#voidWrite([II)V"

achates_tv_words _root_.Ir.doc "review.BoolStore#voidWrite([II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I" _root_.review.BoolStore.boolTwo

achates_tv_scalar_entry _root_.Ir.doc "review.BoolStore#byteWide([BI)I" _root_.review.BoolStore.byteWide

achates_tv_scalar_entry _root_.Ir.doc "review.BoolStore#charNeg([CI)I" _root_.review.BoolStore.charNeg

achates_tv_scalar_entry _root_.Ir.doc "review.BoolStore#dupStore([II)I" _root_.review.BoolStore.dupStore

achates_tv_scalar_entry _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I" _root_.review.BoolStore.paramAssign

achates_tv_scalar_entry _root_.Ir.doc "review.BoolStore#shortWide([SI)I" _root_.review.BoolStore.shortWide

achates_tv_scalar_entry _root_.Ir.doc "review.BoolStore#voidWrite([II)V" _root_.review.BoolStore.voidWrite

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#boolTwo([ZI)I" _root_.review.BoolStore.boolTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#boolTwo([ZI)I" _root_.review.BoolStore.boolTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review.BoolStore#boolTwo([ZI)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.BoolStore.boolTwo.tv : _root_.Sem.tv _root_.Ir.doc "review.BoolStore#boolTwo([ZI)I" _root_.review.BoolStore.boolTwo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#byteWide([BI)I" _root_.review.BoolStore.byteWide _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#byteWide([BI)I" _root_.review.BoolStore.byteWide _root_.Sem.Tv.Direction.backward

-- tv-method: "review.BoolStore#byteWide([BI)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.BoolStore.byteWide.tv : _root_.Sem.tv _root_.Ir.doc "review.BoolStore#byteWide([BI)I" _root_.review.BoolStore.byteWide [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#charNeg([CI)I" _root_.review.BoolStore.charNeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#charNeg([CI)I" _root_.review.BoolStore.charNeg _root_.Sem.Tv.Direction.backward

-- tv-method: "review.BoolStore#charNeg([CI)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.BoolStore.charNeg.tv : _root_.Sem.tv _root_.Ir.doc "review.BoolStore#charNeg([CI)I" _root_.review.BoolStore.charNeg [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#dupStore([II)I" _root_.review.BoolStore.dupStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#dupStore([II)I" _root_.review.BoolStore.dupStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.BoolStore#dupStore([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.BoolStore.dupStore.tv : _root_.Sem.tv _root_.Ir.doc "review.BoolStore#dupStore([II)I" _root_.review.BoolStore.dupStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#paramAssign([I[I)I" _root_.review.BoolStore.paramAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#paramAssign([I[I)I" _root_.review.BoolStore.paramAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.BoolStore#paramAssign([I[I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.BoolStore.paramAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.BoolStore#paramAssign([I[I)I" _root_.review.BoolStore.paramAssign [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#shortWide([SI)I" _root_.review.BoolStore.shortWide _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#shortWide([SI)I" _root_.review.BoolStore.shortWide _root_.Sem.Tv.Direction.backward

-- tv-method: "review.BoolStore#shortWide([SI)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.arr,written-parameter
-- tv-covered: yes
theorem review.BoolStore.shortWide.tv : _root_.Sem.tv _root_.Ir.doc "review.BoolStore#shortWide([SI)I" _root_.review.BoolStore.shortWide [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#voidWrite([II)V" _root_.review.BoolStore.voidWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.BoolStore#voidWrite([II)V" _root_.review.BoolStore.voidWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.BoolStore#voidWrite([II)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.BoolStore.voidWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.BoolStore#voidWrite([II)V" _root_.review.BoolStore.voidWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
