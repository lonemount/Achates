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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#i2l(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#iadd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#idiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#ineg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#irem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#ldiv(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#lrem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Java#quot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesJavaClass#add(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesJavaClass#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesJavaClass#mixed(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesJavaClass#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesJavaClass#widen(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#i2l(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#iadd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#idiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#ineg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#irem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#ldiv(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#lrem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Java#quot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesJavaClass#add(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesJavaClass#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesJavaClass#mixed(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesJavaClass#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesJavaClass#widen(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.Java#i2l(I)J"

achates_tv_active_leaf "active:spec.Java#i2l(I)J:0" ["spec.Java#i2l(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#i2l(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#i2l(I)J:0") "spec.Java#i2l(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#i2l(I)J") (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#i2l(I)J:0") (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#i2l(I)J" (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#i2l(I)J" (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.Java#i2l(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#i2l(I)J"

achates_tv_route_record _root_.Ir.doc "spec.Java#i2l(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#i2l(I)J:0") "spec.Java#i2l(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#i2l(I)J:0") (achates_tv_active% "active:spec.Java#i2l(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#i2l(I)J:0") "spec.Java#i2l(I)J"

achates_tv_words _root_.Ir.doc "spec.Java#i2l(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.Java#iadd(II)I"

achates_tv_active_leaf "active:spec.Java#iadd(II)I:0" ["spec.Java#iadd(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#iadd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#iadd(II)I:0") "spec.Java#iadd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#iadd(II)I") (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#iadd(II)I:0") (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#iadd(II)I" (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#iadd(II)I" (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Java#iadd(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#iadd(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Java#iadd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#iadd(II)I:0") "spec.Java#iadd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#iadd(II)I:0") (achates_tv_active% "active:spec.Java#iadd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#iadd(II)I:0") "spec.Java#iadd(II)I"

achates_tv_words _root_.Ir.doc "spec.Java#iadd(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Java#idiv(II)I"

achates_tv_active_leaf "active:spec.Java#idiv(II)I:0" ["spec.Java#idiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#idiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#idiv(II)I:0") "spec.Java#idiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#idiv(II)I") (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#idiv(II)I:0") (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#idiv(II)I" (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#idiv(II)I" (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Java#idiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#idiv(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Java#idiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#idiv(II)I:0") "spec.Java#idiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#idiv(II)I:0") (achates_tv_active% "active:spec.Java#idiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#idiv(II)I:0") "spec.Java#idiv(II)I"

achates_tv_words _root_.Ir.doc "spec.Java#idiv(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Java#ineg(I)I"

achates_tv_active_leaf "active:spec.Java#ineg(I)I:0" ["spec.Java#ineg(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#ineg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#ineg(I)I:0") "spec.Java#ineg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#ineg(I)I") (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ineg(I)I:0") (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#ineg(I)I" (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#ineg(I)I" (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Java#ineg(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#ineg(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Java#ineg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ineg(I)I:0") "spec.Java#ineg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ineg(I)I:0") (achates_tv_active% "active:spec.Java#ineg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ineg(I)I:0") "spec.Java#ineg(I)I"

achates_tv_words _root_.Ir.doc "spec.Java#ineg(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Java#irem(II)I"

achates_tv_active_leaf "active:spec.Java#irem(II)I:0" ["spec.Java#irem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#irem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#irem(II)I:0") "spec.Java#irem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#irem(II)I") (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#irem(II)I:0") (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#irem(II)I" (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#irem(II)I" (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Java#irem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#irem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Java#irem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#irem(II)I:0") "spec.Java#irem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#irem(II)I:0") (achates_tv_active% "active:spec.Java#irem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#irem(II)I:0") "spec.Java#irem(II)I"

achates_tv_words _root_.Ir.doc "spec.Java#irem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Java#ldiv(JJ)J"

achates_tv_active_leaf "active:spec.Java#ldiv(JJ)J:0" ["spec.Java#ldiv(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0") "spec.Java#ldiv(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#ldiv(JJ)J") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#ldiv(JJ)J" (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#ldiv(JJ)J" (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.Java#ldiv(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#ldiv(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.Java#ldiv(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0") "spec.Java#ldiv(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#ldiv(JJ)J:0") "spec.Java#ldiv(JJ)J"

achates_tv_words _root_.Ir.doc "spec.Java#ldiv(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.Java#lrem(JJ)J"

achates_tv_active_leaf "active:spec.Java#lrem(JJ)J:0" ["spec.Java#lrem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#lrem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#lrem(JJ)J:0") "spec.Java#lrem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#lrem(JJ)J") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#lrem(JJ)J" (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#lrem(JJ)J" (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.Java#lrem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#lrem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.Java#lrem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0") "spec.Java#lrem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#lrem(JJ)J:0") "spec.Java#lrem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.Java#lrem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.Java#quot(II)I"

achates_tv_active_leaf "active:spec.Java#quot(II)I:0" ["spec.Java#quot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Java#quot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Java#quot(II)I:0") "spec.Java#quot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Java#quot(II)I") (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#quot(II)I:0") (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Java#quot(II)I" (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Java#quot(II)I" (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Java#quot(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Java#quot(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Java#quot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#quot(II)I:0") "spec.Java#quot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#quot(II)I:0") (achates_tv_active% "active:spec.Java#quot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Java#quot(II)I:0") "spec.Java#quot(II)I"

achates_tv_words _root_.Ir.doc "spec.Java#quot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesJavaClass#add(II)I"

achates_tv_active_leaf "active:spec.NamesJavaClass#add(II)I:0" ["spec.NamesJavaClass#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0") "spec.NamesJavaClass#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesJavaClass#add(II)I") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesJavaClass#add(II)I" (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesJavaClass#add(II)I" (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesJavaClass#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesJavaClass#add(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesJavaClass#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0") "spec.NamesJavaClass#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#add(II)I:0") "spec.NamesJavaClass#add(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesJavaClass#add(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesJavaClass#div(II)I"

