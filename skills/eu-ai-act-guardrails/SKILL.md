---
name: "eu-ai-act-guardrails"
description: "Use when designing, building, reviewing or launching an app or feature that uses AI for EU users, to classify its EU AI Act risk level and list the obligations to build in."
---

# EU AI Act guardrails for app builders

Based on Regulation (EU) 2024/1689 (the AI Act), as amended by the Digital Omnibus on AI (in force since late July 2026). This is a design and build checklist, not legal advice. For anything that lands in Prohibited or High-risk, recommend a check with a lawyer before launch.

## When to use
- Planning a new app or feature that uses an LLM, image/video generation, scoring, ranking, recommendations or any other AI
- Reviewing an existing app before launch or before selling it to EU clients
- A client asks "is this AI Act compliant?"
- Changing what an existing AI feature is used for (a new purpose can change the risk level)

## Step 1 - Is it in scope?
The Act applies when ALL of these hold:
- It is an "AI system": machine-based, infers from inputs how to generate outputs (predictions, content, recommendations, decisions). Calling an LLM or ML model counts. Pure fixed if/then rules written by people do not.
- It is placed on the EU market, used in the EU, or its output is used in the EU (Art. 2(1)). Being based outside the EU does not exempt you.

Out of scope: military/defence/national security only; pure scientific R&D; research and testing before release (real-world testing is NOT exempt); purely personal non-professional use; free open-source releases unless they are prohibited, high-risk or Art. 50 systems.

## Step 2 - What is my role?
- Provider: builds the AI system (or has it built) and releases it under their own name. Building an app on top of a third-party model and selling it under your brand makes you the provider of that app.
- Deployer: uses an AI system under their authority in a professional context (e.g. a client using your app, or you using a tool internally).
- You can be both.
- You BECOME the provider of a high-risk system if you put your name on it, substantially modify it, or change the purpose of any AI system (including a general-purpose one like an LLM) so that it becomes high-risk (Art. 25).
- GPAI model provider: only if you train/release the model itself. Using an API (OpenAI, Anthropic, Mistral etc.) does not make you one; those duties (Art. 53) sit with the model maker.

## Step 3 - Classify the risk (check in this order)

### A. Prohibited (Art. 5) - never build, applies since 2 Feb 2025
Stop and redesign if the feature:
1. Uses subliminal, manipulative or deceptive techniques that materially distort behaviour and are likely to cause significant harm (e.g. dark patterns powered by AI that push people into harmful financial decisions).
2. Exploits vulnerabilities from age, disability or social/economic situation to distort behaviour harmfully.
3. Does social scoring: rates people over time on social behaviour or personal traits, leading to unfair treatment in unrelated contexts or treatment out of proportion.
4. Predicts that a person will commit a crime based only on profiling or personality traits.
5. Builds or expands facial recognition databases by untargeted scraping of images from the internet or CCTV.
6. Infers emotions of people in the workplace or in education (only exception: medical or safety reasons). This includes reading emotion from faces, voice, video calls or other biometric data of employees or students.
7. Uses biometric categorisation to infer race, political opinions, union membership, religious or philosophical beliefs, sex life or sexual orientation.
8. Real-time remote biometric identification in public spaces for law enforcement (narrow exceptions only for authorities).
9. NEW via Omnibus, from 2 Dec 2026: generating realistic non-consensual intimate imagery ("nudifier" apps) and child sexual abuse material.

Fines: up to EUR 35M or 7% of worldwide turnover.

### B. High-risk (Art. 6 + Annex III) - heavy obligations
A system is high-risk if its intended purpose falls in one of these areas:
1. Biometrics: remote biometric identification (not simple verification/login), biometric categorisation by sensitive attributes, emotion recognition (where not already banned).
2. Critical infrastructure: safety components for digital infrastructure, road traffic, water, gas, heating, electricity.
3. Education: deciding admission or placement, evaluating learning outcomes, deciding level of education, proctoring/detecting cheating.
4. Employment and work: recruitment and selection (targeted job ads, filtering CVs, evaluating candidates); decisions on promotion, termination, terms of work; allocating tasks based on behaviour or personal traits; monitoring or evaluating performance and behaviour of workers.
5. Essential services: eligibility for public benefits; creditworthiness and credit scoring (fraud detection excluded); risk assessment and pricing for life and health insurance; triage of emergency calls and dispatch.
6. Law enforcement, 7. migration/asylum/border control, 8. justice and elections (systems meant to influence how people vote).
Also high-risk: AI that is a safety component of a regulated product (toys, machinery, medical devices, vehicles etc., Annex I).

Escape hatch (Art. 6(3)): an Annex III system is NOT high-risk if it does not materially influence decisions AND it only:
- performs a narrow procedural task, or
- improves the result of a previously completed human activity, or
- detects patterns or deviations from earlier decisions without replacing human review, or
- does a preparatory task for an assessment.
BUT: if it profiles natural persons it is ALWAYS high-risk. If you use the escape hatch, document the assessment before launch and register it in the EU database.

When it applies (after Omnibus): Annex III systems from 2 Dec 2027; product-embedded (Annex I) systems from 2 Aug 2028.

