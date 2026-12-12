# Agent working agreement

These instructions apply throughout this public repository.

## Small PRs and human review

- Work on a feature branch based on the latest `main`. Keep each PR focused on one task, one documentation change, or one anonymous answer package.
- Read applicable instructions and relevant files before editing. Preserve unrelated work.
- Tony reviews and merges PRs. Do not push directly to `main`, merge PRs, or enable automatic merging.
- Describe the resulting change and validation. Use a draft PR when material work remains unvalidated.

## Public content boundary

- Publish versioned task definitions, neutral grading instructions, and original anonymous answer text with neutral task/hash metadata.
- Keep generating-model identities, engine and hardware configurations, configuration/run IDs, timing data, raw API envelopes, and identity mappings out of this repository.
- Keep all grades, critiques, rankings, accuracy flags, and adjudications in private records. This applies to files, branches, commits, PR descriptions/comments, and issues.
- Do not publish private repository links, records links, account addresses, workstation paths, credentials, model weights, or large raw artifacts.
- Start from this repository's history. Do not import operational Git history or metadata from private workflows.

## Task integrity

- Assign sequential `TASKNNNN` IDs at adoption and record versions separately. Use the same ID under tasks, grading and answers. See the [task catalog](README.md#tasks) for historical release names. Preserve adopted model prompts, input snapshots, provenance, and rubrics byte for byte; changes affecting task meaning or comparability require a new version.
- Documentation-only maintenance may clarify instructions or repair links without changing the task version. Document the scope and update checksums only for changed documentation; preserve unchanged task-file checksums.
- Keep source attribution, corrections, and prompt transformations explicit. Validate provenance and hashes against the actual bytes.
- Generating models receive only the permitted input files. Repository visibility does not authorize adding rubrics, graders, expected answers, or held-out documentation to their requests.
- Preserve original requests and responses privately. Publish only the unmodified answer text; record normalization or intervention separately.

## Anonymous packages and independent judging

- Use random, stable answer IDs that reveal no generating identity or run order.
- Inspect package contents, filenames, manifests, branch names, commit/PR text, and available history for generating-model or run-identity leakage before publication.
- Inspect answer text for self-identification. Do not silently redact or rewrite a scored answer; flag unresolved leakage privately before representing a package as blinded.
- Freeze an explicit package file list and Git commit for judging. Include only the task, source, rubric, grading instructions, anonymous answer, and neutral manifest needed for assessment.
- Keep previous assessments and generator information out of judging contexts. Access to private experiment records must remain separate from access to this public repository.
- Return assessments privately. Do not add judge output or candidate-specific evaluation commentary here.

## Validation

- For task imports, check every checksum, preserved file bytes, source/prompt transformations, relative links, and the public-content boundary.
- For documentation changes, review the diff and links; do not add tests that merely mirror prose.
- For executable changes, run checks appropriate to the behavior. State when MATLAB, a GPU, an engine, or another required tool was unavailable.
- Distinguish prepared packages, static validation, runtime checks, and actual benchmark measurements. Never describe an unexecuted test as passing.
