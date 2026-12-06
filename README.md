# local-ai-evaluation

Public, versioned tasks and anonymous candidate answers for independent evaluation of coding and documentation models.

## Tasks

| Task | Version | Purpose |
| --- | --- | --- |
| [MATLAB-DOC-01](tasks/MATLAB-DOC-01/v1.0/README.md) | v1.0 | Write a MATLAB help block for a fluorescence-statistics function. |

Task packages contain the permitted model input, reviewer source, rubric, provenance, and checksums. For DOC-01, send only `prompt.txt` to the generating model; the other files are held out from that request.

## Independent assessment

Pin a repository commit and specify the exact task version and anonymous answer files. Give the judge only the named grading package, including the task's rubric and source. Use a fresh assessment context without previous reviews or scores.

Report content scores, format, completion, supporting evidence, and unsupported claims separately as the task rubric requires. Return assessments to the experiment owner privately; do not add grades or answer-specific critiques to this repository, PRs, or issues.

## Public repository scope

This repository contains task definitions, neutral assessment instructions, and unmodified anonymous answers with hashes. Model identities, engine and hardware configurations, runners, raw API envelopes, performance measurements, identity mappings, and all assessment results belong in private records.

Anonymous answer IDs must not encode a model, configuration, timestamp, or run order. Public availability does not guarantee that a task is unseen or that writing style cannot suggest its source. No candidate answers are included in this initial task package.

Changes use small, focused PRs reviewed and merged by Tony. See [AGENTS.md](AGENTS.md) for the working agreement.
