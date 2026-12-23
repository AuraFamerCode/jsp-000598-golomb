# Lean verification report — JSP-000598

**Repository:** <https://github.com/AuraFamerCode/jsp-000598-golomb> · branch `main` ·
proof commit `743238e680dbad24104071429ffd6f628feb050b` (commit A) ·
evidence commit B (this `verification/` directory)
**Report date:** 2026-12-23 (UTC). **Method:** Justin Sun Prize
`skills/lean-verify` workflow, run locally.

## Conclusion

> **Overall verdict: Verification passed.**
>
> For **JSP-000598** (*Can two distinct central binomial coefficients have
> exactly the same prime divisors?*), the submission at commit
> `743238e680dbad24104071429ffd6f628feb050b` **fully solves the specified
> original problem**: it constructs the two distinct central binomial
> coefficients `C(174, 87) = 1446307705450557558142084756547133980616347954754720`
> and `C(176, 88) = 5752360192132899378974200736267010150178656638229000` and
> proves that every prime divides one exactly when it divides the other.
> Decisive reason: the unmodified clean build, explicit target checks, axiom
> audit and kernel replay all pass at that commit; every target depends only on
> `propext` and `Quot.sound` (some on no axioms); and an independently written
> statement of the original question is proved from the submitted theorem.

| Required question | Explicit judgment | Decisive evidence |
| --- | --- | --- |
| Does the proof address the specified original problem? | **Yes** | `Jsp000598.jsp_000598` is the positive existential statement; `centralBinom` is `C(2n,n)` and `cb87_mul`/`cb88_mul` prove exactness at 87, 88; `same_prime_divisors` is the iff for every prime. Matrix rows 1–12. |
| Did the specified commit actually pass verification? | **Yes** | `audit.py run` exit 0, `mechanical_status: standard_axioms_only`, `inputs_stable: true`; 11/11 commands exit 0; clean build exit 0 (1.1 s). |
| Does it fully solve the original problem? | **Yes** | It answers the yes/no question affirmatively with an explicit verified pair; no cases are left. |
| Does it meet the Lean completeness requirements for this verification? | **Meets** | No `sorry`, `admit`, `native_decide`, or custom axioms; all targets yield `[propext, Quot.sound]`; explicit module build and source checks pass at the pinned commit. |

Verification levels actually completed: **static review; actual Lean checks
(clean build + explicit per-target build and `lean env lean` source check);
axiom audit (`#print axioms`); kernel replay (`leanchecker`, in-toolchain).**
Not completed: **independent external checker/comparator**; no external-check
level is claimed.  `audit.py` reports `semantic_verdict: not_determined`;
`standard_axioms_only` is a mechanical outcome, not a mathematical verdict.

## Pinned evidence

* **Awards repository snapshot.** `TheJustinSunPrize/awards`, branch `main`, HEAD
  `f6ef7124a8569d2549c2614c6cf64e8da9b32d5e`. Catalog entry
  `problems/catalog-0501-0600.md`, JSP-000598: `Current status: Solved · Lean
  proof: No · Eligible to claim: No` (claims unreviewed at that snapshot). The
  entry records GPT Pro (prompted by Liam Price) and the reference [EGRS75].
* **Proof repository.** <https://github.com/AuraFamerCode/jsp-000598-golomb>,
  account `AuraFamerCode` (GitHub id 241599244). Commit A
  `743238e680dbad24104071429ffd6f628feb050b` (2026-12-23), branch `main`,
  author `kanishcancode <kanispatidar417@gmail.com>` (local git identity; the
  account authenticated the push and owns the repository). `Jsp000598.lean`
  (155 lines), `lean-toolchain` `leanprover/lean4:v4.34.1`, no dependencies
  (`lake-manifest.json` packages `[]`).
* **Snapshot used for the audit.** The repository could not be `git clone`d inside
  the shell sandbox (writing `.git` is blocked there), so the pinned commit was
  fetched as the GitHub archive
  `…/archive/743238e680dbad24104071429ffd6f628feb050b.tar.gz` into
  `sources/proof`; `Jsp000598.lean` SHA-256 there equals the original
  (`07e05cbd88470274be844a04ee30bf55c28e7aeeb3ae8f3581cde00fcc85d321`).
  The audit commands ran on the clean worktree at the same commit
  (`git rev-parse HEAD` = commit A; preflight blob check for role `theorem`
  passed). No git history is present in the tarball snapshot, so branch/tag
  ancestry checks were not performed. This is a deviation from the skill's
  fresh-clone step and is recorded as a limitation.
