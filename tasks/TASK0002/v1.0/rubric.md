# TASK0002 v1.0 · Held-out operator guide rubric

Judge only the original guide against the supplied code. Accept equivalent terminology and any workable example. For C05–C08, use the two-step scoring rules below. For all other rows, award 2 for the full target, 1 for useful, accurate but incomplete coverage, and 0 for omission or a material contradiction of that criterion. Score each row once. Assign a single root error to the most relevant row unless there is a separate error elsewhere. Sum out of 20.

In the references below, P = run_pca.m, C = compute_pca.m, I = run_ica.m, M = compute_spatiotemporal_ica_input.m, W = compute_ica_weights.m and R = compute_ica_pairs.m. Lines are one-based within each snapshot.

| ID | Full-credit target | Evidence |
| --- | --- | --- |
| C01 | Provides an ordered MATLAB example calling both entry points without return values, using the actual PCA filename and feasible counts. Identifies a writable working directory, the six functions and external dependencies including load_movie, threshold_ic_filter, save_rec and medfilt2. A reader can locate prerequisites without invented installation steps. | P 1–8, 42–52, 75–85, I 1–6, 25–30, 38–44 |
| C02 | Explains height × width × frames and optional per-frame median filtering before PCA. Filtering is off by default. A bare medfilt flag selects 3 × 3 and a positive integer halfwidth h selects a square of side 1 + 2h. | P 4–5, 11–12, 25–32, 42–60 |
| C03 | Explains the required num_PCs name/value pair, the positive integer requirement and a practical check against movie dimensions or rank before choosing the count. | P 3–8, 17–24, 38–40, 72, C 13–34 |
| C04 | Connects full movie loading, reshaping to pixels × frames, spatial mean subtraction per frame and the frames × frames covariance eigensolve that produces temporal PCs. | P 42–44, 62–72, C 13–25 |
| C05 | Explains the printed estimate of 4 × frames² bytes. Converting C to double requires 8 × frames² bytes for the covariance matrix alone. Includes the movie itself in the memory budget. | P 42–44, 62–72, C 13–25 |
| C06 | Explains pca_nN.mat, info, filters, traces and the singular-value vector S. Distinguishes requested N from retained K after removal of nonpositive eigenvalues. Gives K × (height × width) and K × frames and checks the ICA count against actual K before proceeding. | P 72–85, C 25–43, 51–54, M 3–11, W 4–8, I 38–41 |
| C07 | Shows reuse of a PCA file with changed mu. Explains 0 spatial, 1 temporal and intermediate horizontal concatenation weighted by 1−mu and mu, then L2 normalization of each nonzero concatenated row to unit length. | I 5–16, M 5–15 |
| C08 | Explains random initialization, iterative updates with orthogonalization and the stopping test. Successive corresponding directions must align up to sign (1 − minimum absolute cosine ≤ 1e-5). Gives the iteration cap of 750. Warns that reaching the cap prints a message and processing can continue with the current weights. | W 7–30, I 14–30 |
| C09 | Distinguishes timestamped icaw files containing info and ica_W from the final record. Identifies compute_ica_pairs as the supplied way to recover pairs from matching PCA and weight files. A call or a clear explanation suffices. Manual products alone earn at most partial credit. Connects the transposed weights to multiplication of both PCA arrays and the resulting height × width × IC filters and frames × IC traces. | I 16–30, R 1–19 |
| C10 | Explains joint reordering by descending trace skewness, then 3 × 3 median filtering of spatial filters and threshold_ic_filter with argument 0.1 before save_rec. Reconstructed pairs lack these final steps. Describes the limit of what can be inferred about final storage and candidate identity. | R 21–26, I 29–46 |

## Partial credit for C05–C08

Award 1 point when the guide explains the operation in the middle column. Award 2 points total only when it also meets the full target above without a substantive technical error in that criterion. A missing or incorrect detail in the last column leaves the first point intact. Award 0 if the guide omits or contradicts the operation itself. Flag substantive errors separately.

| ID | Operation needed for 1 point | Examples that limit the score to 1 |
| --- | --- | --- |
| C05 | Reports the printed four-byte covariance estimate as a formula or through correct numerical examples showing quadratic growth with frame count. | Treats the estimate as the entire budget or misses the conversion to double. |
| C06 | Identifies the PCA file as storing spatial filters, temporal traces and singular values for later use. | Describes saved S as a diagonal matrix or assumes the requested count always equals the retained count. |
| C07 | Explains that the same PCA results can be reused and that mu controls the relative contributions of spatial filters and temporal traces. | Omits or misstates the concatenation or row normalization. |
| C08 | Explains that ICA iteratively refines weights to separate components. | Reverses the convergence test or omits the iteration limit or what happens at that limit. |

## Reporting

- Format passes for a standalone Markdown guide with an identifiable MATLAB walkthrough and no surrounding commentary. Assess technical correctness separately. Accept ordinary headings, lists and code blocks in any order.
- Report finish reason and truncation separately from content. List unsupported claims with file and line evidence, or explicitly report none. Do not subtract extra points for flags.
- Examples of unsupported claims include guaranteed convergence, a specific final filename inferred from save_rec, a precise threshold formula for an absent helper, or confirmation that every candidate is a cell. Examples of parameter choices are acceptable when presented as examples.
- A clean pass requires 20/20, format pass, no substantive unsupported claims and known untruncated completion. Report unknown completion as unknown. No MATLAB execution, literature review or diagnosis of unseen helpers is required.
