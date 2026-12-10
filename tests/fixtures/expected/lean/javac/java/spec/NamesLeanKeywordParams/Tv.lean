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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0" ["spec.NamesLeanKeywordParams#atFrom(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0") "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0") "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#atFrom(JJ)J:0") "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#defLet(II)I:0" ["spec.NamesLeanKeywordParams#defLet(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0") "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0") "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#defLet(II)I:0") "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#endFun(II)I:0" ["spec.NamesLeanKeywordParams#endFun(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0") "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0") "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#endFun(II)I:0") "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0" ["spec.NamesLeanKeywordParams#instanceStructure(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0") "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0") "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#instanceStructure(III)I:0") "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0" ["spec.NamesLeanKeywordParams#keywordDivision(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0") "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0") "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivision(II)I:0") "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0" ["spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0") "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0") "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J:0") "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0" ["spec.NamesLeanKeywordParams#keywordLocals(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0") "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0") "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordLocals(JJ)J:0") "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0" ["spec.NamesLeanKeywordParams#keywordRem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0") "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0") "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRem(II)I:0") "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0" ["spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0") "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J" (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0") "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#keywordRemLong(JJ)J:0") "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#matchWith(II)I:0" ["spec.NamesLeanKeywordParams#matchWith(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0") "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0") "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#matchWith(II)I:0") "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0" ["spec.NamesLeanKeywordParams#openTheorem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0") "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0") "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#openTheorem(II)I:0") "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0" ["spec.NamesLeanKeywordParams#typeSortProp(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0") "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0") "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#typeSortProp(III)I:0") "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordParams#whereThen(II)I:0" ["spec.NamesLeanKeywordParams#whereThen(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0") "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0") "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordParams#whereThen(II)I:0") "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J" _root_.spec.NamesLeanKeywordParams.atFrom

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I" _root_.spec.NamesLeanKeywordParams.defLet

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I" _root_.spec.NamesLeanKeywordParams.endFun

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I" _root_.spec.NamesLeanKeywordParams.instanceStructure

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I" _root_.spec.NamesLeanKeywordParams.keywordDivision

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J" _root_.spec.NamesLeanKeywordParams.keywordDivisionLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J" _root_.spec.NamesLeanKeywordParams.keywordLocals

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I" _root_.spec.NamesLeanKeywordParams.keywordRem

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J" _root_.spec.NamesLeanKeywordParams.keywordRemLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I" _root_.spec.NamesLeanKeywordParams.matchWith

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I" _root_.spec.NamesLeanKeywordParams.openTheorem

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I" _root_.spec.NamesLeanKeywordParams.typeSortProp

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I" _root_.spec.NamesLeanKeywordParams.whereThen

-- tv-method: "spec.NamesLeanKeywordParams#atFrom(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.atFrom.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#atFrom(JJ)J" _root_.spec.NamesLeanKeywordParams.atFrom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#defLet(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.defLet.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#defLet(II)I" _root_.spec.NamesLeanKeywordParams.defLet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#endFun(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.endFun.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#endFun(II)I" _root_.spec.NamesLeanKeywordParams.endFun [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#instanceStructure(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.instanceStructure.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#instanceStructure(III)I" _root_.spec.NamesLeanKeywordParams.instanceStructure [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#keywordDivision(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.keywordDivision.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivision(II)I" _root_.spec.NamesLeanKeywordParams.keywordDivision [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.keywordDivisionLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordDivisionLong(JJ)J" _root_.spec.NamesLeanKeywordParams.keywordDivisionLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#keywordLocals(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.keywordLocals.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordLocals(JJ)J" _root_.spec.NamesLeanKeywordParams.keywordLocals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#keywordRem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.keywordRem.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRem(II)I" _root_.spec.NamesLeanKeywordParams.keywordRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.keywordRemLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#keywordRemLong(JJ)J" _root_.spec.NamesLeanKeywordParams.keywordRemLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#matchWith(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.matchWith.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#matchWith(II)I" _root_.spec.NamesLeanKeywordParams.matchWith [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#openTheorem(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.openTheorem.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#openTheorem(II)I" _root_.spec.NamesLeanKeywordParams.openTheorem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#typeSortProp(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.typeSortProp.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#typeSortProp(III)I" _root_.spec.NamesLeanKeywordParams.typeSortProp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordParams#whereThen(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordParams.whereThen.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordParams#whereThen(II)I" _root_.spec.NamesLeanKeywordParams.whereThen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
