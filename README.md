# Percolation of squarefree Gaussian integers

[![Lean verification](https://github.com/francescocellarosimath/gaussian-squarefree-percolation/actions/workflows/lean.yml/badge.svg)](https://github.com/francescocellarosimath/gaussian-squarefree-percolation/actions/workflows/lean.yml)

A Lean formalization of the following qualitative theorem:

> There exists a natural number `D ≥ 1` such that the connected component
> containing `1` in the graph on nonzero squarefree Gaussian integers, with
> edges between distinct vertices at Euclidean distance at most `D`, is infinite.

The file also proves the equivalent formulation: vertices arbitrarily far
from the origin can be reached from `1` by finite paths in this graph.

## Verification status

On **8 December 2026**, AXLE's `verify_proof` accepted the full source against
the separate formal statement in [Challenge.lean](Challenge.lean), using
**Lean 4.37.0-rc1 with Mathlib**. It reported:

- `okay: true`;
- no Lean errors or warnings;
- no verification-tool errors or warnings;
- no failed declarations.

No candidate proof holes or extra statement axioms were permitted. The
source's axiom audits for Proposition 8 and both main results report only
`propext`, `Classical.choice`, and `Quot.sound`.

AXLE request ID: `dda14161-1a44-4ee6-a4db-d4467abd36b4`.
The complete request took approximately 116 seconds.

This is an **AXLE-checked single-file snapshot**. The source file is preserved
byte for byte from the successful check. It was also compiled successfully
in the Lean playground's Lean 4.37.0-rc2 project.

AXLE's reported result and the evidence linking it to this source are recorded
in [the verification report](verification/AXLE_verification_record.txt) and
[the JSON record](verification/AXLE_verification_record.json).
These are saved records of an observed run, not digitally signed certificates.
AXLE's checks trust the Lean environment; a separate Comparator or independent
multi-kernel verification is not claimed here.

## Files

| File | Purpose |
| --- | --- |
| [GaussianPercolationAll_clean.lean](GaussianPercolationAll_clean.lean) | Complete proof, including supporting lemmas |
| [Challenge.lean](Challenge.lean) | Graph definitions and the main theorem statements to verify |
| [Verification report](verification/AXLE_verification_record.txt) | Human-readable record and reproduction instructions |
| [JSON record](verification/AXLE_verification_record.json) | Machine-readable result, options, identifiers, and hashes |
| [lean-toolchain](lean-toolchain), [lakefile.toml](lakefile.toml), [lake-manifest.json](lake-manifest.json) | Pinned local build and dependency revisions |
| [GitHub Actions workflow](.github/workflows/lean.yml) | Full proof build and axiom audit on pushes and pull requests |
| [Pinned-build record](verification/pinned_build_record.json) | Independent local reproduction using the committed pins |
| [Publication review](docs/PUBLICATION_REVIEW.md) | Style review, historical comments, and local-build status |
| [LICENSE](LICENSE) | Apache 2.0 license declared in the original source header |

The `sorry` placeholders in **Challenge.lean** specify the statements that
the candidate must prove. They are intentional in the challenge. The full
proof file contains no `sorry` or `admit` commands.

## Reproduce the AXLE check

1. Open [AXLE's Verify Proof tool](https://axle.axiommath.ai/verify_proof).
2. Select the environment `lean-4.37.0-rc1`.
3. Copy **Challenge.lean** into `formal_statement`.
4. Copy **GaussianPercolationAll_clean.lean** into `content`.
5. Disable `ignore_imports` so the original `import Mathlib` is preserved.
6. Leave `permitted_sorries` empty, and leave `allow_statement_axioms` and
   `allow_bv_decide` disabled.
7. Leave `mathlib_options`, `run_env_linters`, and `verify_negation` disabled;
   leave `use_def_eq` enabled; leave `global_options` empty.
8. Set `timeout_seconds` to `900` and run verification.

Four information messages at the end of the full file are intentional:
one prints the Lean version, and three print the axiom dependencies.

To check the file hash on macOS:

```sh
shasum -a 256 GaussianPercolationAll_clean.lean
```

Expected SHA-256:

```text
50ec961d52f7bb20f794f314916440ce9e61105b3972bb46140c17ce26b93a92
```

## Reading the proof

The main declarations, near the end of the file, are:

```lean
GaussianPercolation.exists_infinite_component
GaussianPercolation.exists_unbounded_reachable
```

The source is a concatenation of an earlier modular development. Its section
headings retain the module names, such as `Basic.lean`, `Arithmetic.lean`,
`Tube.lean`, and `Main.lean`. They are headings inside this single file;
those separate module files are not required to run the AXLE check.

Some comments retain historical development status, old attachment paths,
or references to the original bundling script. In particular, comments
saying the analytic core "remains" or that a construction is "still needed"
describe earlier stages, not the final verification status. The final
theorems and the AXLE result above describe the current checked artifact.
See [the publication review](docs/PUBLICATION_REVIEW.md) for details.

## Reproduce the pinned build

The committed Lake project pins:

- Lean `leanprover/lean4:v4.37.0-rc1`;
- Mathlib `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`
  (the official `v4.37.0-rc1` release);
- all transitive dependency revisions in `lake-manifest.json`.

On **9 December 2026**, the unchanged full source passed this pinned build
with warnings treated as failures:

```sh
lake exe cache get
lake build --wfail GaussianPercolationAll_clean
```

Install [Lean using its official instructions](https://lean-lang.org/install/)
first, then run these commands from a clone of this repository. Elan selects
the toolchain recorded in `lean-toolchain`. The first command downloads
Mathlib's compiled cache; the second checks the full proof. Do not run
`lake update` for reproduction: the committed manifest already fixes the
dependency revisions.

The default command `lake build` builds the same complete proof module.
The library explicitly permits the proof's classic Lean file format with
`allowNonModules = true`, as supported by Lake for module-system dependencies.
`Challenge.lean` is deliberately excluded from build targets because it
contains the intentional statement placeholders described above.

The local build and whole-module axiom audit are documented in
[the pinned-build record](verification/pinned_build_record.json). The audit
allows only `propext`, `Classical.choice`, and `Quot.sound`, and rejects
`sorryAx` and any other axiom.

This independently tested pin is **not claimed to be AXLE's exact Mathlib
revision**. AXLE's public environment metadata reports the Lean toolchain
but exposes no Mathlib commit for its stock environment (`repo_url` and
`revision` are `null`). The earlier AXLE record is preserved separately.

## GitHub Actions

The [Lean verification workflow](https://github.com/francescocellarosimath/gaussian-squarefree-percolation/actions/workflows/lean.yml)
runs on each push and pull request and can also be started with **Run workflow**
in GitHub's **Actions** tab. It uses the committed toolchain and dependencies,
builds the full proof with `--wfail`, and audits every declaration defined in
`GaussianPercolationAll_clean` for unapproved axioms.

A successful run has a green check mark. Open a run to read the build and
audit logs. The badge above displays GitHub's current workflow status; the
saved local verification record does not assert that a GitHub run has passed.

The workflow pins both third-party actions by full commit SHA and grants
read-only repository permissions. No local Lean installation is needed to
view or trigger GitHub's checks.

## Provenance and license

The formalization was developed in a DeepSeek-assisted session. Subsequent
Lean/Mathlib compatibility changes and warning cleanup were made with Codex.
This release preserves the checked source, including its original header.
Human author/copyright attribution should be completed by the project owner
when preparing the final public release; no additional contributor identities
are inferred here.

The source header declares the Apache License 2.0. The corresponding license
text is included in [LICENSE](LICENSE).
