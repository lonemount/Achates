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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnderscore#a__b(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnderscore#locals(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnderscore#params(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnderscore#trailing(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnderscore#trailing_(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec._1#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec._C#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.__#f(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnderscore#a__b(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnderscore#locals(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnderscore#params(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnderscore#trailing(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnderscore#trailing_(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec._1#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec._C#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.__#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I"

achates_tv_active_leaf "active:spec.NamesUnderscore#a__b(I)I:0" ["spec.NamesUnderscore#a__b(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0") "spec.NamesUnderscore#a__b(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I" (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I" (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0") "spec.NamesUnderscore#a__b(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#a__b(I)I:0") "spec.NamesUnderscore#a__b(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J"

achates_tv_active_leaf "active:spec.NamesUnderscore#locals(JJ)J:0" ["spec.NamesUnderscore#locals(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0") "spec.NamesUnderscore#locals(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J" (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J" (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0") "spec.NamesUnderscore#locals(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#locals(JJ)J:0") "spec.NamesUnderscore#locals(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnderscore#params(III)I"

achates_tv_active_leaf "active:spec.NamesUnderscore#params(III)I:0" ["spec.NamesUnderscore#params(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0") "spec.NamesUnderscore#params(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnderscore#params(III)I") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnderscore#params(III)I" (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnderscore#params(III)I" (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnderscore#params(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnderscore#params(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnderscore#params(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0") "spec.NamesUnderscore#params(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#params(III)I:0") "spec.NamesUnderscore#params(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnderscore#params(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I"

achates_tv_active_leaf "active:spec.NamesUnderscore#trailing(I)I:0" ["spec.NamesUnderscore#trailing(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0") "spec.NamesUnderscore#trailing(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I" (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I" (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0") "spec.NamesUnderscore#trailing(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing(I)I:0") "spec.NamesUnderscore#trailing(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I"

achates_tv_active_leaf "active:spec.NamesUnderscore#trailing_(II)I:0" ["spec.NamesUnderscore#trailing_(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0") "spec.NamesUnderscore#trailing_(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I" (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I" (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0") "spec.NamesUnderscore#trailing_(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnderscore#trailing_(II)I:0") "spec.NamesUnderscore#trailing_(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I"

achates_tv_activation_root _root_.Ir.doc "spec._1#f(I)I"

achates_tv_active_leaf "active:spec._1#f(I)I:0" ["spec._1#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec._1#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec._1#f(I)I:0") "spec._1#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec._1#f(I)I") (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._1#f(I)I:0") (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec._1#f(I)I" (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec._1#f(I)I" (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec._1#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec._1#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec._1#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._1#f(I)I:0") "spec._1#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._1#f(I)I:0") (achates_tv_active% "active:spec._1#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._1#f(I)I:0") "spec._1#f(I)I"

achates_tv_words _root_.Ir.doc "spec._1#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec._C#f(I)I"

achates_tv_active_leaf "active:spec._C#f(I)I:0" ["spec._C#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec._C#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec._C#f(I)I:0") "spec._C#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec._C#f(I)I") (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._C#f(I)I:0") (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec._C#f(I)I" (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec._C#f(I)I" (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec._C#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec._C#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec._C#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._C#f(I)I:0") "spec._C#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._C#f(I)I:0") (achates_tv_active% "active:spec._C#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec._C#f(I)I:0") "spec._C#f(I)I"

achates_tv_words _root_.Ir.doc "spec._C#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.__#f(II)I"

achates_tv_active_leaf "active:spec.__#f(II)I:0" ["spec.__#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.__#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.__#f(II)I:0") "spec.__#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.__#f(II)I") (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.__#f(II)I:0") (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.__#f(II)I" (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.__#f(II)I" (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.__#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.__#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.__#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.__#f(II)I:0") "spec.__#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.__#f(II)I:0") (achates_tv_active% "active:spec.__#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.__#f(II)I:0") "spec.__#f(II)I"

achates_tv_words _root_.Ir.doc "spec.__#f(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I" _root_.spec.NamesUnderscore.a__b

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J" _root_.spec.NamesUnderscore.locals

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnderscore#params(III)I" _root_.spec.NamesUnderscore.params

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I" _root_.spec.NamesUnderscore.trailing

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I" _root_.spec.NamesUnderscore.trailing_

achates_tv_scalar_entry _root_.Ir.doc "spec._1#f(I)I" _root_.spec.«_1».f

achates_tv_scalar_entry _root_.Ir.doc "spec._C#f(I)I" _root_.spec.«_C».f

achates_tv_scalar_entry _root_.Ir.doc "spec.__#f(II)I" _root_.spec.«__».f

-- tv-method: "spec.NamesUnderscore#a__b(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUnderscore.a__b.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnderscore#a__b(I)I" _root_.spec.NamesUnderscore.a__b [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesUnderscore#locals(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesUnderscore.locals.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnderscore#locals(JJ)J" _root_.spec.NamesUnderscore.locals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesUnderscore#params(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUnderscore.params.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnderscore#params(III)I" _root_.spec.NamesUnderscore.params [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesUnderscore#trailing(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUnderscore.trailing.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnderscore#trailing(I)I" _root_.spec.NamesUnderscore.trailing [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesUnderscore#trailing_(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUnderscore.trailing_.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnderscore#trailing_(II)I" _root_.spec.NamesUnderscore.trailing_ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec._1#f(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«_1».f.tv : _root_.Sem.tv _root_.Ir.doc "spec._1#f(I)I" _root_.spec.«_1».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec._C#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«_C».f.tv : _root_.Sem.tv _root_.Ir.doc "spec._C#f(I)I" _root_.spec.«_C».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.__#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.«__».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.__#f(II)I" _root_.spec.«__».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
