
## EU AI Act compliance

This app is checked against the EU AI Act with the `eu-ai-act-guardrails` skill (repo: https://github.com/OWC-26/EU-AI-Governance-check-).

- Before designing or changing any AI feature, run the `eu-ai-act-guardrails` skill and update `docs/AI-ACT-CHECK.md`.
- Classify per feature. If a feature is Prohibited, stop and propose a redesign. If it is High-risk, flag it for legal review.
- Mark generated images, video, audio and text in a machine-readable way, and never strip provenance metadata.
- Show an "AI" notice at the start of any chatbot conversation.
- Keep a human in the loop for any decision about a person (hiring, grading, credit, access).
- Never infer emotions of employees or students from face, voice or video.
- Re-run the check before each release and when a feature's purpose or users change.
