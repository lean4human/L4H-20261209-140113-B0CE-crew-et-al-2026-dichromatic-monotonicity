import Mathlib

open Classical

/-- The induced digraph on the set has no directed cycle of positive length. -/
def CrewDichromaticMonotonicity.AcyclicOn {V : Type*} (D : Digraph V)
    (s : Set V) : Prop :=
  ∀ (k : ℕ) (v : Fin (k + 1) → V), Function.Injective v → (∀ i, v i ∈ s) →
    ¬ (∀ i, D.Adj (v i) (v (i + 1)))

/-- A map to palette names whose fibres all induce acyclic digraphs. -/
def CrewDichromaticMonotonicity.Colouring {V : Type*} (D : Digraph V) (α : Type*) :=
  {f : V → α // ∀ a, CrewDichromaticMonotonicity.AcyclicOn D (f ⁻¹' {a})}

/-- The normalized polynomial with its continuous value at the order-one endpoint. -/
noncomputable def CrewDichromaticMonotonicity.normalized (n : ℕ) (p : Polynomial ℝ)
    (x : ℝ) : ℝ :=
  if n = 1 ∧ x = 0 then p.derivative.eval 0 else p.eval x / x ^ n

/-- Crew et al., arXiv:2611.13273v1, Conjecture 2. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (D : Digraph V) (p : Polynomial ℝ),
    (∀ q : ℕ, p.eval (q.succ : ℝ) =
      (Nat.card (CrewDichromaticMonotonicity.Colouring D (Fin q.succ)) : ℝ)) →
    MonotoneOn (CrewDichromaticMonotonicity.normalized (Fintype.card V) p)
      (Set.Ici ((Fintype.card V : ℝ) - 1))