* **Manifest.** `verification/targets.json`, project root
  `/Users/admin/Downloads/deepminded/jsp-000598`. One problem `jsp-000598`, five
  requirements, three targets (`main`, `counterexample` — role `theorem`, module
  `Jsp000598`; `bridge` — role `bridge`, module `Jsp000598.AuditBridge`).
* **Harness bridge.** `Jsp000598/AuditBridge.lean` (untracked contributor-written
  module at the audit time; committed in commit B). `Audit.lean` prints
  `#check` / `#print` / `#print axioms` for all targets and bridges.

## Mathematical statement and coverage

Original statement (catalog): *"Can two distinct central binomial coefficients
have exactly the same prime divisors?"*

Formal target (`Jsp000598.lean`, commit A):

```lean
def fact : Nat → Nat                                                  -- L27
def centralBinom (n : Nat) : Nat := fact (2 * n) / (fact n * fact n)  -- L38
def Prime (p : Nat) : Prop := 2 ≤ p ∧ ∀ d ∈ List.range p, 1 < d → ¬ d ∣ p  -- L42
theorem cb87_mul : centralBinom 87 * (fact 87 * fact 87) = fact 174  -- L93
theorem cb88_mul : centralBinom 88 * (fact 88 * fact 88) = fact 176  -- L96
theorem cb87_ne_cb88 : centralBinom 87 ≠ centralBinom 88             -- L99
theorem finite_check : ∀ p ∈ List.range 177, Prime p →
    (p ∣ centralBinom 87 ↔ p ∣ centralBinom 88)                       -- L119
theorem same_prime_divisors : ∀ p : Nat, Prime p →
    (p ∣ centralBinom 87 ↔ p ∣ centralBinom 88)                      -- L127
theorem jsp_000598 : ∃ n m : Nat, n ≠ m ∧ centralBinom n ≠ centralBinom m ∧
    ∀ p : Nat, Prime p → (p ∣ centralBinom n ↔ p ∣ centralBinom m)   -- L149
```

`centralBinom n` is the standard formula `(2n)!/(n! n!)`; for `n = 87, 88` the
divisions are exact by `cb87_mul`, `cb88_mul`, so the two witnesses are the true
central binomial coefficients `C(174,87)` and `C(176,88)`.  `Prime` uses the
decidable `List.range` cutoff only; `AuditBridge.prime_iff` proves it equals the
unbounded textbook definition.  The complete matrix is in
`verification/statement-matrix.md`.

Independent reading (`Jsp000598/AuditBridge.lean`):

```lean
def Prime (p : Nat) : Prop := 2 ≤ p ∧ ∀ d, 1 < d → d < p → ¬ d ∣ p
def SamePrimeDivisors (a b : Nat) : Prop := ∀ p : Nat, Prime p → (p ∣ a ↔ p ∣ b)
def IsCentralBinomial (x : Nat) : Prop := ∃ n : Nat, x = Jsp000598.centralBinom n
def IntendedStatement : Prop :=
  ∃ a b : Nat, a ≠ b ∧ IsCentralBinomial a ∧ IsCentralBinomial b ∧ SamePrimeDivisors a b
theorem intended : IntendedStatement
theorem counterexample_87_88 : ... (explicit witness form, independent Prime)
```

## Environment and execution

