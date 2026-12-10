# Phase 10 — Buyer inquiries

## Goal
Provide working contact and property-inquiry forms without storing leads in the public property Sheet.

## Tasks
- Add contact and property inquiry forms with name, email, optional phone, message, and property ID.
- Use an explicitly configured hosted form endpoint or backend; static Quarto alone cannot receive submissions.
- Keep inquiry data in a separate private service or Sheet with restricted access, not in the published Properties tab.
- Add validation, spam mitigation, privacy notice, and success/error feedback.
- Never expose secrets in JavaScript or claim unconfigured forms work.

## Acceptance
Forms validate; property ID is preserved; configured submissions can be tested safely.
