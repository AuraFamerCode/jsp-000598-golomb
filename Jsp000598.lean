/-
  JSP-000598 — two distinct central binomial coefficients with the same prime divisors.

  Problem (JSP-000598, catalog entry):
    "Can two distinct central binomial coefficients have exactly the same prime
     divisors?"

  The catalog records a positive solution (GPT Pro, prompted by Liam Price).
  This file formalizes the counterexample pair

      C(174, 87) = 1446307705450557558142084756547133980616347954754720
      C(176, 88) = 5752360192132899378974200736267010150178656638229000

  which are distinct central binomial coefficients with exactly the same set
  of prime divisors.

  The proof is self-contained, uses no Mathlib and no `sorry`.
  Author: AuraFamerCode
  License: Apache-2.0
-/

set_option maxRecDepth 1000000

namespace Jsp000598

/-- Factorial on `Nat` (core Lean has no `Nat.factorial`). -/
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

@[simp] theorem fact_zero : fact 0 = 1 := rfl

@[simp] theorem fact_succ (n : Nat) : fact (n + 1) = (n + 1) * fact n := rfl

/-- The central binomial coefficient `C(2n, n) = (2n)! / (n! * n!)`.
For `n = 87` and `n = 88` the division is exact (`cb87_mul`, `cb88_mul`),
so these are the true central binomial coefficients. -/
def centralBinom (n : Nat) : Nat := fact (2 * n) / (fact n * fact n)

/-- `p` is prime: at least 2 and no proper nontrivial divisor.  The check is
bounded by `List.range p`, so the predicate is decidable. -/
def Prime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d ∈ List.range p, 1 < d → ¬ d ∣ p

/-- Euclid's lemma for a prime divisor of a product. -/
theorem Prime.dvd_mul {p a b : Nat} (hp : Prime p) (h : p ∣ a * b) :
    p ∣ a ∨ p ∣ b := by
  by_cases hpa : p ∣ a
  · exact Or.inl hpa
  · right
    have hcop : Nat.Coprime p a := by
      by_cases hc : Nat.Coprime p a
      · exact hc
      · exfalso
        have hg1 : Nat.gcd p a ≠ 1 := hc
        have hgdvd : Nat.gcd p a ∣ p := Nat.gcd_dvd_left p a
        have hgpos : 0 < Nat.gcd p a :=
          Nat.gcd_pos_of_pos_right p
            (Nat.pos_of_ne_zero fun h => hpa (h.symm ▸ Nat.dvd_zero p))
        have hgle : Nat.gcd p a ≤ p :=
          Nat.le_of_dvd (by have := hp.1; omega) hgdvd
        have hgt1 : 1 < Nat.gcd p a := by omega
        have hne : Nat.gcd p a ≠ p := by
          intro heq
          exact hpa (heq ▸ Nat.gcd_dvd_right p a)
        have hlt : Nat.gcd p a < p := by omega
        have hmem : Nat.gcd p a ∈ List.range p := by
          rw [List.mem_range]
          exact hlt
        exact hp.2 _ hmem hgt1 hgdvd
    exact hcop.dvd_of_dvd_mul_left h

/-- A prime dividing `N!` is at most `N`. -/
theorem prime_dvd_fact_le {p : Nat} (hp : Prime p) :
    ∀ {n : Nat}, p ∣ fact n → p ≤ n := by
  intro n
  induction n with
  | zero =>
      intro h
      have h1 : p ∣ 1 := by simpa using h
      have hp1 : p = 1 := Nat.dvd_one.mp h1
      have := hp.1
      omega
  | succ n ih =>
      intro h
      rw [fact_succ] at h
      rcases hp.dvd_mul h with h1 | h1
      · exact Nat.le_of_dvd (by omega) h1
      · have := ih h1
        omega

/-- `C(174, 87) * 87! * 87! = 174!`: the division in `centralBinom 87` is exact. -/
theorem cb87_mul : centralBinom 87 * (fact 87 * fact 87) = fact 174 := by decide

/-- `C(176, 88) * 88! * 88! = 176!`: the division in `centralBinom 88` is exact. -/
theorem cb88_mul : centralBinom 88 * (fact 88 * fact 88) = fact 176 := by decide

/-- The two central binomial coefficients are distinct numbers. -/
theorem cb87_ne_cb88 : centralBinom 87 ≠ centralBinom 88 := by decide

/-- Any prime divisor of `C(174, 87)` is at most `174`. -/
theorem prime_dvd_cb87_le {p : Nat} (hp : Prime p) (h : p ∣ centralBinom 87) :
    p ≤ 174 := by
  have hf : p ∣ fact 174 := by
    rw [← cb87_mul]
    exact Nat.dvd_mul_right_of_dvd h _
  exact prime_dvd_fact_le hp hf

/-- Any prime divisor of `C(176, 88)` is at most `176`. -/
theorem prime_dvd_cb88_le {p : Nat} (hp : Prime p) (h : p ∣ centralBinom 88) :
    p ≤ 176 := by
  have hf : p ∣ fact 176 := by
    rw [← cb88_mul]
    exact Nat.dvd_mul_right_of_dvd h _
  exact prime_dvd_fact_le hp hf

/-- Finite check: the primes at most `176` dividing `C(174, 87)` and `C(176, 88)`
are the same. -/
theorem finite_check :
    ∀ p ∈ List.range 177, Prime p →
      (p ∣ centralBinom 87 ↔ p ∣ centralBinom 88) := by
  unfold Prime
  decide

/-- For every prime `p`, `p` divides `C(174, 87)` if and only if `p` divides
`C(176, 88)`. -/
theorem same_prime_divisors :
    ∀ p : Nat, Prime p → (p ∣ centralBinom 87 ↔ p ∣ centralBinom 88) := by
  intro p hp
  by_cases hle : p ≤ 176
  · exact finite_check p (by rw [List.mem_range]; omega) hp
  · have h1 : ¬ p ∣ centralBinom 87 := fun h => by
      have := prime_dvd_cb87_le hp h
      omega
    have h2 : ¬ p ∣ centralBinom 88 := fun h => by
      have := prime_dvd_cb88_le hp h
      omega
    exact ⟨fun h => absurd h h1, fun h => absurd h h2⟩

/-- The counterexample pair `(87, 88)`: two distinct central binomial
coefficients with exactly the same prime divisors. -/
theorem counterexample_87_88 :
    (87 : Nat) ≠ 88 ∧ centralBinom 87 ≠ centralBinom 88 ∧
      ∀ p : Nat, Prime p → (p ∣ centralBinom 87 ↔ p ∣ centralBinom 88) :=
  ⟨by decide, cb87_ne_cb88, same_prime_divisors⟩

/-- **JSP-000598, positive answer.** There are two distinct central binomial
coefficients having exactly the same prime divisors. -/
theorem jsp_000598 :
    ∃ n m : Nat, n ≠ m ∧ centralBinom n ≠ centralBinom m ∧
      ∀ p : Nat, Prime p → (p ∣ centralBinom n ↔ p ∣ centralBinom m) :=
  ⟨87, 88, counterexample_87_88.1, counterexample_87_88.2.1,
    counterexample_87_88.2.2⟩

end Jsp000598
