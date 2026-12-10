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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#back(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#constSwitch()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#countTo()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#cyc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#divArg(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#dropped(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#even(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#fuel(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#helper(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#justSwitch(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#lrec(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#ping(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#pong(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#selCall(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#seven()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#throwsViaConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#useEven(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#viaConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#viaLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#withFuel(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Calls#zeroDiv()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#back(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#constSwitch()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#countTo()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#cyc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#divArg(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#dropped(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#even(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#fuel(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#helper(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#justSwitch(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#lrec(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#ping(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#pong(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#selCall(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#seven()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#throwsViaConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#useEven(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#viaConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#viaLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#withFuel(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Calls#zeroDiv()I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#back(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#back(I)I" "rv.Calls#viaLoop(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#back(I)I" "rv.Calls#back(I)I" "rv.Calls#viaLoop(I)I"

achates_tv_active_leaf "active:rv.Calls#back(I)I:0" ["rv.Calls#back(I)I", "rv.Calls#viaLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#back(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#back(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#back(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#back(I)I:0") "rv.Calls#back(I)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#back(I)I:0") "rv.Calls#viaLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#back(I)I") (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#viaLoop(I)I") (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0") (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#back(I)I" (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#back(I)I" (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#back(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#back(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#back(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#viaLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0") "rv.Calls#back(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0") "rv.Calls#viaLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0") (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0") "rv.Calls#back(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#back(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#constSwitch()I"

achates_tv_active_leaf "active:rv.Calls#constSwitch()I:0" ["rv.Calls#constSwitch()I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#constSwitch()I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#constSwitch()I:0") "rv.Calls#constSwitch()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#constSwitch()I") (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#constSwitch()I:0") (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#constSwitch()I" (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#constSwitch()I" (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#constSwitch()I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#constSwitch()I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#constSwitch()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#constSwitch()I:0") "rv.Calls#constSwitch()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#constSwitch()I:0") (achates_tv_active% "active:rv.Calls#constSwitch()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#constSwitch()I:0") "rv.Calls#constSwitch()I"

achates_tv_words _root_.Ir.doc "rv.Calls#constSwitch()I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#countTo()I"

achates_tv_active_leaf "active:rv.Calls#countTo()I:0" ["rv.Calls#countTo()I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#countTo()I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#countTo()I:0") "rv.Calls#countTo()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#countTo()I") (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#countTo()I:0") (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#countTo()I" (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#countTo()I" (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#countTo()I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#countTo()I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#countTo()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#countTo()I:0") "rv.Calls#countTo()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#countTo()I:0") (achates_tv_active% "active:rv.Calls#countTo()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#countTo()I:0") "rv.Calls#countTo()I"

achates_tv_words _root_.Ir.doc "rv.Calls#countTo()I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#cyc(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#cyc(I)I" "rv.Calls#helper(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#cyc(I)I" "rv.Calls#cyc(I)I" "rv.Calls#helper(I)I"

achates_tv_active_leaf "active:rv.Calls#cyc(I)I:0" ["rv.Calls#cyc(I)I", "rv.Calls#helper(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#cyc(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#cyc(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#cyc(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#cyc(I)I:0") "rv.Calls#cyc(I)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#cyc(I)I:0") "rv.Calls#helper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#cyc(I)I") (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#helper(I)I") (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#cyc(I)I:0") (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#cyc(I)I" (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#cyc(I)I" (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#cyc(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#cyc(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#cyc(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#helper(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#cyc(I)I:0") "rv.Calls#cyc(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#cyc(I)I:0") "rv.Calls#helper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#cyc(I)I:0") (achates_tv_active% "active:rv.Calls#cyc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#cyc(I)I:0") "rv.Calls#cyc(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#cyc(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#divArg(II)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#divArg(II)I" "rv.Calls#helper(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#divArg(II)I" "rv.Calls#divArg(II)I" "rv.Calls#helper(I)I"

achates_tv_active_leaf "active:rv.Calls#divArg(II)I:0" ["rv.Calls#divArg(II)I", "rv.Calls#helper(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#divArg(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#divArg(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#divArg(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#divArg(II)I:0") "rv.Calls#divArg(II)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#divArg(II)I:0") "rv.Calls#helper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#divArg(II)I") (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#helper(I)I") (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#divArg(II)I:0") (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#divArg(II)I" (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#divArg(II)I" (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#divArg(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#divArg(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#divArg(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#divArg(II)I:0") "rv.Calls#divArg(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#divArg(II)I:0") "rv.Calls#helper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#divArg(II)I:0") (achates_tv_active% "active:rv.Calls#divArg(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#divArg(II)I:0") "rv.Calls#divArg(II)I"

achates_tv_words _root_.Ir.doc "rv.Calls#divArg(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#dropped(II)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#dropped(II)I" "rv.Calls#divArg(II)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#dropped(II)I" "rv.Calls#dropped(II)I" "rv.Calls#divArg(II)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#dropped(II)I" "rv.Calls#divArg(II)I" "rv.Calls#helper(I)I"

achates_tv_active_leaf "active:rv.Calls#dropped(II)I:0" ["rv.Calls#divArg(II)I", "rv.Calls#dropped(II)I", "rv.Calls#helper(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#dropped(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#dropped(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:rv.Calls#dropped(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#dropped(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#dropped(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#dropped(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#dropped(II)I:0") "rv.Calls#divArg(II)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#dropped(II)I:0") "rv.Calls#dropped(II)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#dropped(II)I:0") "rv.Calls#helper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#divArg(II)I") (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#dropped(II)I") (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#helper(I)I") (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0") (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#dropped(II)I" (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#dropped(II)I" (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#dropped(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#dropped(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#dropped(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0") "rv.Calls#divArg(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0") "rv.Calls#dropped(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0") "rv.Calls#helper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0") (achates_tv_active% "active:rv.Calls#dropped(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#dropped(II)I:0") "rv.Calls#dropped(II)I"

achates_tv_words _root_.Ir.doc "rv.Calls#dropped(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#even(I)Z"

achates_tv_active_leaf "active:rv.Calls#even(I)Z:0" ["rv.Calls#even(I)Z"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#even(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#even(I)Z:0") "rv.Calls#even(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#even(I)Z") (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#even(I)Z:0") (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#even(I)Z" (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#even(I)Z" (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#even(I)Z"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#even(I)Z"

achates_tv_route_record _root_.Ir.doc "rv.Calls#even(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#even(I)Z:0") "rv.Calls#even(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#even(I)Z:0") (achates_tv_active% "active:rv.Calls#even(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#even(I)Z:0") "rv.Calls#even(I)Z"

