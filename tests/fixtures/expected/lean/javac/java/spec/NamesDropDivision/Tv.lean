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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropRem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropRem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropByConstant(I)I:0" ["spec.NamesDropDivision#dropByConstant(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0") "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I" (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I" (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0") "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropByConstant(I)I:0") "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0" ["spec.NamesDropDivision#dropDivisionInExpression(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0") "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0") "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropDivisionInExpression(II)I:0") "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropLocal(II)I:0" ["spec.NamesDropDivision#dropLocal(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0") "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0") "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocal(II)I:0") "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0" ["spec.NamesDropDivision#dropLocalLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0") "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0") "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropLocalLong(JJ)J:0") "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropRem(II)I:0" ["spec.NamesDropDivision#dropRem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0") "spec.NamesDropDivision#dropRem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0") "spec.NamesDropDivision#dropRem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRem(II)I:0") "spec.NamesDropDivision#dropRem(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropRemLong(JJ)J:0" ["spec.NamesDropDivision#dropRemLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0") "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0") "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropRemLong(JJ)J:0") "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropThenUse(II)I:0" ["spec.NamesDropDivision#dropThenUse(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0") "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I" (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0") "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropThenUse(II)I:0") "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_active_leaf "active:spec.NamesDropDivision#dropTwice(III)I:0" ["spec.NamesDropDivision#dropTwice(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0") "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I" (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I" (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0") "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivision#dropTwice(III)I:0") "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I" _root_.spec.NamesDropDivision.dropByConstant

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I" _root_.spec.NamesDropDivision.dropDivisionInExpression

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I" _root_.spec.NamesDropDivision.dropLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J" _root_.spec.NamesDropDivision.dropLocalLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I" _root_.spec.NamesDropDivision.dropRem

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J" _root_.spec.NamesDropDivision.dropRemLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I" _root_.spec.NamesDropDivision.dropThenUse

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I" _root_.spec.NamesDropDivision.dropTwice

-- tv-method: "spec.NamesDropDivision#dropByConstant(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivision.dropByConstant.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropByConstant(I)I" _root_.spec.NamesDropDivision.dropByConstant [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivision#dropDivisionInExpression(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.imul,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivision.dropDivisionInExpression.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropDivisionInExpression(II)I" _root_.spec.NamesDropDivision.dropDivisionInExpression [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivision#dropLocal(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivision.dropLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropLocal(II)I" _root_.spec.NamesDropDivision.dropLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivision#dropLocalLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesDropDivision.dropLocalLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropLocalLong(JJ)J" _root_.spec.NamesDropDivision.dropLocalLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivision#dropRem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivision.dropRem.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropRem(II)I" _root_.spec.NamesDropDivision.dropRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivision#dropRemLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesDropDivision.dropRemLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropRemLong(JJ)J" _root_.spec.NamesDropDivision.dropRemLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivision#dropThenUse(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivision.dropThenUse.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropThenUse(II)I" _root_.spec.NamesDropDivision.dropThenUse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivision#dropTwice(III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivision.dropTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivision#dropTwice(III)I" _root_.spec.NamesDropDivision.dropTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
