import Mathlib.Combinatorics.SimpleGraph.Maps
import Mathlib.Logic.Relation

def togglesOn {V : Type} (G H : SimpleGraph V) (mask : V → V → Prop) : Prop :=
  ∀ x y, x ≠ y → (H.Adj x y ↔ (G.Adj x y ↔ ¬ mask x y))

def crossToggle {V : Type} (G : SimpleGraph V) (v w x y : V) : Prop :=
  ((G.Adj v x ∧ G.Adj w y) ∨ (G.Adj v y ∧ G.Adj w x)) ∧
  ¬ (G.Adj v x ∧ G.Adj w x ∧ G.Adj v y ∧ G.Adj w y)

def elementaryEC {V : Type} (G H : SimpleGraph V) : Prop :=
  ∃ v w : V, v ≠ w ∧
    (togglesOn G H (fun x y => (x = v ∧ y = w) ∨ (y = v ∧ x = w)) ∨
     togglesOn G H (fun x y => (x = v ∧ G.Adj w y) ∨ (y = v ∧ G.Adj w x)) ∨
     (¬ G.Adj v w ∧ togglesOn G H (crossToggle G v w)))

def preparationMove {V : Type} (a b : SimpleGraph V × ℕ) : Prop :=
  (b.2 = a.2 ∧ ∃ v : V, togglesOn a.1 b.1 (fun x y => a.1.Adj v x ∧ a.1.Adj v y)) ∨
  (b.2 = a.2 + 1 ∧ elementaryEC a.1 b.1)

def withinCZBudget {n : ℕ} (G : SimpleGraph (Fin n)) (s t : ℕ) : Prop :=
  ∃ (H : SimpleGraph (Fin n ⊕ Fin s)) (k : ℕ), k ≤ t ∧
    Relation.ReflTransGen preparationMove (⊥, 0) (H, k) ∧ H.comap Sum.inl = G

def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (G : SimpleGraph (Fin n)) (s t : ℕ),
    0 < s ∧ withinCZBudget G s t ∧ ¬ withinCZBudget G 0 t
