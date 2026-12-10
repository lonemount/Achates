import AchatesExec.Sem

/-! Executable tests of IR §9's projection, including its optional semantic members. -/
namespace SemTest.Canonical
open Sem Sem.Ir

def sample : Doc := { methods := [.lifted {
  id := "p.A#f()I"
  ret := { ty := .I }
  body := [.ret (some (.const .I "7"))]
}] }

def expected : String := "{\n  \"schema\": \"achates-ir/0.1\",\n  \"methods\": [\n    {\n      \"id\": \"p.A#f()I\",\n      \"params\": [],\n      \"ret\": {\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\n      \"locals\": [],\n      \"body\": [\n        {\"k\":\"return\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"7\"}}\n      ]\n    }\n  ]\n}\n"

#eval show IO Unit from do
  unless canonical sample == expected do throw (IO.userError (canonical sample))
  unless Sem.Ir.Canonical.quote "\"\\\n\t\u0000é😀" == "\"\\\"\\\\\\u000a\\u0009\\u0000é😀\"" do
    throw (IO.userError "IR string escaping")
  let render := Sem.Ir.Canonical.render 0
  let narrow := render (Sem.Ir.Canonical.stmt (.assign "y" (.load (.local "x")) true))
  unless narrow == "{\"k\":\"assign\",\"local\":\"y\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}},\"narrow\":true}" do
    throw (IO.userError narrow)
  let marker := render (Sem.Ir.Canonical.param { name := "m", ty := .cls "java.lang.Object", kind := .marker })
  unless marker == "{\"name\":\"m\",\"type\":\"Ljava/lang/Object;\",\"nullable\":false,\"unsigned\":false,\"kind\":\"marker\"}" do
    throw (IO.userError marker)
  let constant := render (Sem.Ir.Canonical.constant (.array "p.A" "M" (.arr (.arr .I)) 1
    [⟨0, .arr .I, [.scalar "-1"]⟩, ⟨1, .arr (.arr .I), [.ref 0]⟩]))
  unless constant == "{\"class\":\"p.A\",\"name\":\"M\",\"type\":\"[[I\",\"root\":1,\"arrays\":[{\"id\":0,\"type\":\"[I\",\"elements\":[\"-1\"]},{\"id\":1,\"type\":\"[[I\",\"elements\":[0]}]}" do
    throw (IO.userError constant)
  IO.println "SemTest.Canonical: ok"
end SemTest.Canonical
