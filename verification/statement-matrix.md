# JSP-000598 — original statement, formal statement, coverage matrix

## Original problem

Catalog source: `TheJustinSunPrize/awards`, branch `main`, commit
`f6ef7124a8569d2549c2614c6cf64e8da9b32d5e`, file
`problems/catalog-0501-0600.md`, entry **JSP-000598** (retrieved 2026-12-23):

> **Problem description.** Can two distinct central binomial coefficients have
> exactly the same prime divisors?
>
> **Current status.** Solved. Proof contributors: GPT Pro, prompted by Liam
> Price (solution).
>
> **Publication details.** [EGRS75] *On the prime factors of* C(2n,n),
> Math. Comp. (1975), 83–92; additional proof/exposition link.

## Independent reading of the statement

Written directly from the prose above (`AuditBridge.lean`):

* `Prime p` := `2 ≤ p` and `p` has no divisor `d` with `1 < d < p`
  (unbounded quantifier form).
* "central binomial coefficient" := a number of the form `C(2n, n)`.
* "have exactly the same prime divisors" := `∀ p, Prime p → (p ∣ a ↔ p ∣ b)`.
* Original question, in positive existential form:
  `∃ a b, a ≠ b ∧ IsCentralBinomial a ∧ IsCentralBinomial b ∧ SamePrimeDivisors a b`.

## Coverage matrix

| # | Original requirement / source location | Exact mathematical meaning | Lean declaration (commit `743238e680dbad24104071429ffd6f628feb050b`) | Correspondence | Coverage and evidence |
| --- | --- | --- | --- | --- | --- |
| 1 | "central binomial coefficient" | `C(2n,n) = (2n)! / (n! n!)` | `Jsp000598.centralBinom` (`Jsp000598.lean#L38`) | Matches | Full |
| 2 | exactness of the formula at the witness | `C(174,87) · 87!² = 174!` | `Jsp000598.cb87_mul` (`#L93`) — kernel `decide` | Matches | Full |
| 3 | same for the second witness | `C(176,88) · 88!² = 176!` | `Jsp000598.cb88_mul` (`#L96`) — kernel `decide` | Matches | Full |
| 4 | "two distinct" | `C(174,87) ≠ C(176,88)` and `87 ≠ 88` | `Jsp000598.cb87_ne_cb88` (`#L99`) | Matches | Full |
| 5 | "prime" | textbook primeness | `Jsp000598.Prime` (`#L42`); `AuditBridge.prime_iff` proves equivalence with the unbounded-textbook form | Matches | Full |
| 6 | "same prime divisors ⇒" | every prime dividing the first divides the second | `Jsp000598.same_prime_divisors` (`#L127`), using `prime_dvd_fact_le` (`#L74`), `prime_dvd_cb87_le` (`#L102`) and `finite_check` (`#L119`) | Matches | Full |
| 7 | "same prime divisors ⇐" | every prime dividing the second divides the first | same theorems (`same_prime_divisors` is an iff), using `prime_dvd_cb88_le` (`#L110`) and `finite_check` | Matches | Full |
| 8 | finite bound on prime divisors | a prime dividing `N!` is at most `N` | `Jsp000598.prime_dvd_fact_le` (`#L74`) | Matches | Full |
| 9 | finite check | for all primes `p ≤ 176`: `p ∣ C(174,87) ↔ p ∣ C(176,88)` | `Jsp000598.finite_check` (`#L119`) — kernel `decide` over `List.range 177` | Matches | Full |
| 10 | the explicit pair `(87,88)` | `87 ≠ 88 ∧ cb 87 ≠ cb 88 ∧ ∀ p, Prime p → (p ∣ cb 87 ↔ p ∣ cb 88)` | `Jsp000598.counterexample_87_88` (`#L142`) | Matches | Full |
| 11 | original question, positive answer | `∃ n m, n ≠ m ∧ centralBinom n ≠ centralBinom m ∧ ∀ p, Prime p → (p ∣ centralBinom n ↔ p ∣ centralBinom m)` | **`Jsp000598.jsp_000598`** (`#L149`) | Matches | Full; `result.json` target `main` |
| 12 | independent reading of the original question | `AuditBridge.IntendedStatement` | `AuditBridge.intended` (`Jsp000598/AuditBridge.lean`) | Matches (positive existential answer) | Full; contributor-written bridge awaiting maintainer review |

There are no further subquestions in the JSP-000598 entry.
