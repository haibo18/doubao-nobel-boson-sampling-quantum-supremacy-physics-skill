/-!
# Boson Sampling and Quantum Computational Supremacy

- Date: 2026-12-11 12:17 (Asia/Shanghai)
- Field: Physics
- Status: Open conjecture — formal statement only, NOT proved.

Honesty note: `sorry` below marks an open goal. It is not a completed proof,
and this file is not verified against Mathlib in the cloud runtime. The
complexity claim (approximate sampling of a Haar-random linear-optics output
distribution is classically hard) is stated informally; `candidateStatement`
is a placeholder stub rather than a formalized theorem.
-/

namespace NobelDaily

/-- Informal statement of the open problem. -/
def candidateStatement : Prop := True

/--
Open conjecture (physics / quantum information): Boson sampling
(Aaronson–Arkhipov, 2011) and random-circuit sampling (Boixo et al., 2018;
Google Sycamore, 2019; USTC Jiuzhang GBS, 2020) provide fixed, hard-to-classically-
simulate sampling tasks on which noisy intermediate-scale quantum (NISQ) devices
can be verified to sample the target distribution faster than the best known
classical algorithms — i.e. a demonstrated quantum computational supremacy /
advantage on a narrowly defined task. Because this is an empirical and
complexity-theoretic claim whose classical-hardness and verification bounds are
still actively contested, the statement is not formalized here; `sorry` marks
an open goal and is not a completed proof.
-/
theorem candidate : candidateStatement := by sorry

end NobelDaily
