# EU AI Act check - [App name]

- **Date of check:**
- **Checked by:**
- **App version / release:**
- **Skill version:** EU-AI-Governance-check- (commit or date)

> Guidance, not legal advice. Prohibited or High-risk findings go to legal review before launch.

## 1. Scope

| Question | Answer |
|---|---|
| Does the app use AI (LLM, ML model, generation, scoring, ranking)? | |
| Is it offered in the EU, used in the EU, or is its output used in the EU? | |
| Any exemption (pure R&D, personal use, military)? | |
| **In scope?** | Yes / No |

## 2. Role

| Question | Answer |
|---|---|
| Do we build it and release it under our name? (provider) | |
| Do we use it ourselves in our business? (deployer) | |
| Do we modify a third-party AI system or change its purpose? (Art. 25) | |
| Do we train or release our own general-purpose model? | |
| **Our role(s):** | Provider / Deployer / Both |

## 3. Intended purpose

Write the purpose as it appears in marketing and the terms of use. The purpose decides the class.

> 

**Who is affected?** (customers, employees, job applicants, students, the public, minors, vulnerable groups)

> 

## 4. Feature-by-feature classification

| # | Feature | What the AI does | Who it affects | Risk class | Article / Annex point | Notes |
|---|---|---|---|---|---|---|
| 1 | | | | Prohibited / High-risk / Transparency / Minimal | | |
| 2 | | | | | | |
| 3 | | | | | | |

### Prohibited-practice screen (Art. 5)

Tick if any feature comes close to:

- [ ] Manipulative, subliminal or deceptive techniques causing significant harm
- [ ] Exploiting vulnerabilities (age, disability, social/economic situation)
- [ ] Social scoring leading to unfair treatment
- [ ] Predicting crime from profiling or personality
- [ ] Untargeted scraping of facial images
- [ ] Emotion inference at work or in education (not for medical/safety reasons)
- [ ] Biometric categorisation of race, politics, union membership, religion, sex life or orientation
- [ ] Non-consensual intimate imagery or CSAM generation (from 2 Dec 2026)

Any tick = stop and redesign.

### High-risk screen (Annex III)

- [ ] Biometrics (identification, categorisation, emotion recognition)
- [ ] Critical infrastructure safety component
- [ ] Education: admission, grading, level placement, proctoring
- [ ] Employment: recruitment, CV filtering, candidate evaluation, promotion/termination, task allocation by traits, performance or behaviour monitoring
- [ ] Credit scoring, life/health insurance pricing, public benefits, emergency triage
- [ ] Law enforcement, migration, justice, elections
- [ ] Safety component of a regulated product (Annex I)

If ticked, does the Art. 6(3) exemption apply? (narrow procedural task / improves completed human work / detects pattern deviations with human review / preparatory task, AND no profiling of people)

> Exemption claimed: Yes / No. Reasoning:

## 5. Red flags and redesigns

| Feature | Risk | Redesign |
|---|---|---|
| | | |

## 6. Build checklist

| Task | Applies to | From date | Owner | Done |
|---|---|---|---|---|
| AI literacy measures for staff (training, guidance) | All | 2 Feb 2025 | | [ ] |
| "You're talking to an AI" notice in chat | Transparency | 2 Aug 2026 | | [ ] |
| Machine-readable marking of generated images/video/audio/text | Transparency | 2 Aug 2026 (2 Dec 2026 if live before Aug 2026) | | [ ] |
| Keep provenance metadata through export and auto-posting | Transparency | same | | [ ] |
| Deepfake / AI-generated label option | Transparency | 2 Aug 2026 | | [ ] |
| Human oversight screen (review, override, stop) | High-risk | 2 Dec 2027 | | [ ] |
| Event logging, kept at least 6 months | High-risk | 2 Dec 2027 | | [ ] |
| Risk management, data governance, technical documentation | High-risk | 2 Dec 2027 | | [ ] |
| Instructions for use for deployers | High-risk | 2 Dec 2027 | | [ ] |
| Conformity assessment, CE marking, EU database registration | High-risk | 2 Dec 2027 | | [ ] |
| Inform workers before using high-risk AI at work | High-risk deployer | 2 Dec 2027 | | [ ] |
| Fundamental rights impact assessment (if public service, credit, insurance) | High-risk deployer | 2 Dec 2027 | | [ ] |
| Terms of use forbidding repurposing for high-risk/prohibited uses | All | now | | [ ] |

## 7. Other laws to check

- [ ] GDPR: lawful basis, DPIA, automated decisions (Art. 22 GDPR), data processing agreements with model providers
- [ ] Consumer protection and unfair commercial practices
- [ ] Copyright: training data and generated content
- [ ] Platform terms of any social networks the app posts to

## 8. Open questions

- 

## 9. Verdict

**Overall class:**  
**Our role:**  
**Ready to launch from an AI Act view?** Yes / Yes with checklist done / No, needs redesign / Needs legal review
