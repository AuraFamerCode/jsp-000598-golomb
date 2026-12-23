/-
  Audit file for JSP-000598: declaration, definition and axiom checks for the
  submitted target and the audit bridge.
-/
import Jsp000598
import Jsp000598.AuditBridge

set_option pp.all true in
#check @Jsp000598.jsp_000598
#check @Jsp000598.counterexample_87_88
#check @AuditBridge.intended
#check @AuditBridge.counterexample_87_88

#print Jsp000598.jsp_000598
#print Jsp000598.centralBinom
#print Jsp000598.Prime
#print AuditBridge.IntendedStatement

#print axioms Jsp000598.cb87_mul
#print axioms Jsp000598.cb88_mul
#print axioms Jsp000598.cb87_ne_cb88
#print axioms Jsp000598.prime_dvd_fact_le
#print axioms Jsp000598.prime_dvd_cb87_le
#print axioms Jsp000598.prime_dvd_cb88_le
#print axioms Jsp000598.finite_check
#print axioms Jsp000598.same_prime_divisors
#print axioms Jsp000598.counterexample_87_88
#print axioms Jsp000598.jsp_000598
#print axioms AuditBridge.intended
#print axioms AuditBridge.counterexample_87_88