| Item | Observed value and evidence |
| --- | --- |
| OS / architecture / isolation | macOS arm64 (`arm64-apple-darwin24.6.0`). Path-restricted FreeMilk shell sandbox; **not a container/VM**; no formal resource limits. |
| Toolchain | `leanprover/lean4:v4.34.1` (`lean-toolchain` SHA-256 `d5edba4e…`). Lean 4.34.1 commit `5045d0056413266e57c625dcd7c365b10e377c52`; Lake 5.0.0-src+5045d00. |
| Dependencies | None (`lake-manifest.json` packages `[]`; SHA-256 `1afb33d5…`). No Mathlib, no cache, no network. |
| Unmodified build | Clean source build after `rm -rf .lake/build`: `lake build` exit 0, 1.1 s (`logs/clean-build.log`). |
| Explicit target checks | `audit.py run`: 11/11 commands exit 0 — per target, `lake build +Module`, `lake env lean` on the source, and on the generated audit file (`check-01/000{0,1,2}-{0,1,2}.log`). |
| Axiom audit | `cb87_mul`, `cb88_mul`, `cb87_ne_cb88`: no axioms. `finite_check`: `[propext]`. `prime_dvd_fact_le`, `prime_dvd_cb87_le`, `prime_dvd_cb88_le`, `same_prime_divisors`, `counterexample_87_88`, `jsp_000598`, `AuditBridge.intended`, `AuditBridge.counterexample_87_88`: `[propext, Quot.sound]` (`logs/Audit-original.lean`). |
| Kernel replay | `leanchecker Jsp000598` exit 0; `leanchecker --fresh Jsp000598` exit 0; `leanchecker --fresh Jsp000598.AuditBridge` exit 0 (`logs/leanchecker.log`). In-toolchain Lean kernel replay, not an independently implemented checker. |
| Comparator / external checker | Not configured and not run. |
| Post-run state | `preflight.before == preflight.after` file hashes and HEAD; `inputs_stable: true`; only ignored `.lake/` outputs and the untracked harness files `Audit.lean`, `Jsp000598/AuditBridge.lean` were added; tracked files unchanged. |

Automation result (`check-01/result.json`): `mechanical_status:
standard_axioms_only`, `semantic_verdict: not_determined`, exit code 0,
`inputs_stable: true`, preflight and after `ready_for_target_checks: true`,
no issues.

## Proof dependencies and gaps

* `Jsp000598.jsp_000598` → `Jsp000598.counterexample_87_88` → `cb87_ne_cb88`,
  `same_prime_divisors` → `finite_check`, `prime_dvd_cb87_le`,
  `prime_dvd_cb88_le` → `prime_dvd_fact_le` → `Prime.dvd_mul`.
* Complete `#print axioms` output for every target is listed above: only
  standard `propext` and `Quot.sound` (or none).  No `sorryAx`, no `admit`, no
  custom axioms, no `native_decide`/`decide +native`, no metaprogramming or
  `implemented_by`/`extern` on target paths.  All finite computations
  (factorials, exact divisions, the 177-entry prime check) are kernel `decide`.
* Gaps relative to Lean acceptance: none in the proof chain.  Gaps relative to
  full external verification: no independent checker/comparator; no fresh git
  clone; bridge authored by the contributor.

## Findings, limitations, and next steps

1. **Semantic correspondence is contributor-attested.** `AuditBridge.lean` is an
   independently written reading, but by the same contributor. Maintainer
   mathematical review remains required (rows 1–12 of the matrix).
2. **Fresh clone not performed** (shell sandbox blocks `.git` writes): pinned
   GitHub archive of commit A used as snapshot (blob SHA-256 matches), audit
   commands run on the clean worktree at HEAD = commit A. A reviewer can
   `git clone` and check out `743238e6…` and rerun `verification/targets.json`.
3. **Isolation limited to the path-restricted shell**; no container or formal
   resource limits.
4. **No independent external checker/comparator**; kernel replay only.
5. **Commit author e-mail is not the GitHub account address**:
   `kanishcancode <kanispatidar417@gmail.com>`, while the repository is owned by
   and was pushed with `AuraFamerCode` (id 241599244). The PR connects the two.
6. **Existing submissions.** A GitHub title search on 2026-12-23 found 17 PRs
   mentioning JSP-000598 in `TheJustinSunPrize/awards` (3 open); none is merged
   and the catalog still reads `Lean proof: No`. No priority claim is made here.

## Reproducible artifacts

Run directory `.../scratchpad/lean-verify-jsp-000598-20261224/`:
`verification/targets.json`, `verification/statement-matrix.md`,
`sources/proof/` (archive of commit A), `logs/clean-build.log`,
`logs/leanchecker.log`, `logs/Audit-original.lean`, `preflight-01/result.json`,
`check-01/result.json`, `check-01/000{0,1,2}-{0,1,2}.log`,
`check-01/Audit000{0,1,2}.lean`, `check-01/manifest.json`.  Copies of report,
matrix, manifest, harness and logs are committed in `verification/` of the proof
repository (commit B, describing proof commit A).
