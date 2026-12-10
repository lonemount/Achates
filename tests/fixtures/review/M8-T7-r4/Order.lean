import Lean

-- A harmless error distinguishes elaboration from a source-level refusal.
run_cmd Lean.logError "M8_T7_R4_ORDER: elaborated before the source refusal"
