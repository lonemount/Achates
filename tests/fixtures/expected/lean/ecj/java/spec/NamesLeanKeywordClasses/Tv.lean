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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Prop#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Type#f(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.def#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.end#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.fun#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.namespace#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.section#f(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Prop#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Type#f(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.def#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.end#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.fun#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.namespace#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.section#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordClasses#plain(I)I:0" ["spec.NamesLeanKeywordClasses#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0") "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0") "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordClasses#plain(I)I:0") "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Prop#f(II)I"

achates_tv_active_leaf "active:spec.Prop#f(II)I:0" ["spec.Prop#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Prop#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Prop#f(II)I:0") "spec.Prop#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Prop#f(II)I") (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Prop#f(II)I:0") (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Prop#f(II)I" (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Prop#f(II)I" (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Prop#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Prop#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Prop#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Prop#f(II)I:0") "spec.Prop#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Prop#f(II)I:0") (achates_tv_active% "active:spec.Prop#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Prop#f(II)I:0") "spec.Prop#f(II)I"

achates_tv_words _root_.Ir.doc "spec.Prop#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Type#f(J)J"

achates_tv_active_leaf "active:spec.Type#f(J)J:0" ["spec.Type#f(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Type#f(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Type#f(J)J:0") "spec.Type#f(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Type#f(J)J") (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Type#f(J)J:0") (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Type#f(J)J" (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Type#f(J)J" (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.Type#f(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Type#f(J)J"

achates_tv_route_record _root_.Ir.doc "spec.Type#f(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Type#f(J)J:0") "spec.Type#f(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Type#f(J)J:0") (achates_tv_active% "active:spec.Type#f(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Type#f(J)J:0") "spec.Type#f(J)J"

achates_tv_words _root_.Ir.doc "spec.Type#f(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.def#f(II)I"

achates_tv_active_leaf "active:spec.def#f(II)I:0" ["spec.def#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.def#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.def#f(II)I:0") "spec.def#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.def#f(II)I") (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.def#f(II)I:0") (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.def#f(II)I" (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.def#f(II)I" (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.def#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.def#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.def#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.def#f(II)I:0") "spec.def#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.def#f(II)I:0") (achates_tv_active% "active:spec.def#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.def#f(II)I:0") "spec.def#f(II)I"

achates_tv_words _root_.Ir.doc "spec.def#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.end#f(I)I"

achates_tv_active_leaf "active:spec.end#f(I)I:0" ["spec.end#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.end#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.end#f(I)I:0") "spec.end#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.end#f(I)I") (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.end#f(I)I:0") (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.end#f(I)I" (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.end#f(I)I" (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.end#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.end#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.end#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.end#f(I)I:0") "spec.end#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.end#f(I)I:0") (achates_tv_active% "active:spec.end#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.end#f(I)I:0") "spec.end#f(I)I"

achates_tv_words _root_.Ir.doc "spec.end#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.fun#f(I)I"

achates_tv_active_leaf "active:spec.fun#f(I)I:0" ["spec.fun#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.fun#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.fun#f(I)I:0") "spec.fun#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.fun#f(I)I") (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.fun#f(I)I:0") (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.fun#f(I)I" (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.fun#f(I)I" (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.fun#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.fun#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.fun#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.fun#f(I)I:0") "spec.fun#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.fun#f(I)I:0") (achates_tv_active% "active:spec.fun#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.fun#f(I)I:0") "spec.fun#f(I)I"

achates_tv_words _root_.Ir.doc "spec.fun#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.namespace#f(I)I"

achates_tv_active_leaf "active:spec.namespace#f(I)I:0" ["spec.namespace#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.namespace#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.namespace#f(I)I:0") "spec.namespace#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.namespace#f(I)I") (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.namespace#f(I)I:0") (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.namespace#f(I)I" (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.namespace#f(I)I" (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.namespace#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.namespace#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.namespace#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.namespace#f(I)I:0") "spec.namespace#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.namespace#f(I)I:0") (achates_tv_active% "active:spec.namespace#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.namespace#f(I)I:0") "spec.namespace#f(I)I"

achates_tv_words _root_.Ir.doc "spec.namespace#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.section#f(II)I"

achates_tv_active_leaf "active:spec.section#f(II)I:0" ["spec.section#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.section#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.section#f(II)I:0") "spec.section#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.section#f(II)I") (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.section#f(II)I:0") (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.section#f(II)I" (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.section#f(II)I" (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.section#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.section#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.section#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.section#f(II)I:0") "spec.section#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.section#f(II)I:0") (achates_tv_active% "active:spec.section#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.section#f(II)I:0") "spec.section#f(II)I"

achates_tv_words _root_.Ir.doc "spec.section#f(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I" _root_.spec.NamesLeanKeywordClasses.plain

achates_tv_scalar_entry _root_.Ir.doc "spec.Prop#f(II)I" _root_.spec.«Prop».f

achates_tv_scalar_entry _root_.Ir.doc "spec.Type#f(J)J" _root_.spec.«Type».f

achates_tv_scalar_entry _root_.Ir.doc "spec.def#f(II)I" _root_.spec.«def».f

achates_tv_scalar_entry _root_.Ir.doc "spec.end#f(I)I" _root_.spec.«end».f

achates_tv_scalar_entry _root_.Ir.doc "spec.fun#f(I)I" _root_.spec.«fun».f

achates_tv_scalar_entry _root_.Ir.doc "spec.namespace#f(I)I" _root_.spec.«namespace».f

achates_tv_scalar_entry _root_.Ir.doc "spec.section#f(II)I" _root_.spec.«section».f

-- tv-method: "spec.NamesLeanKeywordClasses#plain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordClasses.plain.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordClasses#plain(I)I" _root_.spec.NamesLeanKeywordClasses.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Prop#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.«Prop».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.Prop#f(II)I" _root_.spec.«Prop».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Type#f(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.«Type».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.Type#f(J)J" _root_.spec.«Type».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.def#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.«def».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.def#f(II)I" _root_.spec.«def».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.end#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«end».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.end#f(I)I" _root_.spec.«end».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.fun#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«fun».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.fun#f(I)I" _root_.spec.«fun».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.namespace#f(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«namespace».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.namespace#f(I)I" _root_.spec.«namespace».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.section#f(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.«section».f.tv : _root_.Sem.tv _root_.Ir.doc "spec.section#f(II)I" _root_.spec.«section».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
