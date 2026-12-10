-- trureturing-ref: afdc9ccd278f7cfd67a5a18f18b44399e9dfad2c
import Target
import D5.S1.Dynamics.Recurrence.VasilyevCyclesAndDivergence

theorem wishpool_solution : wishpool_target_prop := by
  have h73 :=
    D5.S1.Dynamics.Recurrence.VasilyevCyclesAndDivergence.vasilyev_question73
  unfold D5.S1.Dynamics.Recurrence.VasilyevCyclesAndDivergence.Question73 at h73
  obtain ⟨S, hS, h₁, h₂⟩ := h73
  refine ⟨S, hS, ⟨1, Nat.one_pos, ?_⟩, ?_⟩
  · first | exact h₁ | exact h₂
  · first
    | exact h₂
    | exact h₁
    | refine h₂.mono ?_
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨x, ⟨hx.2, hx.1⟩, rfl⟩
    | refine h₁.mono ?_
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨x, ⟨hx.2, hx.1⟩, rfl⟩