### C. Transparency risk (Art. 50) - applies from 2 Aug 2026
- Chatbots and assistants: tell people they are talking to an AI, unless it is obvious.
- Generated content (text, image, audio, video): provider must mark outputs in a machine-readable, detectable way (watermark/metadata such as C2PA). Systems already on the market before 2 Aug 2026 have until 2 Dec 2026. Exempt: assistive editing that does not substantially change the input.
- Deepfakes (realistic image/audio/video of real people, places or events): the deployer must disclose it is AI-generated or manipulated. For clearly artistic, satirical or fictional work, a light disclosure that does not spoil the work is enough.
- AI-generated text published to inform the public on matters of public interest: disclose, unless a human reviewed it and someone holds editorial responsibility.
- Emotion recognition or biometric categorisation (where legal): inform the people exposed.
- Disclosure must be clear, distinguishable, accessible, and given at the latest at first interaction or exposure.

### D. Minimal risk
Everything else (spam filters, recommendations of content, internal productivity helpers, marketing copy drafts). No AI Act duties beyond AI literacy, but GDPR, consumer law and copyright still apply.

## Step 4 - Obligations to build in

### Every AI app (from 2 Feb 2025)
- AI literacy (Art. 4, softened by Omnibus): take measures to support AI literacy of staff and others operating the AI on your behalf, fitted to their knowledge and the context. Keep a simple record (training given, guidance docs).

### Transparency-risk features
- "You are chatting with an AI" notice at the start of chatbot conversations.
- Machine-readable marking of generated images, video, audio and text (embed C2PA/metadata or watermark at generation time; keep it on export and auto-post).
- Visible "AI-generated" label option for deepfake-style content, and a default label when the app posts content of real people.
- Do not strip provenance metadata in image/video pipelines.

### High-risk systems - provider duties (Art. 9-17)
- Risk management system across the whole lifecycle (Art. 9)
- Data governance: relevant, representative, error-checked training/validation/test data; bias examination (Art. 10). Omnibus allows processing special-category data where strictly necessary for bias detection, with safeguards like pseudonymisation and deletion.
- Technical documentation (Art. 11, Annex IV)
- Automatic event logging over the lifetime (Art. 12)
- Instructions for use for deployers: purpose, accuracy, limits, oversight (Art. 13)
- Human oversight built in: people can understand, override, stop the system (Art. 14)
- Accuracy, robustness, cybersecurity (Art. 15)
- Quality management system, conformity assessment, CE marking, EU declaration of conformity, EU database registration (Art. 16-17, 43, 47-49)
- Post-market monitoring and serious incident reporting (Art. 72-73)

### High-risk systems - deployer duties (Art. 26-27)
- Use per instructions; assign trained human oversight with authority
- Ensure input data you control is relevant and representative
- Monitor; report risks and serious incidents; suspend use if risky
- Keep logs at least 6 months
- Employers: inform workers and their representatives BEFORE using high-risk AI at work
- Inform people when a high-risk system makes or assists decisions about them
- Fundamental rights impact assessment: public bodies, private entities providing public services, and deployers doing credit scoring or life/health insurance pricing
- Do a GDPR DPIA where needed, using the provider's information

Fines for these and Art. 50: up to EUR 15M or 3% of turnover. Misleading information to authorities: up to EUR 7.5M or 1%. For SMEs and (since Omnibus) small mid-caps, the lower of the amount or percentage applies.

## Design patterns that keep features out of trouble
- Keep a human in the loop for any decision about a person (hiring, promotion, credit, access, grading). Have AI prepare or summarise; let the human decide, and make the human review real.
- Avoid profiling individuals where aggregate or team-level output does the job.
- Never infer emotions, mood, stress or engagement of employees or students from face, voice or video. Self-reported answers (surveys people fill in themselves) are not biometric emotion recognition.
- Don't rank or score people on personality or behaviour to give them worse treatment elsewhere.
- Write the intended purpose down and stick to it in marketing; the purpose you advertise is what classifies the system.
- Add terms of use that forbid clients from repurposing your tool for high-risk or prohibited uses.
- Label and watermark generated media by default.

## Output format
When running this skill on an app or feature, produce:
1. **Verdict line:** risk class (Prohibited / High-risk / Transparency / Minimal) and your role (provider, deployer or both).
2. **Why:** the article or Annex III point that triggers it, in one or two lines per feature.
3. **Red flags:** anything near a prohibition, with a redesign suggestion.
4. **Build checklist:** concrete tasks (UI notices, logging, watermarking, oversight screens, docs) with the date each applies from.
5. **Open questions:** facts needed to settle the classification (who the users are, what decisions the output feeds, whether people are profiled).
6. **Other laws to check:** GDPR (personal data, automated decisions under Art. 22 GDPR, DPIA), consumer protection, copyright for training data and generated content, platform terms of the social networks the app posts to.

## Rules
- Classify per feature, not per app: one app can have a minimal-risk feature and a high-risk feature.
- Judge by intended purpose AND reasonably foreseeable misuse.
- When unsure between two classes, assume the stricter one and say what would move it down.
- Always state that this is guidance and not legal advice, and flag high-risk or prohibited findings for legal review.
- Dates matter: check today's date against the timeline below and say what already applies.

## Timeline (after Digital Omnibus)
- 2 Feb 2025: definitions, AI literacy, prohibitions
- 2 Aug 2025: GPAI model rules, governance, penalties
- 2 Aug 2026: general application, Art. 50 transparency for new systems
- 2 Dec 2026: Art. 50(2) marking for systems on the market before 2 Aug 2026; new bans on nudifier apps and CSAM
- 2 Dec 2027: high-risk rules for Annex III systems
- 2 Aug 2028: high-risk rules for AI in regulated products (Annex I)
- 2 Aug 2030: high-risk systems used by public authorities

The Commission keeps publishing guidelines (on prohibited practices, the AI system definition, high-risk examples) and a code of practice on labelling generated content. Check for updates before relying on a borderline call.