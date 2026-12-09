# Upload to GitHub

1. Extract `GaussianPercolation_GitHub_CI.zip` on your computer.
2. Open <https://github.com/francescocellarosimath/gaussian-squarefree-percolation>.
3. Choose **Add file → Upload files** (or **uploading an existing file** on an empty repository).
4. Drag the extracted **contents** into the upload area. They belong at the repository's top level, not inside an extra folder. Include `.github`, `docs`, and `verification` with their contents.
5. On a Mac, press **Command–Shift–.** in Finder to show the hidden `.github` folder before selecting the files.
6. Enter a message such as `Add verified Lean proof and CI`, then click **Commit changes**.
7. Open **Actions → Lean verification**. A green check means both the full proof build and the axiom audit passed. Open the run for its logs.

The essential top-level build files are `GaussianPercolationAll_clean.lean`, `lean-toolchain`, `lakefile.toml`, and `lake-manifest.json`. The workflow must be at `.github/workflows/lean.yml`.

This package was tested locally. A GitHub Actions run is separate and must be checked after upload. Do not upload the ZIP itself as a substitute for its extracted contents.

If `.github` was omitted during upload, create the workflow in GitHub with **Add file → Create new file**. Use the exact filename `.github/workflows/lean.yml`, paste the contents of the ZIP's `lean.yml`, and commit it. This preserves the required workflow path.
