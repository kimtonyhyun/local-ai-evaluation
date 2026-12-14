# TASK0002 v1.0 · Held-out operator guide rubric

Judge only the original guide against the supplied code. Accept equivalent terminology and any workable example. Award 2 for the full target, 1 for useful, accurate but incomplete coverage, and 0 for omission or a material contradiction of that criterion. Score each row once. Assign a single root error to the most relevant row unless there is a separate error elsewhere. Sum out of 20.

In the references below, P = run_pca.m, C = compute_pca.m, I = run_ica.m, M = compute_spatiotemporal_ica_input.m, W = compute_ica_weights.m and R = compute_ica_pairs.m. Lines are one-based within each snapshot.

| ID | Full-credit target | Evidence |
| --- | --- | --- |
| C01 | Provides an ordered MATLAB example calling both entry points without return values, using the actual PCA filename and feasible counts. Identifies a writable working directory, the six functions and external dependencies including load_movie, threshold_ic_filter, save_rec, medfilt2 and local_maxima_2D for automatic selection. A reader can locate prerequisites without invented installation steps. | P 1–4, 52–62, 79–81, 116–129, I 1–6, 25–30, 38–44 |
| C02 | Explains height × width × frames, optional per-frame median filtering before projection, default off and 3 × 3 when enabled alone. Explains the halfwidth rule and that isinteger checks the type, so an ordinary double literal such as 2 does not select halfwidth 2. | P 24–49, 52–75 |
| C03 | Explains automatic PC selection from the count of local maxima in the time maximum projection, clamped to 300–1000, and the manual num_PCs override. Gives a practical check on the request against movie dimensions or rank. | P 24–30, 45–47, 72–95, C 13–34 |
| C04 | Connects full movie loading, pixels × frames, spatial mean subtraction per frame, and the frames × frames covariance eigensolve. Explains quadratic memory growth and why the printed four-byte estimate is not a peak RAM budget given double conversion. | P 52–54, 97–113, C 13–25 |
| C05 | Traces trim across stages. Strictly above-median maximum-projection pixels survive after centering. PCA stores their indices and reduced filters. ICA reshapes using the original height and width without restoring missing pixels. Explains the element-count mismatch and recommends leaving trim off for these drivers. | P 72–75, 101–108, 118–129, R 4–19 |
| C06 | Explains pca_nN.mat, info, filters, traces and the singular-value vector S. Distinguishes requested N from retained K after removal of nonpositive eigenvalues. Gives K × retained pixels and K × frames and checks the ICA count against actual K before proceeding. | P 113–129, C 25–43, 51–54, M 3–11, W 4–8, I 38–41 |
| C07 | Shows reuse of a PCA file with changed mu. Explains 0 spatial, 1 temporal and intermediate horizontal concatenation weighted by 1−mu and mu, then row division by the square root of the row norm. Avoids claiming exact unit normalization. | I 5–16, M 5–15 |
| C08 | Explains random initialization, iterative updates with orthogonalization and a direction-based stopping test. Gives tolerance 1e-5 and cap 750. Warns that reaching the cap prints a message and processing can continue with the current weights. | W 7–30, I 14–30 |
| C09 | Distinguishes timestamped icaw files containing info and ica_W from the final record. Explains how to use compute_ica_pairs with the matching PCA and weight files. Connects the transposed weights to multiplication of both PCA arrays and the resulting height × width × IC filters and frames × IC traces. | I 16–30, R 1–19 |
| C10 | Explains joint reordering by descending trace skewness, then 3 × 3 median filtering of spatial filters and threshold_ic_filter with argument 0.1 before save_rec. Reconstructed pairs lack these final steps. Describes the limit of what can be inferred about final storage and candidate identity. | R 21–26, I 29–46 |

## Reporting

- Format passes for a standalone Markdown guide with an identifiable MATLAB walkthrough and no surrounding commentary. Assess technical correctness separately. Accept ordinary headings, lists and code blocks in any order.
- Report finish reason and truncation separately from content. List unsupported claims with file and line evidence, or explicitly report none. Do not subtract extra points for flags.
- Examples of unsupported claims include guaranteed convergence, automatic pixel restoration, a specific final filename inferred from save_rec, a precise threshold formula for an absent helper, or confirmation that every candidate is a cell. Examples of parameter choices are acceptable when presented as examples.
- A clean pass requires 20/20, format pass, no substantive unsupported claims and known untruncated completion. Report unknown completion as unknown. No MATLAB execution, literature review or diagnosis of unseen helpers is required.
