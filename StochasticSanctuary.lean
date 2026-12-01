import CosmicCovenantProtocol

/-!
  # STOCHASTIC SANCTUARY — MULTI-EPOCH SHOCK RESILIENCE
-/

namespace CosmicCovenant

structure NodeState where
  f    : Nat
  harm : Nat

def stepNode (cfg : ProtocolConfig) (st : NodeState) (shock : Nat) : NodeState :=
  let netShock := shock - Nat.min shock cfg.gamma
  let postF := Nat.max cfg.fMin (st.f - netShock)
  let postHarm := (st.harm + shock) - cfg.gamma
  { f := postF, harm := postHarm }

theorem stepNode_preserves_dignity_floor (cfg : ProtocolConfig) (st : NodeState) (shock : Nat) :
    cfg.fMin ≤ (stepNode cfg st shock).f := by
  dsimp [stepNode]
  exact Nat.le_max_left cfg.fMin (st.f - (shock - Nat.min shock cfg.gamma))

theorem trajectory_preserves_dignity_floor
    (cfg : ProtocolConfig) (st : NodeState) (shocks : List Nat)
    (hInit : cfg.fMin ≤ st.f) :
    cfg.fMin ≤ (shocks.foldl (stepNode cfg) st).f := by
  induction shocks generalizing st with
  | nil => exact hInit
  | cons s rest ih =>
    dsimp [List.foldl]
    apply ih
    exact stepNode_preserves_dignity_floor cfg st s

theorem bounded_shock_zero_loss
    (cfg : ProtocolConfig) (st : NodeState) (shock : Nat)
    (hFloor : cfg.fMin ≤ st.f) (hBounded : shock ≤ cfg.gamma) :
    (stepNode cfg st shock).f = st.f := by
  dsimp [stepNode]
  have hMin : Nat.min shock cfg.gamma = shock := Nat.min_eq_left hBounded
  rw [hMin]
  simp [Nat.sub_self, Nat.max_eq_right hFloor]

theorem bounded_trajectory_lossless
    (cfg : ProtocolConfig) (st : NodeState) (shocks : List Nat)
    (hFloor : cfg.fMin ≤ st.f) (hAllBounded : ∀ s ∈ shocks, s ≤ cfg.gamma) :
    (shocks.foldl (stepNode cfg) st).f = st.f := by
  induction shocks generalizing st with
  | nil => rfl
  | cons s rest ih =>
    dsimp [List.foldl]
    have hs : s ≤ cfg.gamma := hAllBounded s (by simp)
    have hStep : (stepNode cfg st s).f = st.f := bounded_shock_zero_loss cfg st s hFloor hs
    rw [ih (stepNode cfg st s) (by rw [hStep]; exact hFloor)]
    · exact hStep
    · intro x hx
      exact hAllBounded x (by simp [hx])

end CosmicCovenant
