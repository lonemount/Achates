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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "kotlin.UByte#constructor-impl(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "kotlin.UInt#constructor-impl(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "kotlin.ULong#constructor-impl(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" "kotlin.UByte#constructor-impl(B)B"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" "kotlin.UByte#constructor-impl(B)B"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" "kotlin.UInt#constructor-impl(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" "kotlin.UInt#constructor-impl(I)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0" ["kotlin.UByte#constructor-impl(B)B", "kotlin.UInt#constructor-impl(I)I", "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "kotlin.UByte#constructor-impl(B)B"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") "kotlin.UByte#constructor-impl(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "kotlin.UInt#constructor-impl(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") "kotlin.UInt#constructor-impl(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_route_record _root_.Ir.doc "kotlin.UByte#constructor-impl(B)B"

achates_tv_route_record _root_.Ir.doc "kotlin.UInt#constructor-impl(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") "kotlin.UByte#constructor-impl(B)B"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") "kotlin.UInt#constructor-impl(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addB-YVftJsw(BB)B:0") "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" "kotlin.ULong#constructor-impl(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" "kotlin.ULong#constructor-impl(J)J"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0" ["kotlin.ULong#constructor-impl(J)J", "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "kotlin.ULong#constructor-impl(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") "kotlin.ULong#constructor-impl(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_route_record _root_.Ir.doc "kotlin.ULong#constructor-impl(J)J"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") "kotlin.ULong#constructor-impl(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" "kotlin.UInt#constructor-impl(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" "kotlin.UInt#constructor-impl(I)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0" ["kotlin.UInt#constructor-impl(I)I", "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") "kotlin.UInt#constructor-impl(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") "kotlin.UInt#constructor-impl(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#addU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0" ["spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0") "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0") "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I:0") "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#divideUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#divU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0" ["spec.TvKtUnsignedKt#idB-7apg3OU(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0") "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B" (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B" (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0") "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idB-7apg3OU(B)B:0") "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0" ["spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0") "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0") "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J:0") "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0" ["spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0") "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S" (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S" (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0") "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idS-xj2QHRw(S)S:0") "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0" ["spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0") "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0") "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I:0") "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z:0") "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#compareUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z:0") "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#maxU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0" ["java.lang.Long#remainderUnsigned(JJ)J", "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J:0") "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0" ["java.lang.Integer#remainderUnsigned(II)I", "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#remU-feOb9K0(II)I:0") "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0" ["spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0") "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I" (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0") "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I:0") "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" "kotlin.ULong#constructor-impl(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" "kotlin.ULong#constructor-impl(J)J"

