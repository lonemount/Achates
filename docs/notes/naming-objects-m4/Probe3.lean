import AchatesExec
import FieldOps

structure q.R.«#T» where
  «#rec» : _root_.JInt
  «#mk» : _root_.JInt
  «#casesOn» : _root_.JInt

def q.R.mk (this : _root_.Option _root_.q.R.«#T») : _root_.JResult _root_.JInt := do
  let r ← _root_.Java.getfield this (fun c => c.«#rec»)
  .ok r

def q.R.rec (this : _root_.Option _root_.q.R.«#T») : _root_.JResult _root_.JInt := do
  let r ← _root_.Java.getfield this (fun c => c.«#mk»)
  .ok r

def q.R.casesOn (this : _root_.Option _root_.q.R.«#T») : _root_.JResult _root_.JInt := do
  let r ← _root_.Java.getfield this (fun c => c.«#casesOn»)
  .ok r

def q.R.noConfusion (this : _root_.Option _root_.q.R.«#T») : _root_.JResult _root_.JInt := .ok 1#32

structure q.«E$R».«#T» where

def q.«E$R».«#zero» : _root_.q.«E$R».«#T» := {}
#eval (q.R.mk (some { «#rec» := 1#32, «#mk» := 2#32, «#casesOn» := 3#32 }) |> fun r => match r with | .ok v => v.toInt | _ => 0)
