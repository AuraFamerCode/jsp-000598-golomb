# JSP-000598 — a Lean 4 formalization of two central binomial coefficients with the same prime divisors

A Lean 4 formalization of the positive answer recorded in the Justin Sun Prize
problem bank for **JSP-000598** (central binomial coefficients).

**Problem (JSP-000598).** *Can two distinct central binomial coefficients have
exactly the same prime divisors?*

The catalog records the solution of GPT Pro (prompted by Liam Price).  This
repository formalizes an explicit counterexample pair: the central binomial
coefficients

```
C(174, 87) = (174)! / (87!)^2 = 1446307705450557558142084756547133980616347954754720
C(176, 88) = (176)! / (88!)^2 = 5752360192132899378974200736267010150178656638229000
```

are distinct numbers, and every prime divides `C(174, 87)` if and only if it
divides `C(176, 88)`.  Their common set of prime divisors is

```
{2, 3, 5, 7, 11, 13, 19, 23, 31, 47, 53, 89, 97, 101, 103, 107, 109, 113,
 127, 131, 137, 139, 149, 151, 157, 163, 167, 173}.
```

## What is proved

`Jsp000598.lean` (no dependencies, no Mathlib, no `sorry`) proves:

| Declaration | Statement |
| --- | --- |
| `Jsp000598.fact n` | `n!` (core Lean has no `Nat.factorial`) |
| `Jsp000598.centralBinom n` | `(2n)! / (n! * n!)`, the central binomial coefficient `C(2n, n)` |
| `Jsp000598.Prime p` | `2 ≤ p` and `p` has no proper nontrivial divisor |
| `Jsp000598.cb87_mul` | `centralBinom 87 * (87! * 87!) = 174!` (the division is exact) |
| `Jsp000598.cb88_mul` | `centralBinom 88 * (88! * 88!) = 176!` |
| `Jsp000598.cb87_ne_cb88` | `centralBinom 87 ≠ centralBinom 88` |
| `Jsp000598.prime_dvd_cb87_le` | a prime divisor of `C(174, 87)` is at most `174` |
| `Jsp000598.prime_dvd_cb88_le` | a prime divisor of `C(176, 88)` is at most `176` |
| `Jsp000598.finite_check` | for every prime `p ≤ 176`: `p ∣ C(174, 87) ↔ p ∣ C(176, 88)` (kernel `decide`) |
| `Jsp000598.same_prime_divisors` | for every prime `p`: `p ∣ C(174, 87) ↔ p ∣ C(176, 88)` |
| `Jsp000598.counterexample_87_88` | the pair `(87, 88)` is a counterexample |
| **`Jsp000598.jsp_000598`** | **`∃ n m, n ≠ m ∧ centralBinom n ≠ centralBinom m ∧ ∀ p, Prime p → (p ∣ centralBinom n ↔ p ∣ centralBinom m)`** |

### Statement correspondence

* "central binomial coefficients" — `centralBinom n := fact (2 * n) / (fact n * fact n)`.
  For `n = 87` and `n = 88`, `cb87_mul` and `cb88_mul` prove that the divisions
  are exact, so `centralBinom 87 = C(174, 87)` and `centralBinom 88 = C(176, 88)`.
* "distinct" — `centralBinom 87 ≠ centralBinom 88`, proved by kernel `decide`
  on the two explicit numerals.
* "have exactly the same prime divisors" — `∀ p, Prime p → (p ∣ a ↔ p ∣ b)`,
  i.e. for every prime `p`, `p` divides the first number iff it divides the
  second.  `Prime` is the textbook predicate (`2 ≤ p` and no divisor strictly
  between `1` and `p`); `AuditBridge.prime_iff` proves the `List.range` form
  agrees with the unbounded-textbook form, and `AuditBridge.IntendedStatement`
  restates the original question independently.
* The answer is **yes** (`jsp_000598` is the positive existential statement).

### How the proof works

1. `prime_dvd_fact_le`: if a prime divides `N!` then it is at most `N`
   (induction using Euclid's lemma `Prime.dvd_mul`).
2. Since `C(174,87) * 87!^2 = 174!` and `C(176,88) * 88!^2 = 176!`, any prime
   divisor of either coefficient is at most `174` (resp. `176`).
3. `finite_check` checks by kernel `decide` that for every prime `p ≤ 176`,
   `p` divides `C(174,87)` iff `p` divides `C(176,88)`.
4. Combining the bound and the finite check gives equality of the prime-divisor
   sets for every prime.

No `native_decide`, no axioms beyond `propext` and `Quot.sound`, no `sorry`.

## Reproduce

Toolchain: `leanprover/lean4:v4.34.1` (`lean-toolchain`).  No dependencies and
no Mathlib; no network access is needed after installing the toolchain.

```bash
# clean build
lake build
# explicit check of the target module
lake build +Jsp000598
lake env lean Jsp000598.lean

# declaration / definition / axiom audit (harness file, see verification/)
lake build +Jsp000598.AuditBridge
lake env lean Audit.lean
```

Axiom audit output (full transcript in `verification/report.md`):

```
'Jsp000598.cb87_mul' does not depend on any axioms
'Jsp000598.cb88_mul' does not depend on any axioms
'Jsp000598.cb87_ne_cb88' does not depend on any axioms
'Jsp000598.prime_dvd_fact_le' depends on axioms: [propext, Quot.sound]
'Jsp000598.prime_dvd_cb87_le' depends on axioms: [propext, Quot.sound]
'Jsp000598.prime_dvd_cb88_le' depends on axioms: [propext, Quot.sound]
'Jsp000598.finite_check' depends on axioms: [propext]
'Jsp000598.same_prime_divisors' depends on axioms: [propext, Quot.sound]
'Jsp000598.counterexample_87_88' depends on axioms: [propext, Quot.sound]
'Jsp000598.jsp_000598' depends on axioms: [propext, Quot.sound]
'AuditBridge.intended' depends on axioms: [propext, Quot.sound]
'AuditBridge.counterexample_87_88' depends on axioms: [propext, Quot.sound]
```

`propext` and `Quot.sound` are standard Lean foundations; `Classical.choice`
is not needed.  No custom axioms, no `sorryAx`, no native computation.

## Files

* `Jsp000598.lean` — definitions, the counterexample pair `(87, 88)` and the
  target theorem `Jsp000598.jsp_000598`.
* `lakefile.toml`, `lean-toolchain` — build configuration (no dependencies).
* `verification/` — the `lean-verify`-style evidence for the proof commit:
  `targets.json`, independent statement bridge `AuditBridge.lean`, `Audit.lean`,
  logs and `report.md`.

## Attribution

* Mathematical solution: **GPT Pro, prompted by Liam Price** (positive solution
  recorded in the JSP-000598 catalog entry), using the counterexample pair
  `C(174,87)`, `C(176,88)`; the recorded problem reference is [EGRS75], *On the
  prime factors of* `C(2n,n)`, Math. Comp. (1975), 83–92.
* Lean formalization: **AuraFamerCode** (2026), original repository
  <https://github.com/AuraFamerCode/jsp-000598-golomb>.

License: Apache-2.0 (Lean code and documentation).
