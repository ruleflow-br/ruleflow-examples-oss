# Contributing to RuleFlow Examples

Keep examples focused on engine capabilities, not operational business policies. Use synthetic inputs and descriptive expected outputs.

- Create a project JSON file with the supported RuleFlow Model version and regression cases.
- Verify the model against the public engine release as described in [README.md](README.md).
- Add the local verification command to CI when introducing a new model.
- Describe which rule or workflow behavior the example demonstrates and any limits.

Never include real applicant/customer data, credentials, live service URLs or external workflow actions that the verification script would execute. Report security issues privately using the [engine security policy](https://github.com/ruleflow-br/ruleflow-engine-oss/blob/main/SECURITY.md).

Contributions are subject to the [Apache-2.0 license](LICENSE), unless otherwise explicitly stated under its contribution terms.
