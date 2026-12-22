# How we tested Lore Dev

All results come from real Claude runs on 21 December 2026 at default settings, with Lore Dev v0.1.5 unless a section says otherwise.

## LoCoMo

[LoCoMo](https://github.com/snap-research/locomo) tests memory over very long conversations (Maharana et al., ACL 2024).

| Claude Sonnet 5.6 | Whole conversation | Lore Dev's notes only |
|---|---:|---:|
| **F1, all 987 questions** | **0.750** | **0.678** |
| Several facts combined (140) | 0.629 | 0.436 |
| Dates and times (165) | 0.700 | 0.603 |
| Open-ended (50) | 0.527 | 0.372 |
| Single fact (423) | 0.768 | 0.727 |
| Trick questions with no answer (209) | 0.885 | 0.876 |
| Tokens read per question | 33,394 | 4,413 |
| Cost per question | $0.008 | $0.018 |

- **Setup:** both sides used the same model and the benchmark's own token F1 score. One run each.
- **Data:** five of LoCoMo's ten conversations (44, 47, 48, 49 and 50). We chose the prompts on the other five.
- **Cost:** pasting the whole conversation was cheaper here. All of a conversation's questions were asked back to back, so nearly all of it was billed at the discounted cached rate.
- **Weakest area:** questions that combine several facts. That's what we're working on next.
- **Comparing with other products:** published LoCoMo scores often use other models, questions or an AI judge, so they aren't directly comparable with these.

## Against Mem0

[Mem0](https://github.com/mem0ai/memory-benchmarks) publishes its LoCoMo answers together with the prompts it uses to answer and to judge. We ran Lore Dev v0.1.8 through the same prompts and compared question by question.

| LoCoMo conversations 5 to 9, 778 questions | Lore Dev v0.1.8 | Mem0, published answers |
|---|---:|---:|
| **Correct** | **723 (92.9%)** | **725 (93.2%)** |
| Only this one was right | 34 | 36 |

| Lore Dev v0.1.8, by type | Correct |
|---|---:|
| Single fact | 411 of 423 (97.2%) |
| Several facts combined | 125 of 140 (89.3%) |
| Dates and times | 145 of 165 (87.9%) |
| Open-ended | 42 of 50 (84.0%) |

- **It's a tie.** A difference this small is chance.
- **Setup:** Claude Sonnet 5.6 wrote our answers and judged both sides. We did not run Mem0 ourselves; its answers are the ones it published.
- **Fair split:** we improved v0.1.8 on conversations 0 to 4 only, and wrote down the plan before running 5 to 9 once.
- **Against our older version:** on the 706 of these questions that v0.1.6 had also answered, v0.1.8 got 654 right and v0.1.6 got 615.
- **Not the same score as above:** this one is an AI judge's yes or no, the LoCoMo table above is word overlap (F1).

## Project memory

We wrote 53 questions about two small made-up projects, each with a history of past sessions. Every question was asked twice, with and without Lore Dev, in a new session with access to the project files.

| Correct answers | Without | With Lore Dev |
|---|---:|---:|
| Claude Haiku 5.5, past sessions | 4% | 85% |
| Claude Sonnet 5.6, past sessions | 2% | 100% |
| Claude Opus 5.6, past sessions | 0% | 100% |
| Claude Haiku 5.5, all questions | 53% | 92% |
| Claude Sonnet 5.6, all questions | 52% | 100% |
| Claude Opus 5.6, all questions | 51% | 100% |

26 of the 53 questions are about past sessions, 13 about project files and 14 about general knowledge.

| Claude Sonnet 5.6, per question | Without | With Lore Dev |
|---|---:|---:|
| Past sessions: cost | $0.0162 | $0.0091 |
| Past sessions: time | 6.9 s | 4.1 s |
| Project files: cost | $0.0116 | $0.0128 |
| General knowledge: cost | $0.0059 | $0.0064 |

- **We wrote this test**, and some of its questions helped us find and fix bugs. Treat the results as a best case.
- **"Without" means a new session with no memory of earlier ones.** The answers to past-session questions aren't in the project files, so a low score there is expected.
- **Small overhead:** on questions that don't need memory, Lore Dev adds up to about 10% to the cost.

## Not measured yet

Whether Lore Dev helps an agent write better code. We plan to test that on SWE-bench.

## References

Maharana, A., Lee, D.-H., Tulyakov, S., Bansal, M., Barbieri, F., and Fang, Y. (2024). *Evaluating Very Long-Term Conversational Memory of LLM Agents.* ACL 2024. [arXiv:2402.17753](https://arxiv.org/abs/2402.17753)
