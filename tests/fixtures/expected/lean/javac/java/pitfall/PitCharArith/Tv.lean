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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#average(CC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#diff(CC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#digit(I)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#digitValue(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#hash([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#product(CC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharArith#toUpper(C)C"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#average(CC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#diff(CC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#digit(I)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#digitValue(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#hash([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#product(CC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#toUpper(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#average(CC)I"

achates_tv_active_leaf "active:pitfall.PitCharArith#average(CC)I:0" ["pitfall.PitCharArith#average(CC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0") "pitfall.PitCharArith#average(CC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#average(CC)I") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#average(CC)I" (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#average(CC)I" (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#average(CC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#average(CC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#average(CC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0") "pitfall.PitCharArith#average(CC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#average(CC)I:0") "pitfall.PitCharArith#average(CC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#average(CC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I"

achates_tv_active_leaf "active:pitfall.PitCharArith#diff(CC)I:0" ["pitfall.PitCharArith#diff(CC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0") "pitfall.PitCharArith#diff(CC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I" (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I" (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0") "pitfall.PitCharArith#diff(CC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#diff(CC)I:0") "pitfall.PitCharArith#diff(CC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#digit(I)C"

achates_tv_active_leaf "active:pitfall.PitCharArith#digit(I)C:0" ["pitfall.PitCharArith#digit(I)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0") "pitfall.PitCharArith#digit(I)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#digit(I)C") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#digit(I)C" (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#digit(I)C" (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#digit(I)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#digit(I)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#digit(I)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0") "pitfall.PitCharArith#digit(I)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digit(I)C:0") "pitfall.PitCharArith#digit(I)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#digit(I)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I"

achates_tv_active_leaf "active:pitfall.PitCharArith#digitValue(C)I:0" ["pitfall.PitCharArith#digitValue(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0") "pitfall.PitCharArith#digitValue(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I" (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I" (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0") "pitfall.PitCharArith#digitValue(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#digitValue(C)I:0") "pitfall.PitCharArith#digitValue(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#hash([C)I"

achates_tv_active_leaf "active:pitfall.PitCharArith#hash([C)I:0" ["pitfall.PitCharArith#hash([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0") "pitfall.PitCharArith#hash([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#hash([C)I") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#hash([C)I" (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#hash([C)I" (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#hash([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#hash([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#hash([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0") "pitfall.PitCharArith#hash([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#hash([C)I:0") "pitfall.PitCharArith#hash([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#hash([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_active_leaf "active:pitfall.PitCharArith#minusOneChar(C)C:0" ["pitfall.PitCharArith#minusOneChar(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0") "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C" (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C" (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0") "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneChar(C)C:0") "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_active_leaf "active:pitfall.PitCharArith#minusOneInt(C)I:0" ["pitfall.PitCharArith#minusOneInt(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0") "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I" (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I" (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0") "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#minusOneInt(C)I:0") "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_active_leaf "active:pitfall.PitCharArith#plusOneChar(C)C:0" ["pitfall.PitCharArith#plusOneChar(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0") "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C" (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C" (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0") "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneChar(C)C:0") "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_active_leaf "active:pitfall.PitCharArith#plusOneInt(C)I:0" ["pitfall.PitCharArith#plusOneInt(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0") "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I" (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I" (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0") "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#plusOneInt(C)I:0") "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#product(CC)I"

achates_tv_active_leaf "active:pitfall.PitCharArith#product(CC)I:0" ["pitfall.PitCharArith#product(CC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0") "pitfall.PitCharArith#product(CC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#product(CC)I") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#product(CC)I" (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#product(CC)I" (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#product(CC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#product(CC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#product(CC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0") "pitfall.PitCharArith#product(CC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#product(CC)I:0") "pitfall.PitCharArith#product(CC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#product(CC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_active_leaf "active:pitfall.PitCharArith#sumChars(CC)C:0" ["pitfall.PitCharArith#sumChars(CC)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0") "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C" (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C" (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0") "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#sumChars(CC)C:0") "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C"

achates_tv_active_leaf "active:pitfall.PitCharArith#toUpper(C)C:0" ["pitfall.PitCharArith#toUpper(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0") "pitfall.PitCharArith#toUpper(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C" (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C" (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0") "pitfall.PitCharArith#toUpper(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharArith#toUpper(C)C:0") "pitfall.PitCharArith#toUpper(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharArith.hash.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharArith.hash.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharArith.hash.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#average(CC)I" _root_.pitfall.PitCharArith.average

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I" _root_.pitfall.PitCharArith.diff

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#digit(I)C" _root_.pitfall.PitCharArith.digit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I" _root_.pitfall.PitCharArith.digitValue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#hash([C)I" _root_.pitfall.PitCharArith.hash

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C" _root_.pitfall.PitCharArith.minusOneChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I" _root_.pitfall.PitCharArith.minusOneInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C" _root_.pitfall.PitCharArith.plusOneChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I" _root_.pitfall.PitCharArith.plusOneInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#product(CC)I" _root_.pitfall.PitCharArith.product

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C" _root_.pitfall.PitCharArith.sumChars

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C" _root_.pitfall.PitCharArith.toUpper

-- tv-method: "pitfall.PitCharArith#average(CC)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.idiv,op.ofChar,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.average.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#average(CC)I" _root_.pitfall.PitCharArith.average [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#diff(CC)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.isub,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.diff.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#diff(CC)I" _root_.pitfall.PitCharArith.diff [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#digit(I)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.toChar,place.local,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.digit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#digit(I)C" _root_.pitfall.PitCharArith.digit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#digitValue(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.isub,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.digitValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#digitValue(C)I" _root_.pitfall.PitCharArith.digitValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#hash([C)I" _root_.pitfall.PitCharArith.hash _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharArith#hash([C)I" _root_.pitfall.PitCharArith.hash _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharArith#hash([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharArith.hash.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#hash([C)I" _root_.pitfall.PitCharArith.hash [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#minusOneChar(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.isub,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.minusOneChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#minusOneChar(C)C" _root_.pitfall.PitCharArith.minusOneChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#minusOneInt(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.isub,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.minusOneInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#minusOneInt(C)I" _root_.pitfall.PitCharArith.minusOneInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#plusOneChar(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.plusOneChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#plusOneChar(C)C" _root_.pitfall.PitCharArith.plusOneChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#plusOneInt(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.plusOneInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#plusOneInt(C)I" _root_.pitfall.PitCharArith.plusOneInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#product(CC)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.imul,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.product.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#product(CC)I" _root_.pitfall.PitCharArith.product [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#sumChars(CC)C"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.sumChars.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#sumChars(CC)C" _root_.pitfall.PitCharArith.sumChars [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharArith#toUpper(C)C"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.icmpge,op.icmple,op.isub,op.ofChar,op.toChar,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharArith.toUpper.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharArith#toUpper(C)C" _root_.pitfall.PitCharArith.toUpper [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
