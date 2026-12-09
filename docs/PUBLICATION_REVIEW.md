# Publication review — 8 December 2026

## Assessment

The source is suitable to publish as a verified single-file research artifact.
GitHub does not impose Mathlib's contribution style rules. Mathlib's guide is
a useful convention for readable Lean code, not a prerequisite for sharing
an independent project: <https://mathlib.org/contribute/style.html>.

No source changes were made in preparing this distribution. In particular,
the proof and its SHA-256 continue to identify the exact AXLE-checked file.

## Formatting findings

- UTF-8 text with LF line endings.
- No tab characters.
- Two-space tactic indentation is used throughout the development.
- 36 of 17,772 lines exceed Mathlib's suggested 100-character width.
- Longest line: 134 characters.
- One line has trailing whitespace (line 3599).
- The file has a module-level overview and extensive section documentation.

These minor presentation issues do not prevent publication. A future editing
pass can wrap long lines, remove the trailing space, and reduce excess blank
lines. Even a cosmetic edit changes the source hash; retain this checked
snapshot and generate a fresh verification record for a new release.

Do not insert Lean's newer `module` keyword or reorganize imports merely to
copy Mathlib's latest template: these can change module/import semantics.

## Historical documentation

The bundled source preserves comments from the earlier development:

- The header mentions `scripts/bundle.py` and a different example filename.
- Module headings and comments mention the original `GaussianPercolation/`
  directory, which is not needed for the bundled edition.
- Some comments cite `results/FORMALIZATION_PLAN.md`, `results/ERRATA.md`,
  and an attachment path.
- Around lines 162–163, arithmetic comments discuss what a finished
  development should prove; the later declarations supply those proofs.
- Around line 11121, a comment says a construction is still needed.
- Around line 17440, the Main overview says the analytic core remains.

The README explains that these are historical notes and gives the completed
verification status. Cleaning them directly in the source is worthwhile for
a later verified release, but is not necessary to publish this exact artifact.

## Remaining release decisions

1. Confirm accurate human author/copyright attribution. The preserved header
   has a generic copyright line and no `Authors:` line. No contributor names
   have been invented in this package.
2. The included Apache 2.0 license matches the source's existing declaration.
3. A pinned local Lake project was added and tested on 9 December 2026.
   Its whole-module axiom audit and build records are saved separately in
   `verification/`. The chosen compatible Mathlib revision is not claimed
   to be AXLE's unreported stock-environment revision. The original AXLE
   single-file verification record is preserved unchanged.

Official environment metadata: <https://axle.axiommath.ai/v1/environments>.

## Build configuration update — 9 December 2026

The committed Lake project builds only `GaussianPercolationAll_clean`.
The statement-only `Challenge.lean` remains excluded from build targets.
The library sets `allowNonModules = true`, Lake's documented compatibility
setting for the preserved classic Lean file importing module-system Mathlib.
No source bytes were changed. The GitHub workflow runs the explicit proof
target with `--wfail` and uses a pinned whole-module axiom auditor.
