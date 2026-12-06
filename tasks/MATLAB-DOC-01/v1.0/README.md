# MATLAB-DOC-01 v1.0

Write a MATLAB help block for one short fluorescence-statistics function. This is a single-request documentation benchmark assessed against code-grounded criteria.

## Inputs and held-out material

Send **only `prompt.txt`**, unchanged, as the user message in a fresh conversation. It already embeds the function with its old help block removed. No checkout, attachments, tool access, repository browsing, or production dependencies are needed for inference.

Keep `rubric.md`, this README, the benchmark source snapshot, provenance, and checksums out of the model request. The source under `source/` includes the preallocation correction described below and is for reviewer inspection, not a second model input.

Use a common, generous output cap, initially 2048 tokens. Preserve the prompt and record generation settings privately when comparing implementations. Keep full requests/responses, generating identities, and technical measurements outside this public repository.

## Source and correction

The upstream source is pinned to `kimtonyhyun/analysis` commit `8169afe0e025fc683a4e28997d7e31f2dfce4d95`, path `image_op/compute_fluorescence_stats.m`. The benchmark snapshot applies one correction: in the HDF5 (`ischar(M)`) branch, preallocate with `F = zeros(num_frames, 3, 'single')` instead of using the filename's `size(M,3)`. The array-input branch is unchanged.

`provenance.json` distinguishes upstream and corrected benchmark hashes and records both transformations. When composing the prompt, remove only the contiguous help-comment lines immediately after the corrected function's declaration; preserve its remaining code and inline comments.

## Candidate answers and assessment

Preserve the exact returned answer text, including any prose or Markdown. Assign a random answer ID that encodes no generating identity or run order. Anonymous text and neutral task/hash metadata may be added through a reviewed PR after package checks; full API envelopes and identity mappings remain private.

Follow the repository's [independent assessment instructions](../../../README.md#independent-assessment). Pin the task/rubric revision and exact package files. Assess the original answer with `rubric.md` and the corrected source. Record content scores, format status, completion/truncation, evidence, and accuracy flags separately.

Keep all assessments, explanations, judge details, and adjudications in private records. Do not publish them in repository files, PRs, issues, or commit messages. An experiment coordinator's unblinded review, when used, is recorded privately before independent judging and is not included in the judge's package.

For timing experiments, begin with one request at a time, an excluded warm-up, and three measured repetitions. A new conversation does not clear a server prefix cache: record cache state privately and separate cached, uncached, and unknown measurements. Keep quality scores separate from timing.

## Verify the package

From the repository root:

```bash
(
  cd tasks/MATLAB-DOC-01/v1.0
  sha256sum --check SHA256SUMS
)
```

The prompt, corrected source, provenance, and rubric are unchanged from the adopted v1.0 task. This public-facing README replaces implementation-specific run examples with neutral instructions; only its entry in `SHA256SUMS` changes. This documentation maintenance does not change the benchmark input or scoring criteria.

## Evaluation limits and validation status

The rubric is a reproducible review aid, not an automated correctness proof. The package has been checked statically against the corrected benchmark source and recorded upstream transformation. MATLAB and the external HDF5 helpers have not been executed as part of this import. Claims about unseen helpers are outside the benchmark. No candidate answers are included in this initial package.

Changing the model prompt, source, or scoring criteria requires a new task version.
