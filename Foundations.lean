/-!
  # Zero-Axiom Constructive Grounding
-/
universe u
theorem self_identity {α : Type u} (x : α) : x = x := rfl
theorem existence_from_witness {α : Type u} (x : α) : Nonempty α := ⟨x⟩
theorem non_contradiction (P : Prop) : ¬(P ∧ ¬P) := fun ⟨hp, hnp⟩ => hnp hp
theorem coherent_action {P Q R : Prop} (h1 : P → Q) (h2 : Q → R) (hp : P) : R := h2 (h1 hp)
def mutual_recognition {α : Type u} (r : α → α → Prop)
    (refl : ∀ x, r x x) (symm : ∀ {x y}, r x y → r y x)
    (trans : ∀ {x y z}, r x y → r y z → r x z) : Equivalence r :=
  ⟨refl, symm, trans⟩
