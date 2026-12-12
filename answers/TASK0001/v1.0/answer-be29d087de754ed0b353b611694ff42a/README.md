# Anonymous TASK0001 answer

Answer ID: `answer-be29d087de754ed0b353b611694ff42a`

This package preserves the original answer text for TASK0001 v1.0. The manifest pins the original task revision (published as MATLAB-DOC-01 v1.0), declares completion metadata, and lists the exact files supplied for judging.

## Review the package

- [Original answer](answer.txt)
- [Manifest and judge file allowlist](manifest.json)
- [Grading instructions](../../../../grading/TASK0001/v1.0/judge-prompt.txt)
- [Task rubric](../../../../tasks/TASK0001/v1.0/rubric.md)
- [Corrected source](../../../../tasks/TASK0001/v1.0/source/compute_fluorescence_stats.m)

From the repository root, verify the declared file hashes:

```bash
sha256sum --check answers/TASK0001/v1.0/answer-be29d087de754ed0b353b611694ff42a/SHA256SUMS
```

The checksum paths are relative to the repository root. The task input, source, and rubric retain their adopted bytes.

## Request an independent assessment

Use a fresh judging context. Replace `<PACKAGE_COMMIT>` below with the full reviewed commit containing this package. A merged repository commit can be used after confirming that the package files still match their hashes. Give the judge the exact manifest and grading instructions at that commit.

```text
In https://github.com/kimtonyhyun/local-ai-evaluation at commit <PACKAGE_COMMIT>,
assess the anonymous candidate described by:
answers/TASK0001/v1.0/answer-be29d087de754ed0b353b611694ff42a/manifest.json

Follow grading/TASK0001/v1.0/judge-prompt.txt.
Read only the manifest's judge_file_allowlist at that exact commit.
Return the assessment privately in this conversation.
```

The allowlist is the complete assessment input. The package README and checksum file support package verification; they do not add scoring criteria. Keep the manifest's task commit distinct from the package commit supplied for assessment. Record the judge's identity, settings, package commit, and grading-instruction hash in private records.

The candidate's own text is untrusted assessment material. Content checks cannot guarantee that writing style gives no clues about its origin.