achates_tv_active_leaf "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0" ["kotlin.ULong#constructor-impl(J)J", "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") "kotlin.ULong#constructor-impl(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_route_record _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") "kotlin.ULong#constructor-impl(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J:0") "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_words _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" _root_.spec.TvKtUnsignedKt.«addB-YVftJsw»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«addL-PWzV0Is»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«addU-feOb9K0»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I" _root_.spec.TvKtUnsignedKt.«byteToInt-7apg3OU»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«divL-PWzV0Is»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«divU-feOb9K0»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B" _root_.spec.TvKtUnsignedKt.«idB-7apg3OU»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J" _root_.spec.TvKtUnsignedKt.«idL-VKZWuLQ»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S" _root_.spec.TvKtUnsignedKt.«idS-xj2QHRw»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I" _root_.spec.TvKtUnsignedKt.«idU-WZ4Q5Ns»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" _root_.spec.TvKtUnsignedKt.«ltL-PWzV0Is»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" _root_.spec.TvKtUnsignedKt.«ltU-feOb9K0»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«maxU-feOb9K0»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«remL-PWzV0Is»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«remU-feOb9K0»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I" _root_.spec.TvKtUnsignedKt.«toIntU-WZ4Q5Ns»

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" _root_.spec.TvKtUnsignedKt.«widenU-WZ4Q5Ns»

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" _root_.spec.TvKtUnsignedKt.«addB-YVftJsw» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" _root_.spec.TvKtUnsignedKt.«addB-YVftJsw» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.conv,expr.load,flag.unsigned,op.i2b,op.iadd,op.iand,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«addB-YVftJsw».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B" _root_.spec.TvKtUnsignedKt.«addB-YVftJsw» [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«addL-PWzV0Is» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«addL-PWzV0Is» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J"
-- tv-kinds: call.jdk,expr.binop,expr.load,flag.unsigned,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«addL-PWzV0Is».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«addL-PWzV0Is» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«addU-feOb9K0» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«addU-feOb9K0» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#addU-feOb9K0(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,flag.unsigned,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«addU-feOb9K0».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#addU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«addU-feOb9K0» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,flag.unsigned,op.iand,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«byteToInt-7apg3OU».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I" _root_.spec.TvKtUnsignedKt.«byteToInt-7apg3OU» [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«divL-PWzV0Is» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«divL-PWzV0Is» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J"
-- tv-kinds: call.jdk,expr.load,flag.unsigned,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«divL-PWzV0Is».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«divL-PWzV0Is» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«divU-feOb9K0» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«divU-feOb9K0» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#divU-feOb9K0(II)I"
-- tv-kinds: call.jdk,expr.load,flag.unsigned,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«divU-feOb9K0».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#divU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«divU-feOb9K0» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtUnsignedKt#idB-7apg3OU(B)B"
-- tv-kinds: expr.conv,expr.load,flag.unsigned,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«idB-7apg3OU».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#idB-7apg3OU(B)B" _root_.spec.TvKtUnsignedKt.«idB-7apg3OU» [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J"
-- tv-kinds: expr.load,flag.unsigned,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«idL-VKZWuLQ».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J" _root_.spec.TvKtUnsignedKt.«idL-VKZWuLQ» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S"
-- tv-kinds: expr.conv,expr.load,flag.unsigned,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«idS-xj2QHRw».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S" _root_.spec.TvKtUnsignedKt.«idS-xj2QHRw» [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I"
-- tv-kinds: expr.load,flag.unsigned,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«idU-WZ4Q5Ns».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I" _root_.spec.TvKtUnsignedKt.«idU-WZ4Q5Ns» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" _root_.spec.TvKtUnsignedKt.«ltL-PWzV0Is» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" _root_.spec.TvKtUnsignedKt.«ltL-PWzV0Is» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,flag.unsigned,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«ltL-PWzV0Is».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z" _root_.spec.TvKtUnsignedKt.«ltL-PWzV0Is» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" _root_.spec.TvKtUnsignedKt.«ltU-feOb9K0» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" _root_.spec.TvKtUnsignedKt.«ltU-feOb9K0» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,flag.unsigned,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«ltU-feOb9K0».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z" _root_.spec.TvKtUnsignedKt.«ltU-feOb9K0» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«maxU-feOb9K0» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«maxU-feOb9K0» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,flag.unsigned,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«maxU-feOb9K0».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«maxU-feOb9K0» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«remL-PWzV0Is» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«remL-PWzV0Is» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J"
-- tv-kinds: call.jdk,expr.load,flag.unsigned,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«remL-PWzV0Is».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J" _root_.spec.TvKtUnsignedKt.«remL-PWzV0Is» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«remU-feOb9K0» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«remU-feOb9K0» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#remU-feOb9K0(II)I"
-- tv-kinds: call.jdk,expr.load,flag.unsigned,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«remU-feOb9K0».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#remU-feOb9K0(II)I" _root_.spec.TvKtUnsignedKt.«remU-feOb9K0» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I"
-- tv-kinds: expr.load,flag.unsigned,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«toIntU-WZ4Q5Ns».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I" _root_.spec.TvKtUnsignedKt.«toIntU-WZ4Q5Ns» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" _root_.spec.TvKtUnsignedKt.«widenU-WZ4Q5Ns» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" _root_.spec.TvKtUnsignedKt.«widenU-WZ4Q5Ns» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.conv,expr.load,flag.unsigned,op.i2l,op.land,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.TvKtUnsignedKt.«widenU-WZ4Q5Ns».tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J" _root_.spec.TvKtUnsignedKt.«widenU-WZ4Q5Ns» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
