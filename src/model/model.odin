package model

import "core:time"

Exercise :: struct {
  id: i64,
  name: string,
  position: i64,
  side: Maybe(string),
}

Workout :: struct {
  id: i64,
  name: string,
  duration: i64,
  exercises: [dynamic]Exercise,
}

Session :: struct {
  sets: [dynamic]Set,
  totals: [dynamic]i32,
  workout: ^Workout,
}

Set :: struct {
  reps: i32,
  exercise: ^Exercise,
  t: time.Time,
}
