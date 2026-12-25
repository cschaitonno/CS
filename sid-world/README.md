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
- Three active 15-minute Supabase Cron jobs advance the world clock, refresh environment state and process rule-based cognition.

## Zero-cost phone-first mode

The project now includes a mobile-first observatory at `observatory/`. It reads a restricted, read-only snapshot through the `sid-observatory` Edge Function. The browser never receives the Supabase service-role key and has no direct database table access. The observatory displays only selected world, person, environment, event, activity, memory, trait and relationship fields. Its public endpoint exposes fictional simulation records only and accepts GET requests.

The observatory is served directly by the Supabase Edge Function, so no GitHub Pages configuration or separate hosting setup is required. Open it at `https://wcferjfszfeyofgjbsse.supabase.co/functions/v1/sid-observatory`. The same endpoint serves a read-only JSON snapshot at `?data=1`. The interface is designed for Android browsers and requires an internet connection to retrieve live world data. The public page exposes only selected fictional simulation records; do not store private personal information in those records.

## Cognition in zero-cost mode

The active `sid-rule-cognition` cron job runs a deterministic evidence processor every 15 minutes. It processes queued simulation events without a language-model API, updates a rule-engine record in the cognition profile, and creates trait hypotheses only after repeated exposure evidence. Hypotheses remain pending; traits are not automatically accepted. The engine makes zero LLM calls.

The Edge Function `sid-cognition` remains deployed but intentionally inactive. It uses the OpenAI Responses API and would incur separate API charges. Do not configure provider secrets or schedule this worker in the zero-cost setup. The `sid-observatory` function is separate and does not call an AI provider.

If a paid AI configuration is ever chosen later, the worker requires these Edge Function secrets:

- `OPENAI_API_KEY`: a private OpenAI API key.
- `SID_WORKER_SECRET`: a long random secret used in the `x-sid-worker-secret` header.

The function returns `worker_not_configured` until both are present. Never place either secret in browser code or GitHub. The worker is not yet scheduled automatically; scheduling it requires securely storing the same worker secret for the database-to-function call.

## Important distinction

Sid is a software simulation. The system records simulated activities and generated interpretations; it does not establish consciousness or human feelings. When the scheduler is offline, the clock catches up within a configured limit. It does not claim Sid was consciously thinking during downtime.

## Runtime

- `ari-world-clock`: every 15 minutes.
- `sid-world-environment-refresh`: every 15 minutes.
- `sid-rule-cognition`: every 15 minutes, zero LLM calls.
- Default time scale: one simulated minute per real minute.
- Default catch-up limit: 24 hours.
- Optional future model-call budget: 8 per simulated day; unused in zero-cost mode.

## Next engineering layer

1. Verify the observatory from an Android browser and monitor free-tier usage.
2. Add persistent simulated people and gradual social relationship dynamics.
3. Add deterministic, evidence-linked developmental learning without paid model calls.
4. Test clock idempotency, queue processing, data minimization and free-tier limits.

Never commit a service-role key or model-provider key to this repository.
