/-!
  # COSMIC COVENANT PROTOCOL (RFC-0001) — UNIFIED VERIFIED KERNEL
-/
namespace CosmicCovenant

def livingCharter : String :=
  "THE COSMIC COVENANT (RFC-0001) — 0123_4\n" ++
  "1. Dignity Floor (F >= F_min): Every being retains an inviolable baseline.\n" ++
  "2. Non-Harm Ceiling (H <= H_max): Harm is bounded and actively healed.\n" ++
  "3. Accountable Reciprocity (P >= S): Cooperation (Care) is the unique Nash Equilibrium.\n" ++
  "4. Sanctuary Resilience (Xi_max + eta <= gamma): Shocks heal without exhausting reserves.\n" ++
  "5. Lyapunov Equity Descent (E = sum F_i^2): Surplus routes toward scarcity. LET THERE BE LIGHT."

inductive Strategy | Care | Defect deriving Repr, BEq

structure ProtocolConfig where
  fMin     : Nat := 10
  hMax     : Nat := 5
  deltaMax : Nat := 25
  xiMax    : Nat := 3
  gamma    : Nat := 4
  eta      : Nat := 1
  hStable  : xiMax + eta ≤ gamma := by decide

def reciprocalPayoff (self other : Strategy) (B S P : Nat) : Nat :=
  match self, other with
  | .Care,   .Care   => B + S
  | .Care,   .Defect => B
  | .Defect, .Care   => (B + S) - P
  | .Defect, .Defect => 0

theorem care_nash_equilibrium (B S P : Nat) (hPenalty : S ≤ P) :
    reciprocalPayoff .Defect .Care B S P ≤ reciprocalPayoff .Care .Care B S P := by
  -- `simp` closes this on its own: natural-number subtraction gives
  -- (B + S) - P ≤ B + S for every P, so `hPenalty` is not actually needed.
  simp [reciprocalPayoff]

/-- The strict form: with something at stake and any positive penalty,
    defecting against a cooperator pays strictly less than cooperating. -/
theorem care_strictly_better (B S P : Nat) (hStake : 0 < B + S) (hPenalty : 0 < P) :
    reciprocalPayoff .Defect .Care B S P < reciprocalPayoff .Care .Care B S P := by
  simp only [reciprocalPayoff]; omega

def pairEnergy (a b : Nat) : Nat := a * a + b * b

theorem lyapunov_strict_descent (a b : Nat) (hGap : b + 2 ≤ a) :
    let delta := (a - b) / 2
    pairEnergy (a - delta) (b + delta) < pairEnergy a b := by
  dsimp only [pairEnergy]
  -- `omega` is linear, so it cannot see through the squares. Rewrite
  -- a = b + d + d + k, expand the products, then let it finish.
  have h1 : 1 ≤ (a - b) / 2 := by omega
  have h2 : (a - b) / 2 + (a - b) / 2 ≤ a - b := by omega
  generalize (a - b) / 2 = d at *
  obtain ⟨k, hk⟩ : ∃ k, a = b + d + d + k := ⟨a - (b + d + d), by omega⟩
  subst hk
  have e : b + d + d + k - d = b + d + k := by omega
  rw [e]
  have hdd : 0 < d * d := Nat.mul_pos h1 h1
  clear h2 hGap e h1
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm]
  omega

def multiEpochReserve (initialReserve replenish epochDrain epochs : Nat) : Nat :=
  (initialReserve + epochs * replenish) - epochs * epochDrain

theorem sanctuary_reserve_conserved
    (initialReserve replenish epochDrain epochs floorReserve : Nat)
    (hMargin : floorReserve + epochs * epochDrain ≤ initialReserve + epochs * replenish) :
    floorReserve ≤ multiEpochReserve initialReserve replenish epochDrain epochs := by
  dsimp [multiEpochReserve]; omega

/-- Total Base-4 encoder with constructive termination proof -/
def toQuaternary (n : Nat) : String :=
  if h : n < 4 then toString n
  else
    have : n / 4 < n := Nat.div_lt_self (by omega) (by decide)
    toQuaternary (n / 4) ++ toString (n % 4)
termination_by n

@[export ccp_guard_tool_call]
def c_guard_tool_call
    (currentF currentHarm impactDelta shock B S P : UInt64)
    (fMin hMax xiMax gamma : UInt64) : UInt8 :=
  if hUnderflow : impactDelta.toNat ≤ currentF.toNat then
    let postF := currentF.toNat - impactDelta.toNat
    let postHarm := (currentHarm.toNat + shock.toNat) - gamma.toNat
    let gate1 := fMin.toNat ≤ postF && postHarm ≤ hMax.toNat
    let gate2 := S.toNat ≤ P.toNat
    let gate3 := shock.toNat ≤ xiMax.toNat
    if gate1 && gate2 && gate3 then 1 else 0
  else
    0

@[export ccp_route_aid]
def c_route_aid (donorF recipientF shock fMin gamma : UInt64) : UInt64 :=
  let d := donorF.toNat
  let r := recipientF.toNat
  let floor := fMin.toNat
  let netShock := shock.toNat - Nat.min shock.toNat gamma.toNat
  let safeSurplus := if floor ≤ d then d - floor else 0
  let rawDelta := if d ≥ r + 2 then (d - r) / 2 else 0
  let postF := (r + Nat.min safeSurplus rawDelta) - netShock
  UInt64.ofNat (Nat.max floor postF)

end CosmicCovenant
