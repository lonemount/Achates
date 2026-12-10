import Lake
open Lake DSL

-- Configuration-order probe: its sole effect is a build error, never file/process IO.
run_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"
package Achates
