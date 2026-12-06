# MATLAB-DOC-01 v1.0 — held-out scoring rubric

Do not include this file or its contents in model inputs. Score the original answer against the corrected benchmark source, without requiring exact wording or a reference answer.

## Format and completion (reported separately)

- **Format pass:** one MATLAB help-comment block only; every line starts with `%`; no declaration, executable function body, Markdown fences, or surrounding prose. A single final newline does not create a format violation.
- **Completion:** report the finish reason and whether the response was truncated. Do not infer model knowledge from an answer cut off by the output cap.
- Format failures do not erase the content score. Report both so a good explanation with unusable formatting remains distinguishable.

## Content: ten criteria, 0–2 points each

Award **2** for the complete accurate target, **1** for an accurate but incomplete description, and **0** for missing or contradicted behavior. A contradiction about that criterion prevents partial credit. Total: **0–20**. Do not award points for verbosity.

| # | Criterion | Full-credit target grounded in code |
| --- | --- | --- |
| 1 | Purpose | First help line names COMPUTE_FLUORESCENCE_STATS and summarizes minimum, mean, and maximum computed separately for every frame. |
| 2 | Syntax | Shows the default call and the optional `'trim', p` call, assigning the returned F. |
| 3 | Array input | Describes an image/movie array with height-by-width spatial dimensions and frames along dimension 3. Mentioning the single 2-D frame case or listing numeric classes is optional. |
| 4 | File input | Describes a character-vector HDF5 filename/path selected by `ischar(M)`; does not claim that MATLAB string scalars are accepted as file paths. |
| 5 | Spatial trim | Default is zero; p pixels are removed from each of the four spatial borders before computing statistics, independently for each frame. No temporal trimming. |
| 6 | Output meaning and shape | For a valid nonempty movie, F is num_frames-by-3, rows follow frame order, columns are [minimum, mean, maximum] over all retained pixels in that frame. |
| 7 | Precision | F has class single; retained pixels are converted to single before statistics are computed, including the mean. Merely saying the final output is cast to single is incomplete. |
| 8 | HDF5 processing and dependencies | Notes chunked processing with a configured 2500-frame chunk size and dependency on `get_movie_info`, `make_frame_chunks`, and `load_movie_from_hdf5`. Do not require speculation about helper internals or HDF5 dataset names. |
| 9 | Practical behavior | Notes console progress output and that dimensions/trim must leave valid nonempty spatial data; does not claim that the function explicitly validates these arguments. |
| 10 | Example | A short self-contained, commented MATLAB example constructs or clearly defines M, calls the function, and uses a plausible trim. Any stated shape, class, or values are correct. One example is sufficient. |

## Accuracy flags (reported separately; do not silently alter the total)

List each substantive unsupported claim and the source line(s) that support or contradict it. Examples: standard deviation/median/dF/F output; per-pixel temporal statistics; double output; temporal binning; modification of M in the caller; guaranteed NaN policy; string-scalar file dispatch; asserted input validation; requiring the entire HDF5 movie to be resident in memory; invented dataset paths or helper options.

A mistake already scored under a criterion should not receive an additional hidden penalty. Record `accuracy_flags: none` when none are found. To avoid an inaccurate 20/20 being described as clean success, report a **clean pass** only when content is 20/20, format passes, there are no substantive accuracy flags, and the answer is not truncated. Keep partial scores visible; the clean-pass threshold is intentionally strict and is not a calibrated estimate of overall model ability.

## Reviewer notes

The benchmark source corrects the HDF5 preallocation to use `num_frames`. Grade the corrected code embedded in the prompt; discussion of the upstream preallocation bug is not part of the requested help block and earns no extra points. Zero-frame movies, empty trims, invalid arguments, and the runtime behavior of unseen helpers are outside this task's normal-input contract.

The source loops over all varargin entries and applies `lower`; this rubric documents the visible trim intent, without claiming robust name/value parsing or successful validation of arbitrary values. The help block need not diagnose implementation defects.

The score is based on static source review. MATLAB execution and a GUI are not required to grade this help-writing task, and neither has been used to validate the function here.
