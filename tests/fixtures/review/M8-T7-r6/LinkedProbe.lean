import AchatesProof

-- Review harness input, not a JVM verdict fixture. The only effect is a message.
run_cmd Lean.logInfo "M8_T7_R6_LINK_ELABORATED"
theorem untemplated : True := True.intro
