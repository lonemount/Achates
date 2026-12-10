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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#Prop(J)J:0" ["spec.NamesLeanKeywordMethods#Prop(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0") "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0") "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Prop(J)J:0") "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#Sort(J)J:0" ["spec.NamesLeanKeywordMethods#Sort(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0") "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0") "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Sort(J)J:0") "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#Type(J)J:0" ["spec.NamesLeanKeywordMethods#Type(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0") "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0") "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#Type(J)J:0") "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#at(I)I:0" ["spec.NamesLeanKeywordMethods#at(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0") "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0") "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#at(I)I:0") "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#def(I)I:0" ["spec.NamesLeanKeywordMethods#def(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0") "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0") "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#def(I)I:0") "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#end(I)I:0" ["spec.NamesLeanKeywordMethods#end(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0") "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0") "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#end(I)I:0") "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#from(I)I:0" ["spec.NamesLeanKeywordMethods#from(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0") "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0") "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#from(I)I:0") "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#fun(I)I:0" ["spec.NamesLeanKeywordMethods#fun(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0") "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0") "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#fun(I)I:0") "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#instance(II)I:0" ["spec.NamesLeanKeywordMethods#instance(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0") "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0") "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#instance(II)I:0") "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#let(I)I:0" ["spec.NamesLeanKeywordMethods#let(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0") "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0") "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#let(I)I:0") "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#match(I)I:0" ["spec.NamesLeanKeywordMethods#match(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0") "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0") "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#match(I)I:0") "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#open(I)I:0" ["spec.NamesLeanKeywordMethods#open(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0") "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0") "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#open(I)I:0") "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#show(I)I:0" ["spec.NamesLeanKeywordMethods#show(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0") "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0") "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#show(I)I:0") "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#structure(II)I:0" ["spec.NamesLeanKeywordMethods#structure(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0") "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0") "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#structure(II)I:0") "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#then(I)I:0" ["spec.NamesLeanKeywordMethods#then(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0") "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0") "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#then(I)I:0") "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#theorem(J)J:0" ["spec.NamesLeanKeywordMethods#theorem(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0") "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0") "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#theorem(J)J:0") "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#where(I)I:0" ["spec.NamesLeanKeywordMethods#where(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0") "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0") "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#where(I)I:0") "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_active_leaf "active:spec.NamesLeanKeywordMethods#with(I)I:0" ["spec.NamesLeanKeywordMethods#with(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0") "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I" (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0") "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesLeanKeywordMethods#with(I)I:0") "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J" _root_.spec.NamesLeanKeywordMethods.«Prop»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J" _root_.spec.NamesLeanKeywordMethods.«Sort»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J" _root_.spec.NamesLeanKeywordMethods.«Type»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I" _root_.spec.NamesLeanKeywordMethods.«at»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I" _root_.spec.NamesLeanKeywordMethods.«def»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I" _root_.spec.NamesLeanKeywordMethods.«end»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I" _root_.spec.NamesLeanKeywordMethods.«from»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I" _root_.spec.NamesLeanKeywordMethods.«fun»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I" _root_.spec.NamesLeanKeywordMethods.«instance»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I" _root_.spec.NamesLeanKeywordMethods.«let»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I" _root_.spec.NamesLeanKeywordMethods.«match»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I" _root_.spec.NamesLeanKeywordMethods.«open»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I" _root_.spec.NamesLeanKeywordMethods.«show»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I" _root_.spec.NamesLeanKeywordMethods.«structure»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I" _root_.spec.NamesLeanKeywordMethods.«then»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J" _root_.spec.NamesLeanKeywordMethods.«theorem»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I" _root_.spec.NamesLeanKeywordMethods.«where»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I" _root_.spec.NamesLeanKeywordMethods.«with»

-- tv-method: "spec.NamesLeanKeywordMethods#Prop(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«Prop».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#Prop(J)J" _root_.spec.NamesLeanKeywordMethods.«Prop» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#Sort(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«Sort».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#Sort(J)J" _root_.spec.NamesLeanKeywordMethods.«Sort» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#Type(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«Type».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#Type(J)J" _root_.spec.NamesLeanKeywordMethods.«Type» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#at(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«at».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#at(I)I" _root_.spec.NamesLeanKeywordMethods.«at» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#def(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«def».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#def(I)I" _root_.spec.NamesLeanKeywordMethods.«def» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#end(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«end».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#end(I)I" _root_.spec.NamesLeanKeywordMethods.«end» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#from(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«from».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#from(I)I" _root_.spec.NamesLeanKeywordMethods.«from» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#fun(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«fun».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#fun(I)I" _root_.spec.NamesLeanKeywordMethods.«fun» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#instance(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«instance».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#instance(II)I" _root_.spec.NamesLeanKeywordMethods.«instance» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#let(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«let».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#let(I)I" _root_.spec.NamesLeanKeywordMethods.«let» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#match(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«match».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#match(I)I" _root_.spec.NamesLeanKeywordMethods.«match» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#open(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«open».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#open(I)I" _root_.spec.NamesLeanKeywordMethods.«open» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#show(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«show».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#show(I)I" _root_.spec.NamesLeanKeywordMethods.«show» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#structure(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«structure».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#structure(II)I" _root_.spec.NamesLeanKeywordMethods.«structure» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#then(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«then».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#then(I)I" _root_.spec.NamesLeanKeywordMethods.«then» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#theorem(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«theorem».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#theorem(J)J" _root_.spec.NamesLeanKeywordMethods.«theorem» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#where(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«where».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#where(I)I" _root_.spec.NamesLeanKeywordMethods.«where» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesLeanKeywordMethods#with(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesLeanKeywordMethods.«with».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesLeanKeywordMethods#with(I)I" _root_.spec.NamesLeanKeywordMethods.«with» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