achates_tv_words _root_.Ir.doc "rv.Calls#even(I)Z"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#fuel(II)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#fuel(II)I" "rv.Calls#cyc(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#fuel(II)I" "rv.Calls#fuel(II)I" "rv.Calls#cyc(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#fuel(II)I" "rv.Calls#cyc(I)I" "rv.Calls#helper(I)I"

achates_tv_active_leaf "active:rv.Calls#fuel(II)I:0" ["rv.Calls#cyc(I)I", "rv.Calls#fuel(II)I", "rv.Calls#helper(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#fuel(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#fuel(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:rv.Calls#fuel(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#fuel(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#fuel(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#fuel(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#fuel(II)I:0") "rv.Calls#cyc(I)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#fuel(II)I:0") "rv.Calls#fuel(II)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#fuel(II)I:0") "rv.Calls#helper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#cyc(I)I") (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#fuel(II)I") (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#helper(I)I") (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0") (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#fuel(II)I" (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#fuel(II)I" (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#fuel(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#fuel(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#fuel(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0") "rv.Calls#cyc(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0") "rv.Calls#fuel(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0") "rv.Calls#helper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0") (achates_tv_active% "active:rv.Calls#fuel(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#fuel(II)I:0") "rv.Calls#fuel(II)I"

achates_tv_words _root_.Ir.doc "rv.Calls#fuel(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#helper(I)I"

achates_tv_active_leaf "active:rv.Calls#helper(I)I:0" ["rv.Calls#helper(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#helper(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#helper(I)I:0") "rv.Calls#helper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#helper(I)I") (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#helper(I)I:0") (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#helper(I)I" (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#helper(I)I" (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#helper(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#helper(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#helper(I)I:0") "rv.Calls#helper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#helper(I)I:0") (achates_tv_active% "active:rv.Calls#helper(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#helper(I)I:0") "rv.Calls#helper(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#helper(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#justSwitch(I)I"

achates_tv_active_leaf "active:rv.Calls#justSwitch(I)I:0" ["rv.Calls#justSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0") "rv.Calls#justSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#justSwitch(I)I") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#justSwitch(I)I" (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#justSwitch(I)I" (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#justSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#justSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#justSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0") "rv.Calls#justSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#justSwitch(I)I:0") "rv.Calls#justSwitch(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#justSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#lrec(JJ)J"

