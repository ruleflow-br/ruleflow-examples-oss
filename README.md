# RuleFlow Examples

**Executable synthetic decision and workflow models, with standalone local verification and an interactive browser catalog.**

[![CI](https://github.com/ruleflow-br/ruleflow-examples-oss/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/ruleflow-br/ruleflow-examples-oss/actions/workflows/ci.yml) [![Security](https://github.com/ruleflow-br/ruleflow-examples-oss/actions/workflows/security.yml/badge.svg?branch=main)](https://github.com/ruleflow-br/ruleflow-examples-oss/actions/workflows/security.yml) [![License](https://img.shields.io/badge/license-Apache--2.0-blue)](https://github.com/ruleflow-br/ruleflow-examples-oss/blob/main/LICENSE) [![Engine](https://img.shields.io/badge/engine-v0.12.0-blue)](https://github.com/ruleflow-br/ruleflow-engine-oss/releases/tag/v0.12.0)

**[Try Workflow Studio](https://ruleflow-br.github.io/ruleflow-wasm-oss/workflow.html) · [Explore the Rust engine](https://github.com/ruleflow-br/ruleflow-engine-oss) · [Portfolio walkthrough](https://github.com/ruleflow-br/.github/blob/main/PORTFOLIO.md)**

This repository contains standalone synthetic, executable decision and workflow models for [RuleFlow Engine v0.12.0](https://github.com/ruleflow-br/ruleflow-engine-oss/releases/tag/v0.12.0). The engine is written in Rust and these JSON models demonstrate validation, decision tables, expressions, branching, result merging and ASL compilation.

These examples are deliberately simplified technical test fixtures. They do not represent actual lending, identity-screening, compliance or financial policies. Use synthetic data only; do not deploy or use them to make decisions about real people. The verification script only tests decisions and compiles workflow definitions locally; it does not execute the workflows' service tasks, perform transactions, create accounts or provision AWS resources.

## Standalone models

| Model | Decisions | Workflow features |
| --- | --- | --- |
| [Loan approval](loan-approval/project.json) | Risk classification and pricing | Sequential decisions, gateway, human task, retry/catch |
| [KYC onboarding](kyc-onboarding/project.json) | Screening classification and outcome | Chained decisions, parallel branches, human review, wait |

Each project file includes a versioned model, decision rules, test inputs and expected outputs, and workflow steps. As a reviewer, start with the `decisions` and `workflows` arrays. See [how verification works](#what-verification-checks).

## Interactive model catalog (browser)

The [WASM repository](https://github.com/ruleflow-br/ruleflow-wasm-oss) contains four additional editable browser projects and their scenario presets. The static [Workflow Studio](https://ruleflow-br.github.io/ruleflow-wasm-oss/workflow.html) executes the actual v0.12.2 Rust engine locally, with a drag-and-drop canvas, scoped breakpoints, step-by-step execution, a live timeline and before/after variable snapshots. It never needs a hosted backend.

| Browser project | Scenarios | Source |
| --- | --- | --- |
| Order fulfillment | Expedited, standard, caught dispatch failure | [JSON model](https://github.com/ruleflow-br/ruleflow-wasm-oss/blob/main/playground/order-workflow.json) |
| Credit application review | Manual assessment, routine assessment, caught identity failure | [JSON model](https://github.com/ruleflow-br/ruleflow-wasm-oss/blob/main/playground/credit-review-workflow.json) |
| Transaction risk triage | High synthetic risk, routine transaction, large synthetic amount | [JSON model](https://github.com/ruleflow-br/ruleflow-wasm-oss/blob/main/playground/fraud-triage-workflow.json) |
| Document approval | Human review, routine document, caught archive failure | [JSON model](https://github.com/ruleflow-br/ruleflow-wasm-oss/blob/main/playground/document-approval-workflow.json) |

The browser models live in the WASM repository to avoid duplicate fixtures. All are synthetic software demonstrations, not actual credit, fraud, identity or compliance policies. The [Chromium regression and deployment pipeline](https://github.com/ruleflow-br/ruleflow-wasm-oss/actions/runs/51966055974) verifies real interpreter execution, debugger behavior, trace parity and new example scenarios independently of this repository's standalone checks.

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

## What verification checks

The [verification script](scripts/verify.sh) validates each project with `/v1/validate`, evaluates its embedded decision cases with `/v1/decision-tests`, and compiles its workflows with `/v1/compile-workflow`. It checks for namespaced decision result paths, so downstream steps can read earlier decisions without replacing original inputs.

The standalone checks are local tests, not workflow simulation or validation of financial/compliance policies. To simulate the browser catalog, use Workflow Studio. A passing check ends with `all checks passed`. CI builds the exact public v0.12.0 release commit and runs both standalone models over loopback. See [CI evidence](https://github.com/ruleflow-br/ruleflow-examples-oss/actions/runs/51955466768) and [security checks](https://github.com/ruleflow-br/ruleflow-examples-oss/actions/runs/51955466730). The interactive browser separately pins [engine v0.12.2](https://github.com/ruleflow-br/ruleflow-engine-oss/commit/2bac338c8d8780033573b071882e7441cfde9ebf). The HTTP server is intended for local use, not direct internet exposure.

The former hosted commercial service has been discontinued. No account, cloud credentials or external service is needed. Development is human-led with AI-assisted tooling. The source snapshot excludes the former live-service integration tests.

## Related projects

- [Engine and architecture](https://github.com/ruleflow-br/ruleflow-engine-oss)
- [WASM browser playground and workflow debugger](https://github.com/ruleflow-br/ruleflow-wasm-oss)
- [HTTP integration examples](https://github.com/ruleflow-br/integrations)
- [Organization overview](https://github.com/ruleflow-br)

## Contributing and license

See [CONTRIBUTING.md](CONTRIBUTING.md). Licensed under [Apache-2.0](LICENSE); see [NOTICE](NOTICE).
