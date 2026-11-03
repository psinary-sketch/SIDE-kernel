# SIDE Kernel

SIDE-kernel compiles, over Mathlib, the logical structure of a two-leg approach to the Riemann Hypothesis. It holds no unconditional term of type RiemannHypothesis. Statements at 2957e7d:

    theorem riemann_hypothesis (h_cons : ConservationHypothesis) : RiemannHypothesis (Bridge/ConservationBridge.lean :53)
    theorem structural_exhaustiveness_iff_rh : StructuralExhaustiveness ↔ RiemannHypothesis (Kernel/Integration.lean :252)
    theorem spectral_cannon (t : ℝ) : (deriv completedRiemannZeta₀ ⟨1/2, t⟩).re = 0 (Kernel/SpectralCannonFull.lean :65)
    theorem silence_universal {C : ConfigurationSpace} {R : Type} (I : Interface C R) (h_univ : I.is_universal) : I.kappa_zero (Kernel/SilenceTheorem.lean :74)

The premise ConservationHypothesis is the Riemann Hypothesis restated (ERRATA E-2026-09-25-1), and the second statement is an equivalence, so neither proves it. spectral_cannon speaks of Mathlib's completedRiemannZeta₀; silence_universal holds over an abstract interface, and no statement uses Tate's thesis. The default target lean_lib Kernel does not reach Bridge/. The Riemann Hypothesis stays open.

**J. York Seale** — https://orcid.org/0009-0008-7993-0310

## Quick start

```bash
git clone https://github.com/psinary-sketch/SIDE-kernel
cd SIDE-kernel
lake build Kernel.Root
```

Build time: ~5 minutes with cached Mathlib.
Expected output: 3580 jobs, 0 errors.

## Building

Requires Lean 4 with Mathlib. Toolchain is pinned in `lean-toolchain`
(currently `leanprover/lean4:v4.29.0-rc8`).

### Quick build (recommended)

First-time build uses Mathlib's pre-built olean cache to skip the
~2-hour cold compilation of Mathlib itself:

```bash
lake exe cache get    # downloads pre-built Mathlib oleans (~1.3 GB)
lake build            # builds the active kernel (Kernel/, Bridge/, MetaKernel)
```

Subsequent builds are incremental and fast.

### Full cold build (no cache)

If `lake exe cache get` is unavailable or you prefer to build Mathlib
from source, plain `lake build` will do so — expect approximately two
hours on first build. Subsequent builds are fast.

### Per-module builds

For targeted verification of individual ship modules:

```bash
lake build Kernel.Root                 # full active kernel chain
lake build Bridge.TheBridgeComplete    # seven mechanism classes, structural exhaustiveness
lake build MetaKernel                  # nine coupled-system κ instances
```

The `legacy/` directory contains historical probe files from earlier kernel development states (v1 through v66.1), retained as a record of the axiom-elimination journey described in the monograph (Chapter 26). These files may contain `sorry` tactics and are not part of the ship build. See `legacy/README.md` for details.

## What it proves

Verify zero sorry and zero custom axioms in the active kernel:

```bash
grep -rn "^\s*sorry\b" Kernel/ Bridge/ MetaKernel.lean --include="*.lean"   # expect: no matches
grep -rn "^axiom " Kernel/ Bridge/ MetaKernel.lean --include="*.lean"       # expect: no matches
```

## Numbers

> **Counts are scope-dependent and not the citation unit.** The figures below describe a v1.2-era scope; no single partition of the tree reproduces a blanket file count (candidates range 69–126 — see `DEPOSIT_v1_2_NOTES.md` and the corpus errata E-2026-07-13-1 / E-2026-07-12-1). Cite **named terminals at a pin**, verified by the two `grep` commands above, not a blanket "N files, 0 sorry, 0 axioms." The published deposit descriptions (v1.3, DOI 10.5281/zenodo.21417776) use named-terminal grammar.

- **560** theorems, lemmas, and definitions in the sorry-free core
- **0** `sorry` (unproved assertions)
- **0** custom axioms
- **82** active Lean files — Kernel/ (69), Bridge/ (12), MetaKernel.lean (1)
- **612** total broad declarations (includes instances, structures, classes, inductives, abbrevs, examples)

## Key files

Canonical reading order:

`Formation.lean` → `Voice1.lean` → `PoissonExhaustion.lean` → `Integration.lean`

Bridge files:

- `OstrowskiBridge.lean` — Ostrowski exhaustive, formation n₂ = 3

## Structure

- `Kernel/` — Core formalization (72 files at tag `v1.2`; counts are scope-dependent — cite terminals by name, see `DEPOSIT_v1_2_NOTES.md`)
- `legacy/` — Historical snapshots (probe files from v1 through v66.1, not part of ship build)

## Mathlib contributions

Two theorems from this programme have been merged into Mathlib:

- PR #36881: Logarithmic residue at simple zeros — **Merged**
- PR #36865: Analytic order at zeros with vanishing value — **Merged**

Two were submitted and closed:

- PR #36871: Nonvanishing in punctured neighborhoods — Closed
- PR #36324: Schwarz reflection for completed Riemann zeta — Closed

## Companion papers

The mathematical content — Conservation of Spectra, exhaustive enumeration, per-class exclusions — is developed in seven companion papers available at https://github.com/psinary-sketch/PLACE-papers.

## AI disclosure

*Computational workflow assisted by various LLM instances. Mathematical content, strategies of argument, and editorial decisions are the author's.*

## License

MIT