achates_tv_active_leaf "active:rv.Calls#lrec(JJ)J:0" ["rv.Calls#lrec(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0") "rv.Calls#lrec(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#lrec(JJ)J") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#lrec(JJ)J" (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#lrec(JJ)J" (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#lrec(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#lrec(JJ)J"

achates_tv_route_record _root_.Ir.doc "rv.Calls#lrec(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0") "rv.Calls#lrec(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#lrec(JJ)J:0") "rv.Calls#lrec(JJ)J"

achates_tv_words _root_.Ir.doc "rv.Calls#lrec(JJ)J"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#ping(II)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#ping(II)I" "rv.Calls#pong(II)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#ping(II)I" "rv.Calls#ping(II)I" "rv.Calls#pong(II)I"

achates_tv_active_leaf "active:rv.Calls#ping(II)I:0" ["rv.Calls#ping(II)I", "rv.Calls#pong(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#ping(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#ping(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#ping(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#ping(II)I:0") "rv.Calls#ping(II)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#ping(II)I:0") "rv.Calls#pong(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#ping(II)I") (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#pong(II)I") (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0") (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#ping(II)I" (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#ping(II)I" (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#ping(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#ping(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#ping(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#pong(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0") "rv.Calls#ping(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0") "rv.Calls#pong(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0") (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0") "rv.Calls#ping(II)I"

achates_tv_words _root_.Ir.doc "rv.Calls#ping(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#pong(II)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#pong(II)I" "rv.Calls#ping(II)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#pong(II)I" "rv.Calls#pong(II)I" "rv.Calls#ping(II)I"

achates_tv_activation_included _root_.Ir.doc "rv.Calls#pong(II)I" (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#pong(II)I" (achates_tv_active% "active:rv.Calls#ping(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#pong(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#pong(II)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#ping(II)I:0") "rv.Calls#pong(II)I"

achates_tv_words _root_.Ir.doc "rv.Calls#pong(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#selCall(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#selCall(I)I" "rv.Calls#helper(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#selCall(I)I" "rv.Calls#selCall(I)I" "rv.Calls#helper(I)I"

achates_tv_active_leaf "active:rv.Calls#selCall(I)I:0" ["rv.Calls#helper(I)I", "rv.Calls#selCall(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#selCall(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#selCall(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#selCall(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#selCall(I)I:0") "rv.Calls#helper(I)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#selCall(I)I:0") "rv.Calls#selCall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#helper(I)I") (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#selCall(I)I") (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#selCall(I)I:0") (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#selCall(I)I" (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#selCall(I)I" (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#selCall(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#selCall(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#selCall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#selCall(I)I:0") "rv.Calls#helper(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#selCall(I)I:0") "rv.Calls#selCall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#selCall(I)I:0") (achates_tv_active% "active:rv.Calls#selCall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#selCall(I)I:0") "rv.Calls#selCall(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#selCall(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#seven()I"

achates_tv_active_leaf "active:rv.Calls#seven()I:0" ["rv.Calls#seven()I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#seven()I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#seven()I:0") "rv.Calls#seven()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#seven()I") (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#seven()I:0") (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#seven()I" (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#seven()I" (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#seven()I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#seven()I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#seven()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#seven()I:0") "rv.Calls#seven()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#seven()I:0") (achates_tv_active% "active:rv.Calls#seven()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#seven()I:0") "rv.Calls#seven()I"

achates_tv_words _root_.Ir.doc "rv.Calls#seven()I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#throwsViaConst(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" "rv.Calls#viaConst()I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" "rv.Calls#throwsViaConst(I)I" "rv.Calls#viaConst()I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" "rv.Calls#zeroDiv()I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" "rv.Calls#throwsViaConst(I)I" "rv.Calls#zeroDiv()I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#viaConst()I" "rv.Calls#seven()I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" "rv.Calls#viaConst()I" "rv.Calls#seven()I"

achates_tv_active_leaf "active:rv.Calls#throwsViaConst(I)I:0" ["rv.Calls#seven()I", "rv.Calls#throwsViaConst(I)I", "rv.Calls#viaConst()I", "rv.Calls#zeroDiv()I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#seven()I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#throwsViaConst(I)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#viaConst()I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#zeroDiv()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#seven()I") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#throwsViaConst(I)I") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#viaConst()I") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#zeroDiv()I") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#throwsViaConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#throwsViaConst(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#throwsViaConst(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#viaConst()I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#zeroDiv()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#seven()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#throwsViaConst(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#viaConst()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#zeroDiv()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#throwsViaConst(I)I:0") "rv.Calls#throwsViaConst(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#throwsViaConst(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#useEven(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#useEven(I)I" "rv.Calls#even(I)Z"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#useEven(I)I" "rv.Calls#useEven(I)I" "rv.Calls#even(I)Z"

achates_tv_active_leaf "active:rv.Calls#useEven(I)I:0" ["rv.Calls#even(I)Z", "rv.Calls#useEven(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#useEven(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#useEven(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#useEven(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#useEven(I)I:0") "rv.Calls#even(I)Z"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#useEven(I)I:0") "rv.Calls#useEven(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#even(I)Z") (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#useEven(I)I") (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#useEven(I)I:0") (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#useEven(I)I" (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#useEven(I)I" (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#useEven(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#useEven(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#useEven(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#useEven(I)I:0") "rv.Calls#even(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#useEven(I)I:0") "rv.Calls#useEven(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#useEven(I)I:0") (achates_tv_active% "active:rv.Calls#useEven(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#useEven(I)I:0") "rv.Calls#useEven(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#useEven(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#viaConst()I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#viaConst()I" "rv.Calls#viaConst()I" "rv.Calls#seven()I"

achates_tv_active_leaf "active:rv.Calls#viaConst()I:0" ["rv.Calls#seven()I", "rv.Calls#viaConst()I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#viaConst()I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Calls#viaConst()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Calls#viaConst()I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#viaConst()I:0") "rv.Calls#seven()I"

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#viaConst()I:0") "rv.Calls#viaConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#seven()I") (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#viaConst()I") (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#viaConst()I:0") (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#viaConst()I" (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#viaConst()I" (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#viaConst()I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#viaConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#viaConst()I:0") "rv.Calls#seven()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#viaConst()I:0") "rv.Calls#viaConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#viaConst()I:0") (achates_tv_active% "active:rv.Calls#viaConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#viaConst()I:0") "rv.Calls#viaConst()I"

achates_tv_words _root_.Ir.doc "rv.Calls#viaConst()I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#viaLoop(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Calls#viaLoop(I)I" "rv.Calls#back(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Calls#viaLoop(I)I" "rv.Calls#viaLoop(I)I" "rv.Calls#back(I)I"

achates_tv_activation_included _root_.Ir.doc "rv.Calls#viaLoop(I)I" (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#viaLoop(I)I" (achates_tv_active% "active:rv.Calls#back(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#viaLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#viaLoop(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#back(I)I:0") "rv.Calls#viaLoop(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#viaLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#withFuel(I)I"

achates_tv_active_leaf "active:rv.Calls#withFuel(I)I:0" ["rv.Calls#withFuel(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#withFuel(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#withFuel(I)I:0") "rv.Calls#withFuel(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#withFuel(I)I") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#withFuel(I)I" (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#withFuel(I)I" (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#withFuel(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#withFuel(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Calls#withFuel(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0") "rv.Calls#withFuel(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#withFuel(I)I:0") "rv.Calls#withFuel(I)I"

achates_tv_words _root_.Ir.doc "rv.Calls#withFuel(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Calls#zeroDiv()I"

achates_tv_active_leaf "active:rv.Calls#zeroDiv()I:0" ["rv.Calls#zeroDiv()I"]

achates_tv_order_key (achates_tv_active% "active:rv.Calls#zeroDiv()I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Calls#zeroDiv()I:0") "rv.Calls#zeroDiv()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Calls#zeroDiv()I") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Calls#zeroDiv()I" (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Calls#zeroDiv()I" (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_reads _root_.Ir.doc "rv.Calls#zeroDiv()I"

