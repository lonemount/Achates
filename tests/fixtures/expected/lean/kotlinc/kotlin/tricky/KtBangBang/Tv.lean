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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Cell"

achates_tv_class_position _root_.Ir.doc "tricky.Cell"

achates_tv_word_vertex _root_.Ir.doc "tricky.Cell"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Cell"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0" ["tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0") "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V" (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V" (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0") "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V:0") "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0" ["tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0") "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0") "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I:0") "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangLen([I)I:0" ["tricky.KtBangBangKt#bangLen([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0") "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0") "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLen([I)I:0") "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangLongElem([JI)J:0" ["tricky.KtBangBangKt#bangLongElem([JI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0") "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J" (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J" (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0") "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangLongElem([JI)J:0") "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangRowLen([[II)I:0" ["tricky.KtBangBangKt#bangRowLen([[II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0") "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0") "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangRowLen([[II)I:0") "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0" ["tricky.KtBangBangKt#bangStoreThenRead([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0") "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0") "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangStoreThenRead([III)I:0") "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangSumLoop([II)I:0" ["tricky.KtBangBangKt#bangSumLoop([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0") "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0") "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangSumLoop([II)I:0") "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_active_leaf "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0" ["tricky.KtBangBangKt#bangTwoParams([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0") "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I" (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0") "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtBangBangKt#bangTwoParams([I[II)I:0") "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_words _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "tricky.Cell"

achates_tv_subclass_index _root_.Ir.doc "tricky.Cell"

achates_tv_class_node_index _root_.Ir.doc "tricky.Cell"

achates_tv_class_last _root_.Ir.doc "tricky.Cell"

achates_tv_tree_root _root_.Ir.doc "tricky.Cell"

achates_tv_class_fields _root_.Ir.doc "tricky.Cell"

achates_tv_class_names _root_.Ir.doc "tricky.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Cell"

achates_tv_variant_selected _root_.Ir.doc "tricky.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Cell"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "tricky.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Cell"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtBangBangKt.bangSumLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtBangBangKt.bangSumLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtBangBangKt.bangSumLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V" _root_.tricky.KtBangBangKt.bangCellSet

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I" _root_.tricky.KtBangBangKt.bangCellValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I" _root_.tricky.KtBangBangKt.bangLen

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J" _root_.tricky.KtBangBangKt.bangLongElem

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I" _root_.tricky.KtBangBangKt.bangRowLen

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I" _root_.tricky.KtBangBangKt.bangStoreThenRead

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I" _root_.tricky.KtBangBangKt.bangSumLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I" _root_.tricky.KtBangBangKt.bangTwoParams

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V" _root_.tricky.KtBangBangKt.bangCellSet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V" _root_.tricky.KtBangBangKt.bangCellSet _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V"
-- tv-kinds: expr.load,flag.nullable,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangCellSet.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangCellSet(Ltricky/Cell;I)V" _root_.tricky.KtBangBangKt.bangCellSet [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I" _root_.tricky.KtBangBangKt.bangCellValue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I" _root_.tricky.KtBangBangKt.bangCellValue _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I"
-- tv-kinds: expr.load,flag.nullable,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangCellValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangCellValue(Ltricky/Cell;)I" _root_.tricky.KtBangBangKt.bangCellValue [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangLen([I)I" _root_.tricky.KtBangBangKt.bangLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangLen([I)I" _root_.tricky.KtBangBangKt.bangLen _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangLen([I)I"
-- tv-kinds: expr.alen,flag.nullable,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangLen.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangLen([I)I" _root_.tricky.KtBangBangKt.bangLen [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangLongElem([JI)J" _root_.tricky.KtBangBangKt.bangLongElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangLongElem([JI)J" _root_.tricky.KtBangBangKt.bangLongElem _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangLongElem([JI)J"
-- tv-kinds: expr.load,flag.nullable,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangLongElem.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangLongElem([JI)J" _root_.tricky.KtBangBangKt.bangLongElem [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangRowLen([[II)I" _root_.tricky.KtBangBangKt.bangRowLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangRowLen([[II)I" _root_.tricky.KtBangBangKt.bangRowLen _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangRowLen([[II)I"
-- tv-kinds: expr.alen,expr.load,flag.nullable,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangRowLen.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangRowLen([[II)I" _root_.tricky.KtBangBangKt.bangRowLen [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangStoreThenRead([III)I" _root_.tricky.KtBangBangKt.bangStoreThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangStoreThenRead([III)I" _root_.tricky.KtBangBangKt.bangStoreThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangStoreThenRead([III)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,flag.nullable,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangStoreThenRead.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangStoreThenRead([III)I" _root_.tricky.KtBangBangKt.bangStoreThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangSumLoop([II)I" _root_.tricky.KtBangBangKt.bangSumLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangSumLoop([II)I" _root_.tricky.KtBangBangKt.bangSumLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangSumLoop([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,flag.nullable,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangSumLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangSumLoop([II)I" _root_.tricky.KtBangBangKt.bangSumLoop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangTwoParams([I[II)I" _root_.tricky.KtBangBangKt.bangTwoParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtBangBangKt#bangTwoParams([I[II)I" _root_.tricky.KtBangBangKt.bangTwoParams _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtBangBangKt#bangTwoParams([I[II)I"
-- tv-kinds: expr.binop,expr.load,flag.nullable,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.KtBangBangKt.bangTwoParams.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtBangBangKt#bangTwoParams([I[II)I" _root_.tricky.KtBangBangKt.bangTwoParams [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
