import AchatesProof
import ProofRegression.Models.java.tricky.AlgoGcdIter.Ir
import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 3

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 4

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods") "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "entries")
achates_tv_metadata_visit _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "entries" (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "entries")
achates_tv_metadata _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "entries" (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdIter#gcdBinary(II)I:0" ["tricky.AlgoGcdIter#gcdBinary(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0") "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0") "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdBinary(II)I:0") "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0" ["tricky.AlgoGcdIter#gcdEuclid(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0") "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0") "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclid(II)I:0") "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0" ["tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0") "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0") "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdEuclidLong(JJ)J:0") "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0" ["tricky.AlgoGcdIter#gcdSubtract(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0") "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0") "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#gcdSubtract(II)I:0") "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_activation_edge _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I" "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_activation_reach _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I" "tricky.AlgoGcdIter#lcmSmall(II)I" "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_active_leaf "active:tricky.AlgoGcdIter#lcmSmall(II)I:0" ["tricky.AlgoGcdIter#gcdEuclid(II)I", "tricky.AlgoGcdIter#lcmSmall(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I" (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") "tricky.AlgoGcdIter#gcdEuclid(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoGcdIter#lcmSmall(II)I:0") "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 1
achates_tv_fixed_point (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.join1
achates_tv_packed_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2
achates_tv_packed_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.join1
achates_tv_helper_scope (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop2 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") ? _root_.tricky.AlgoGcdIter.gcdBinary.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") ? _root_.tricky.AlgoGcdIter.gcdBinary.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdBinary.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdEuclid.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") ? _root_.tricky.AlgoGcdIter.gcdEuclid.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdEuclid.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdEuclidLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") ? _root_.tricky.AlgoGcdIter.gcdEuclidLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdEuclidLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdSubtract.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") ? _root_.tricky.AlgoGcdIter.gcdSubtract.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "doc") _root_.tricky.AlgoGcdIter.gcdSubtract.loop0

achates_tv_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "constants")

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I" _root_.tricky.AlgoGcdIter.gcdBinary

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I" _root_.tricky.AlgoGcdIter.gcdEuclid

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J" _root_.tricky.AlgoGcdIter.gcdEuclidLong

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I" _root_.tricky.AlgoGcdIter.gcdSubtract

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I" _root_.tricky.AlgoGcdIter.lcmSmall

-- tv-method: "tricky.AlgoGcdIter#gcdBinary(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpgt,op.icmpne,op.ior,op.ishl,op.ishr,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdIter.gcdBinary.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdBinary(II)I" _root_.tricky.AlgoGcdIter.gcdBinary [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdIter#gcdEuclid(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdIter.gcdEuclid.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I" _root_.tricky.AlgoGcdIter.gcdEuclid [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoGcdIter.gcdEuclidLong.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J" _root_.tricky.AlgoGcdIter.gcdEuclidLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdIter#gcdSubtract(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.load,op.icmpeq,op.icmple,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdIter.gcdSubtract.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#gcdSubtract(II)I" _root_.tricky.AlgoGcdIter.gcdSubtract [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoGcdIter#lcmSmall(II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.idiv,op.imul,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoGcdIter.lcmSmall.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoGcdIter.Ir.doc "tricky.AlgoGcdIter#lcmSmall(II)I" _root_.tricky.AlgoGcdIter.lcmSmall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
