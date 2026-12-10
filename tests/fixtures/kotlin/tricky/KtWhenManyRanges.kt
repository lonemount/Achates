// achates-fixture
// source: tricky-source
// feature: KtWhenManyRanges
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:when-ranges
// method: bucket26
// method: bucket40
// method: bucketLong30
// method: mixedMany

package tricky

// A `when` with 25 or more range arms. Each arm is two comparisons and a jump, and the arms are tried in order, so the code is
// a chain of 26, 40 or 30 tests; the structure of the function (an `if` inside the `else` of the one before) is deeper than
// the 32 levels that docs/ir-spec.md 3.5 allows in one body, so the structurer cuts the nest. The result of each arm is its
// number, so a wrong arm shows in the answer. The ranges do not overlap; the edge values of `Int` fall into `else`.
fun bucket26(x: Int): Int =
    when (x) {
        in 0..9 -> 1
        in 10..19 -> 2
        in 20..29 -> 3
        in 30..39 -> 4
        in 40..49 -> 5
        in 50..59 -> 6
        in 60..69 -> 7
        in 70..79 -> 8
        in 80..89 -> 9
        in 90..99 -> 10
        in 100..109 -> 11
        in 110..119 -> 12
        in 120..129 -> 13
        in 130..139 -> 14
        in 140..149 -> 15
        in 150..159 -> 16
        in 160..169 -> 17
        in 170..179 -> 18
        in 180..189 -> 19
        in 190..199 -> 20
        in 200..209 -> 21
        in 210..219 -> 22
        in 220..229 -> 23
        in 230..239 -> 24
        in 240..249 -> 25
        in 250..259 -> 26
        else -> 0
    }
fun bucket40(x: Int): Int =
    when (x) {
        in 0..4 -> 1
        in 5..9 -> 2
        in 10..14 -> 3
        in 15..19 -> 4
        in 20..24 -> 5
        in 25..29 -> 6
        in 30..34 -> 7
        in 35..39 -> 8
        in 40..44 -> 9
        in 45..49 -> 10
        in 50..54 -> 11
        in 55..59 -> 12
        in 60..64 -> 13
        in 65..69 -> 14
        in 70..74 -> 15
        in 75..79 -> 16
        in 80..84 -> 17
        in 85..89 -> 18
        in 90..94 -> 19
        in 95..99 -> 20
        in 100..104 -> 21
        in 105..109 -> 22
        in 110..114 -> 23
        in 115..119 -> 24
        in 120..124 -> 25
        in 125..129 -> 26
        in 130..134 -> 27
        in 135..139 -> 28
        in 140..144 -> 29
        in 145..149 -> 30
        in 150..154 -> 31
        in 155..159 -> 32
        in 160..164 -> 33
        in 165..169 -> 34
        in 170..174 -> 35
        in 175..179 -> 36
        in 180..184 -> 37
        in 185..189 -> 38
        in 190..194 -> 39
        in 195..199 -> 40
        else -> 0
    }
fun bucketLong30(x: Long): Int =
    when (x) {
        in 0L..99L -> 1
        in 100L..199L -> 2
        in 200L..299L -> 3
        in 300L..399L -> 4
        in 400L..499L -> 5
        in 500L..599L -> 6
        in 600L..699L -> 7
        in 700L..799L -> 8
        in 800L..899L -> 9
        in 900L..999L -> 10
        in 1000L..1099L -> 11
        in 1100L..1199L -> 12
        in 1200L..1299L -> 13
        in 1300L..1399L -> 14
        in 1400L..1499L -> 15
        in 1500L..1599L -> 16
        in 1600L..1699L -> 17
        in 1700L..1799L -> 18
        in 1800L..1899L -> 19
        in 1900L..1999L -> 20
        in 2000L..2099L -> 21
        in 2100L..2199L -> 22
        in 2200L..2299L -> 23
        in 2300L..2399L -> 24
        in 2400L..2499L -> 25
        in 2500L..2599L -> 26
        in 2600L..2699L -> 27
        in 2700L..2799L -> 28
        in 2800L..2899L -> 29
        in 2900L..2999L -> 30
        else -> 0
    }
// Constants and ranges in one `when`, 28 arms: the constant arms come between the ranges, so the first match is not always a range.
fun mixedMany(x: Int): Int =
    when (x) {
        50 -> -1
        in 0..49 -> 1
        150 -> -2
        in 100..149 -> 2
        250 -> -3
        in 200..249 -> 3
        350 -> -4
        in 300..349 -> 4
        450 -> -5
        in 400..449 -> 5
        550 -> -6
        in 500..549 -> 6
        650 -> -7
        in 600..649 -> 7
        750 -> -8
        in 700..749 -> 8
        850 -> -9
        in 800..849 -> 9
        950 -> -10
        in 900..949 -> 10
        1050 -> -11
        in 1000..1049 -> 11
        1150 -> -12
        in 1100..1149 -> 12
        1250 -> -13
        in 1200..1249 -> 13
        1350 -> -14
        in 1300..1349 -> 14
        else -> 0
    }