achates_tv_empty_reads _root_.Ir.doc "rv.Calls#zeroDiv()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0") "rv.Calls#zeroDiv()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Calls#zeroDiv()I:0") "rv.Calls#zeroDiv()I"

achates_tv_words _root_.Ir.doc "rv.Calls#zeroDiv()I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop.loop1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.back "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.viaLoop.loop1 "loop"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.pong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.pong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.pong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.pong "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.pong "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.ping.loop0 "loop"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.useEven.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.countTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Calls.countTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.countTo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.cyc "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Calls.cyc
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.cyc
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.lrec "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Calls.lrec
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.lrec
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.withFuel "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Calls.withFuel
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Calls.withFuel

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.rv.Calls.back "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.rv.Calls.cyc "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.rv.Calls.helper "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method10") _root_.rv.Calls.lrec "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method11") _root_.rv.Calls.ping "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method12") _root_.rv.Calls.pong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method18") _root_.rv.Calls.viaLoop "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method19") _root_.rv.Calls.withFuel "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#back(I)I" _root_.rv.Calls.back

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#constSwitch()I" _root_.rv.Calls.constSwitch

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#countTo()I" _root_.rv.Calls.countTo

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#cyc(I)I" _root_.rv.Calls.cyc

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#divArg(II)I" _root_.rv.Calls.divArg

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#dropped(II)I" _root_.rv.Calls.dropped

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#even(I)Z" _root_.rv.Calls.even

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#fuel(II)I" _root_.rv.Calls.fuel

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#helper(I)I" _root_.rv.Calls.helper

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#justSwitch(I)I" _root_.rv.Calls.justSwitch

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#lrec(JJ)J" _root_.rv.Calls.lrec

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#ping(II)I" _root_.rv.Calls.ping

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#pong(II)I" _root_.rv.Calls.pong

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#selCall(I)I" _root_.rv.Calls.selCall

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#seven()I" _root_.rv.Calls.seven

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" _root_.rv.Calls.throwsViaConst

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#useEven(I)I" _root_.rv.Calls.useEven

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#viaConst()I" _root_.rv.Calls.viaConst

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#viaLoop(I)I" _root_.rv.Calls.viaLoop

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#withFuel(I)I" _root_.rv.Calls.withFuel

