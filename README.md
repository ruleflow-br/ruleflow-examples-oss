# RuleFlow Examples

Synthetic, executable decision and workflow models for [RuleFlow Engine v0.12.0](https://github.com/ruleflow-br/ruleflow-engine-oss/releases/tag/v0.12.0). The engine is written in Rust and these JSON models demonstrate validation, decision tables, expressions, branching, result merging and ASL compilation.

These examples are deliberately simplified technical test fixtures. They do not represent actual lending, identity-screening, compliance or financial policies. Use synthetic data only; do not deploy or use them to make decisions about real people. The verification script only tests decisions and compiles workflow definitions locally; it does not execute the workflows' service tasks, perform transactions, create accounts or provision AWS resources.

## Models

- [Loan approval](loan-approval/project.json): sequential decisions, gateway, human task, retry and catch.
- [KYC onboarding](kyc-onboarding/project.json): chained decisions, parallel branches, human review and wait step.

## Run locally

Install Rust 1.88.0 or newer, Git, curl and jq.

```sh
git clone --branch v0.12.0 https://github.com/ruleflow-br/ruleflow-engine-oss.git
cd ruleflow-engine-oss
RULEFLOW_ENGINE_ADDR=127.0.0.1:8090 cargo run --locked -p ruleflow-server
```

In another terminal:

```sh
git clone https://github.com/ruleflow-br/ruleflow-examples-oss.git
cd ruleflow-examples-oss
bash scripts/verify.sh loan-approval/project.json
bash scripts/verify.sh kyc-onboarding/project.json
```

Both runs validate the model, check every embedded decision case and verify that workflow definitions compile to ASL with namespaced decision results. The HTTP server is intended for local use, not directly exposing to the internet.

The former hosted commercial service has been discontinued. No account, cloud credentials or external service is needed. Development is human-led with AI-assisted tooling. The source snapshot excludes the former live-service integration tests.

## License

Apache-2.0 — see [LICENSE](LICENSE) and [NOTICE](NOTICE).