achates_tv_active_leaf "active:spec.NamesJavaClass#div(II)I:0" ["spec.NamesJavaClass#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0") "spec.NamesJavaClass#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesJavaClass#div(II)I") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesJavaClass#div(II)I" (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesJavaClass#div(II)I" (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesJavaClass#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesJavaClass#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesJavaClass#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0") "spec.NamesJavaClass#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#div(II)I:0") "spec.NamesJavaClass#div(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesJavaClass#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesJavaClass#divLong(JJ)J:0" ["spec.NamesJavaClass#divLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0") "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J" (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J" (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0") "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#divLong(JJ)J:0") "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I"

achates_tv_active_leaf "active:spec.NamesJavaClass#mixed(III)I:0" ["spec.NamesJavaClass#mixed(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0") "spec.NamesJavaClass#mixed(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I" (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I" (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0") "spec.NamesJavaClass#mixed(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#mixed(III)I:0") "spec.NamesJavaClass#mixed(III)I"

achates_tv_words _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesJavaClass#rem(II)I"

achates_tv_active_leaf "active:spec.NamesJavaClass#rem(II)I:0" ["spec.NamesJavaClass#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0") "spec.NamesJavaClass#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesJavaClass#rem(II)I") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesJavaClass#rem(II)I" (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesJavaClass#rem(II)I" (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesJavaClass#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesJavaClass#rem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesJavaClass#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0") "spec.NamesJavaClass#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#rem(II)I:0") "spec.NamesJavaClass#rem(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesJavaClass#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesJavaClass#remLong(JJ)J:0" ["spec.NamesJavaClass#remLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0") "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J" (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J" (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0") "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#remLong(JJ)J:0") "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesJavaClass#widen(I)J"

achates_tv_active_leaf "active:spec.NamesJavaClass#widen(I)J:0" ["spec.NamesJavaClass#widen(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0") "spec.NamesJavaClass#widen(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesJavaClass#widen(I)J") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesJavaClass#widen(I)J" (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesJavaClass#widen(I)J" (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesJavaClass#widen(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesJavaClass#widen(I)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesJavaClass#widen(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0") "spec.NamesJavaClass#widen(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesJavaClass#widen(I)J:0") "spec.NamesJavaClass#widen(I)J"

achates_tv_words _root_.Ir.doc "spec.NamesJavaClass#widen(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#i2l(I)J" _root_.spec.Java.i2l

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#iadd(II)I" _root_.spec.Java.iadd

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#idiv(II)I" _root_.spec.Java.idiv

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#ineg(I)I" _root_.spec.Java.ineg

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#irem(II)I" _root_.spec.Java.irem

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#ldiv(JJ)J" _root_.spec.Java.ldiv

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#lrem(JJ)J" _root_.spec.Java.lrem

achates_tv_scalar_entry _root_.Ir.doc "spec.Java#quot(II)I" _root_.spec.Java.quot

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesJavaClass#add(II)I" _root_.spec.NamesJavaClass.add

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesJavaClass#div(II)I" _root_.spec.NamesJavaClass.div

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J" _root_.spec.NamesJavaClass.divLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I" _root_.spec.NamesJavaClass.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesJavaClass#rem(II)I" _root_.spec.NamesJavaClass.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J" _root_.spec.NamesJavaClass.remLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesJavaClass#widen(I)J" _root_.spec.NamesJavaClass.widen

-- tv-method: "spec.Java#i2l(I)J"
-- tv-kinds: expr.const,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.Java.i2l.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#i2l(I)J" _root_.spec.Java.i2l [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Java#iadd(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Java.iadd.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#iadd(II)I" _root_.spec.Java.iadd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Java#idiv(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Java.idiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#idiv(II)I" _root_.spec.Java.idiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Java#ineg(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Java.ineg.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#ineg(I)I" _root_.spec.Java.ineg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Java#irem(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Java.irem.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#irem(II)I" _root_.spec.Java.irem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Java#ldiv(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.Java.ldiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#ldiv(JJ)J" _root_.spec.Java.ldiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Java#lrem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.Java.lrem.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#lrem(JJ)J" _root_.spec.Java.lrem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Java#quot(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.Java.quot.tv : _root_.Sem.tv _root_.Ir.doc "spec.Java#quot(II)I" _root_.spec.Java.quot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesJavaClass#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesJavaClass.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesJavaClass#add(II)I" _root_.spec.NamesJavaClass.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesJavaClass#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesJavaClass.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesJavaClass#div(II)I" _root_.spec.NamesJavaClass.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesJavaClass#divLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesJavaClass.divLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesJavaClass#divLong(JJ)J" _root_.spec.NamesJavaClass.divLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesJavaClass#mixed(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.imul,op.ineg,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesJavaClass.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesJavaClass#mixed(III)I" _root_.spec.NamesJavaClass.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesJavaClass#rem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesJavaClass.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesJavaClass#rem(II)I" _root_.spec.NamesJavaClass.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesJavaClass#remLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesJavaClass.remLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesJavaClass#remLong(JJ)J" _root_.spec.NamesJavaClass.remLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesJavaClass#widen(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesJavaClass.widen.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesJavaClass#widen(I)J" _root_.spec.NamesJavaClass.widen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
