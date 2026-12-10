import AchatesProof
import ProofRegression.Models.java.tricky.RecursionGcd.Ir
import ProofRegression.Models.java.tricky.RecursionGcd.Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") 3

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") "tricky.RecursionGcd#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods") "tricky.RecursionGcd#lcm(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "entries")
achates_tv_metadata_visit _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "entries" (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "entries")
achates_tv_metadata _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "entries" (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") "tricky.RecursionGcd#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") "tricky.RecursionGcd#lcm(II)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I"

achates_tv_active_leaf "active:tricky.RecursionGcd#gcd(II)I:0" ["tricky.RecursionGcd#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0") "tricky.RecursionGcd#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I" (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I" (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0") "tricky.RecursionGcd#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcd(II)I:0") "tricky.RecursionGcd#gcd(II)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_activation_edge _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I" "tricky.RecursionGcd#gcd(II)I"

achates_tv_activation_reach _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I" "tricky.RecursionGcd#gcdAbs(II)I" "tricky.RecursionGcd#gcd(II)I"

achates_tv_active_leaf "active:tricky.RecursionGcd#gcdAbs(II)I:0" ["tricky.RecursionGcd#gcd(II)I", "tricky.RecursionGcd#gcdAbs(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") "tricky.RecursionGcd#gcd(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I" (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I" (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") "tricky.RecursionGcd#gcd(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdAbs(II)I:0") "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_active_leaf "active:tricky.RecursionGcd#gcdLong(JJ)J:0" ["tricky.RecursionGcd#gcdLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0") "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J" (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J" (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0") "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#gcdLong(JJ)J:0") "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_words _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I"

achates_tv_activation_edge _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I" "tricky.RecursionGcd#gcd(II)I"

achates_tv_activation_reach _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I" "tricky.RecursionGcd#lcm(II)I" "tricky.RecursionGcd#gcd(II)I"

achates_tv_active_leaf "active:tricky.RecursionGcd#lcm(II)I:0" ["tricky.RecursionGcd#gcd(II)I", "tricky.RecursionGcd#lcm(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") "tricky.RecursionGcd#gcd(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") "tricky.RecursionGcd#lcm(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I" (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I" (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") "tricky.RecursionGcd#gcd(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") "tricky.RecursionGcd#lcm(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcd#lcm(II)I:0") "tricky.RecursionGcd#lcm(II)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") _root_.tricky.RecursionGcd.gcd "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") ? _root_.tricky.RecursionGcd.gcd
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") _root_.tricky.RecursionGcd.gcd
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") _root_.tricky.RecursionGcd.gcdLong "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") ? _root_.tricky.RecursionGcd.gcdLong
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") _root_.tricky.RecursionGcd.gcdLong

achates_tv_forward_target (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "#method0") _root_.tricky.RecursionGcd.gcd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "doc") (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "#method2") _root_.tricky.RecursionGcd.gcdLong "scalar"

achates_tv_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "constants")

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I" _root_.tricky.RecursionGcd.gcd

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I" _root_.tricky.RecursionGcd.gcdAbs

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J" _root_.tricky.RecursionGcd.gcdLong

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I" _root_.tricky.RecursionGcd.lcm

-- tv-method: "tricky.RecursionGcd#gcd(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionGcd.gcd.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcd(II)I" _root_.tricky.RecursionGcd.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionGcd#gcdAbs(II)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,expr.unop,op.icmplt,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionGcd.gcdAbs.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdAbs(II)I" _root_.tricky.RecursionGcd.gcdAbs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionGcd#gcdLong(JJ)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.RecursionGcd.gcdLong.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#gcdLong(JJ)J" _root_.tricky.RecursionGcd.gcdLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionGcd#lcm(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.idiv,op.imul,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionGcd.lcm.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.RecursionGcd.Ir.doc "tricky.RecursionGcd#lcm(II)I" _root_.tricky.RecursionGcd.lcm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