achates_tv_scalar_entry _root_.Ir.doc "rv.Calls#zeroDiv()I" _root_.rv.Calls.zeroDiv

-- tv-method: "rv.Calls#back(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.back.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#back(I)I" _root_.rv.Calls.back [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#viaLoop(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.viaLoop.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#viaLoop(I)I" _root_.rv.Calls.viaLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#constSwitch()I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.idiv,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Calls.constSwitch.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#constSwitch()I" _root_.rv.Calls.constSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#countTo()I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.countTo.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#countTo()I" _root_.rv.Calls.countTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#helper(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.helper.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#helper(I)I" _root_.rv.Calls.helper [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#cyc(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.cyc.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#cyc(I)I" _root_.rv.Calls.cyc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#divArg(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.divArg.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#divArg(II)I" _root_.rv.Calls.divArg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#dropped(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.dropped.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#dropped(II)I" _root_.rv.Calls.dropped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#even(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.irem,op.toBool,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem rv.Calls.even.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#even(I)Z" _root_.rv.Calls.even [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#fuel(II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.fuel.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#fuel(II)I" _root_.rv.Calls.fuel [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#justSwitch(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Calls.justSwitch.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#justSwitch(I)I" _root_.rv.Calls.justSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#lrec(JJ)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lcmp,op.lmul,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem rv.Calls.lrec.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#lrec(JJ)J" _root_.rv.Calls.lrec [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#ping(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.ping.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#ping(II)I" _root_.rv.Calls.ping [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#pong(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,op.irem,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.pong.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#pong(II)I" _root_.rv.Calls.pong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#selCall(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Calls.selCall.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#selCall(I)I" _root_.rv.Calls.selCall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#seven()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.seven.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#seven()I" _root_.rv.Calls.seven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#viaConst()I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.viaConst.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#viaConst()I" _root_.rv.Calls.viaConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#zeroDiv()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.zeroDiv.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#zeroDiv()I" _root_.rv.Calls.zeroDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#throwsViaConst(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.throwsViaConst.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#throwsViaConst(I)I" _root_.rv.Calls.throwsViaConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#useEven(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.useEven.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#useEven(I)I" _root_.rv.Calls.useEven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Calls#withFuel(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem rv.Calls.withFuel.tv : _root_.Sem.tv _root_.Ir.doc "rv.Calls#withFuel(I)I" _root_.rv.Calls.withFuel [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
