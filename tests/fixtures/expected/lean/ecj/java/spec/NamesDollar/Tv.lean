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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box$1#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDollar#$start(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDollar#a$b$c(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDollar#end$(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDollar#params(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDollar#plus$one(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDollar$Inner#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box$1#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDollar#$start(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDollar#a$b$c(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDollar#end$(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDollar#params(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDollar#plus$one(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDollar$Inner#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Box$1#f(I)I"

achates_tv_active_leaf "active:spec.Box$1#f(I)I:0" ["spec.Box$1#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Box$1#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box$1#f(I)I:0") "spec.Box$1#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box$1#f(I)I") (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box$1#f(I)I:0") (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box$1#f(I)I" (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box$1#f(I)I" (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Box$1#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Box$1#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Box$1#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box$1#f(I)I:0") "spec.Box$1#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box$1#f(I)I:0") (achates_tv_active% "active:spec.Box$1#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box$1#f(I)I:0") "spec.Box$1#f(I)I"

achates_tv_words _root_.Ir.doc "spec.Box$1#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDollar#$start(I)I"

achates_tv_active_leaf "active:spec.NamesDollar#$start(I)I:0" ["spec.NamesDollar#$start(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0") "spec.NamesDollar#$start(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDollar#$start(I)I") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDollar#$start(I)I" (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDollar#$start(I)I" (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDollar#$start(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDollar#$start(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDollar#$start(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0") "spec.NamesDollar#$start(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#$start(I)I:0") "spec.NamesDollar#$start(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesDollar#$start(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I"

achates_tv_active_leaf "active:spec.NamesDollar#a$b$c(II)I:0" ["spec.NamesDollar#a$b$c(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0") "spec.NamesDollar#a$b$c(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I" (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I" (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0") "spec.NamesDollar#a$b$c(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#a$b$c(II)I:0") "spec.NamesDollar#a$b$c(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDollar#end$(J)J"

achates_tv_active_leaf "active:spec.NamesDollar#end$(J)J:0" ["spec.NamesDollar#end$(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0") "spec.NamesDollar#end$(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDollar#end$(J)J") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDollar#end$(J)J" (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDollar#end$(J)J" (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDollar#end$(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDollar#end$(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesDollar#end$(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0") "spec.NamesDollar#end$(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#end$(J)J:0") "spec.NamesDollar#end$(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesDollar#end$(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDollar#params(II)I"

achates_tv_active_leaf "active:spec.NamesDollar#params(II)I:0" ["spec.NamesDollar#params(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDollar#params(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDollar#params(II)I:0") "spec.NamesDollar#params(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDollar#params(II)I") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDollar#params(II)I" (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDollar#params(II)I" (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDollar#params(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDollar#params(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDollar#params(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0") "spec.NamesDollar#params(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#params(II)I:0") "spec.NamesDollar#params(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDollar#params(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDollar#plus$one(I)I"

achates_tv_active_leaf "active:spec.NamesDollar#plus$one(I)I:0" ["spec.NamesDollar#plus$one(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0") "spec.NamesDollar#plus$one(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDollar#plus$one(I)I") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDollar#plus$one(I)I" (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDollar#plus$one(I)I" (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDollar#plus$one(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDollar#plus$one(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDollar#plus$one(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0") "spec.NamesDollar#plus$one(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar#plus$one(I)I:0") "spec.NamesDollar#plus$one(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesDollar#plus$one(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I"

achates_tv_active_leaf "active:spec.NamesDollar$Inner#f(I)I:0" ["spec.NamesDollar$Inner#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0") "spec.NamesDollar$Inner#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I" (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I" (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0") "spec.NamesDollar$Inner#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner#f(I)I:0") "spec.NamesDollar$Inner#f(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_active_leaf "active:spec.NamesDollar$Inner$Deeper#f(II)I:0" ["spec.NamesDollar$Inner$Deeper#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0") "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I" (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I" (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0") "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDollar$Inner$Deeper#f(II)I:0") "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Box$1#f(I)I" _root_.spec.«Box$1».f

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDollar#$start(I)I" _root_.spec.NamesDollar.«$start»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I" _root_.spec.NamesDollar.«a$b$c»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDollar#end$(J)J" _root_.spec.NamesDollar.«end$»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDollar#params(II)I" _root_.spec.NamesDollar.params

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDollar#plus$one(I)I" _root_.spec.NamesDollar.«plus$one»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I" _root_.spec.«NamesDollar$Inner».f

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I" _root_.spec.«NamesDollar$Inner$Deeper».f

-- tv-method: "spec.Box$1#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«Box$1».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.Box$1#f(I)I" _root_.spec.«Box$1».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDollar#$start(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDollar.«$start».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDollar#$start(I)I" _root_.spec.NamesDollar.«$start» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDollar#a$b$c(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDollar.«a$b$c».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDollar#a$b$c(II)I" _root_.spec.NamesDollar.«a$b$c» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDollar#end$(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesDollar.«end$».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDollar#end$(J)J" _root_.spec.NamesDollar.«end$» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDollar#params(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDollar.params.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDollar#params(II)I" _root_.spec.NamesDollar.params [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDollar#plus$one(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDollar.«plus$one».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDollar#plus$one(I)I" _root_.spec.NamesDollar.«plus$one» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDollar$Inner#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«NamesDollar$Inner».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDollar$Inner#f(I)I" _root_.spec.«NamesDollar$Inner».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDollar$Inner$Deeper#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.«NamesDollar$Inner$Deeper».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDollar$Inner$Deeper#f(II)I" _root_.spec.«NamesDollar$Inner$Deeper».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
