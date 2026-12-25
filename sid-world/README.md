# Sid World

Sid is a persistent fictional digital character whose development is represented by a long-running world simulation. This project is intentionally isolated from the main personal website.

## Current implementation

- Separate Supabase project: `Ari Development` (project ref: `wcferjfszfeyofgjbsse`). The project display name can be changed in the Supabase dashboard; the character is Sid.
- Persistent world clock, pause control, configurable time scale and bounded catch-up.
- Developmental stage tracking based on simulated age.
- Eight locations and a persistent environment state.
- Daily routine generation based on developmental stage.
- Activities become event records and episodic simulation memories when the world clock reaches their scheduled completion.
- Cognition queue, exposure statistics and an initially empty cognitive profile. This preserves evidence for a later language-model cognition worker without inventing personality traits.
- Database tables use RLS with browser roles denied. Server-side access only.

## Important distinction

Sid is a software simulation. The system records simulated activities and generated narratives; it does not establish consciousness, subjective experience, or human feelings. When the scheduler is offline, the clock catches up within a configured limit. It does not claim Sid was consciously thinking during downtime.

## Runtime

A Supabase Cron job named `ari-world-clock` invokes `private.ari_tick_worlds()` every 15 minutes. The default time scale is 1 simulated minute per real minute. The default catch-up limit is 24 hours.

## Next engineering layer

1. Secure server-side cognition worker with a configured model provider key.
2. Evidence-grounded memory consolidation and retrieval.
3. Social simulation with persistent non-player characters and relationship history.
4. Read-only observatory UI plus a separate authenticated conversation interface.
5. Automated tests for clock catch-up, idempotency, memory provenance, prompt injection isolation and budget limits.

Never put a service-role key or model-provider key in browser code or commit secrets to this repository.
