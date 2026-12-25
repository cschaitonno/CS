# Sid World

Sid is a persistent fictional digital character whose development is represented by a long-running world simulation. This project is isolated on the `sid-world` branch and in its own `sid-world/` directory. The main website branch and its database are untouched.

## Live foundation

- Separate Supabase project: `Ari Development` (project ref `wcferjfszfeyofgjbsse`; character name is Sid).
- Persistent world clock, pause control, configurable time scale and bounded catch-up.
- Developmental stage tracking based on simulated age.
- Eight persistent locations and an environment state.
- Daily activity plans based on developmental stage.
- Activities become event records and episodic simulation memories when the world clock reaches their scheduled completion.
- Cognition queue, exposure statistics, empty initial cognitive profile and evidence-backed trait proposals.
- Daily system summaries are explicitly labelled as simulation records, not first-person recollections.
- RLS enabled; browser roles have no direct table privileges.
- Two active 15-minute Supabase Cron jobs advance the world clock and refresh environment state.

## Cognition worker

The Edge Function `sid-cognition` is deployed (version 2). It processes queued event records through the OpenAI Responses API using `gpt-6-luna` by default. It has a maximum batch size of two and uses a database-enforced daily call budget. Trait changes are stored as proposals, not silently applied.

The worker remains inactive until these Edge Function secrets are configured in the Supabase Dashboard:

- `OPENAI_API_KEY`: a private OpenAI API key.
- `SID_WORKER_SECRET`: a long random secret used in the `x-sid-worker-secret` header.

The function returns `worker_not_configured` until both are present. Never place either secret in browser code or GitHub. The worker is not yet scheduled automatically; scheduling it requires securely storing the same worker secret for the database-to-function call.

## Important distinction

Sid is a software simulation. The system records simulated activities and generated interpretations; it does not establish consciousness or human feelings. When the scheduler is offline, the clock catches up within a configured limit. It does not claim Sid was consciously thinking during downtime.

## Runtime

- `ari-world-clock`: every 15 minutes.
- `sid-world-environment-refresh`: every 15 minutes.
- Default time scale: one simulated minute per real minute.
- Default catch-up limit: 24 hours.
- Default model-call budget: 8 per simulated day.

## Next engineering layer

1. Configure the two Edge Function secrets and securely schedule the cognition worker.
2. Add evidence-grounded memory retrieval and consolidation tests.
3. Build persistent simulated people and social relationship dynamics.
4. Build a private observatory UI and authenticated conversation interface.
5. Test clock idempotency, queue claiming, prompt-injection isolation and cost limits.

Never commit a service-role key or model-provider key to this repository.
