# TASK0002 v1.0 · PCA/ICA operator guide

Can a new lab member follow a movie through six MATLAB files, choose compatible options, and interpret the resulting candidate filters and traces?

## Generation

Send only [prompt.txt](prompt.txt) as one user message. It contains the assignment and all six MATLAB files in reading order. Preserve the response verbatim. The task needs no movie, tools, outside documentation or execution. A model may have seen this public code before.

## Review

Use the [rubric](rubric.md) and [independent grading instructions](../../../grading/TASK0002/v1.0/judge-prompt.txt). Evaluate the guide against the supplied revision, including its limitations. A technically correct discussion of PCA in general cannot establish how data move between these functions.

The [source snapshots](source/) come from [kimtonyhyun/analysis](https://github.com/kimtonyhyun/analysis/tree/8169afe0e025fc683a4e28997d7e31f2dfce4d95/pca_ica). The upstream overview and external helpers are outside the task. The [provenance record](provenance.json) gives the ordered files, hashes and prompt construction. Two benchmark snapshots differ from upstream. [run_pca.m](source/run_pca.m) requires an explicit PC count, keeps all pixels and supports both the median filter flag and an optional positive integer halfwidth. [compute_spatiotemporal_ica_input.m](source/compute_spatiotemporal_ica_input.m) divides each mixed row by its L2 norm. The other four files are unchanged.

Run `sha256sum --check SHA256SUMS` from this directory. Verify the grading instructions separately against the digest in the provenance record. A judging package must pin its own commit and allowlist the manifest, prompt, six source snapshots, rubric, grading instructions and one anonymous answer.
