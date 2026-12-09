-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.Coloring.DichromaticMonotonicity

open D5.S3.Combinatorics.Graph.Coloring.DichromaticPartitionExpansion
open D5.S3.Combinatorics.Graph.Coloring.DichromaticMonotonicity

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ _ D p hp
  have hpD : p = dichromaticPolynomial D := by
    apply Polynomial.eq_of_infinite_eval_eq
    have hcast : Function.Injective (fun q : ℕ ↦ (q.succ : ℝ)) :=
      (Nat.cast_injective (R := ℝ)).comp Nat.succ_injective
    refine (Set.infinite_range_of_injective hcast).mono ?_
    rintro _ ⟨q, rfl⟩
    exact (hp q).trans (eval_dichromaticPolynomial_nat D q.succ).symm
  subst p
  exact normalizedDichromaticPolynomial_monotoneOn D
