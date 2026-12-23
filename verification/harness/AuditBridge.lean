/-
  Audit bridge for JSP-000598 (harness file; not part of the submitted proof).

  Independent reading of the catalog statement:
    "Can two distinct central binomial coefficients have exactly the same
     prime divisors?"

  The reading below uses the textbook definition of prime with an unbounded
  divisor quantifier, defines "central binomial coefficient" as a number of the
  form C(2n, n) and states the positive existential answer.
-/
import Jsp000598

namespace AuditBridge

/-- Textbook definition: `p` is prime if it is at least 2 and has no divisor
strictly between 1 and itself. -/
def Prime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d, 1 < d → d < p → ¬ d ∣ p

/-- `a` and `b` have exactly the same prime divisors. -/
def SamePrimeDivisors (a b : Nat) : Prop :=
  ∀ p : Nat, Prime p → (p ∣ a ↔ p ∣ b)

/-- `x` is a central binomial coefficient: `x = C(2n, n)` for some `n`. -/
def IsCentralBinomial (x : Nat) : Prop := ∃ n : Nat, x = Jsp000598.centralBinom n

/-- The original question as a positive existential statement. -/
def IntendedStatement : Prop :=
  ∃ a b : Nat, a ≠ b ∧ IsCentralBinomial a ∧ IsCentralBinomial b ∧
    SamePrimeDivisors a b

theorem prime_iff (p : Nat) : Jsp000598.Prime p ↔ Prime p := by
  unfold Jsp000598.Prime Prime
  constructor
  · intro h
    refine ⟨h.1, ?_⟩
    intro d h1 h2
    exact h.2 d (by rw [List.mem_range]; exact h2) h1
  · intro h
    refine ⟨h.1, ?_⟩
    intro d hd h1
    rw [List.mem_range] at hd
    exact h.2 d h1 hd

theorem samePrimeDivisors_iff (a b : Nat) :
    (∀ p : Nat, Jsp000598.Prime p → (p ∣ a ↔ p ∣ b)) ↔ SamePrimeDivisors a b := by
  constructor
  · intro h p hp
    exact h p ((prime_iff p).mpr hp)
  · intro h p hp
    exact h p ((prime_iff p).mp hp)

/-- The intended statement holds, from the submitted theorem. -/
theorem intended : IntendedStatement := by
  rcases Jsp000598.jsp_000598 with ⟨n, m, hnm, hne, hsame⟩
  refine ⟨Jsp000598.centralBinom n, Jsp000598.centralBinom m, hne,
    ⟨n, rfl⟩, ⟨m, rfl⟩, ?_⟩
  exact (samePrimeDivisors_iff _ _).mp hsame

/-- The explicit witness pair `C(174, 87)` and `C(176, 88)`, in the independent
reading. -/
theorem counterexample_87_88 :
    Jsp000598.centralBinom 87 ≠ Jsp000598.centralBinom 88 ∧
      IsCentralBinomial (Jsp000598.centralBinom 87) ∧
      IsCentralBinomial (Jsp000598.centralBinom 88) ∧
      SamePrimeDivisors (Jsp000598.centralBinom 87) (Jsp000598.centralBinom 88) := by
  refine ⟨Jsp000598.cb87_ne_cb88, ⟨87, rfl⟩, ⟨88, rfl⟩, ?_⟩
  exact (samePrimeDivisors_iff _ _).mp Jsp000598.same_prime_divisors

end AuditBridge
