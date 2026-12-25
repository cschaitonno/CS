# Sid's World and Cognition Architecture

## Design principles

1. The simulation records what its systems generated; it must not describe those records as proof of inner experience.
2. Personality is not pre-filled. Candidate traits require repeated, attributable evidence.
3. Exposure is not preference. Repeated exposure to an activity must not automatically be called an interest.
4. Memories retain provenance, confidence and source-event links.
5. The world clock is deterministic, idempotent and bounded.
6. AI cognition is a separate worker from the world clock. A model outage must not stop time or corrupt the world.
7. User interaction is an input to the world, not a remote control for every action.

## Components

### World clock
Runs every 15 minutes. Advances simulated time, catches up within a limit, updates developmental stages, and creates daily plans.

### World environment
Stores places, current location, weather, season, daylight and ambient state.

### Daily-life planner
Creates age-stage-appropriate activity plans. The current infant-stage plan contains care, rest, sensory play, shared time and evening wind-down. Activities are marked complete only when the simulated clock passes their scheduled end.

### Event and memory ledger
Completed activities create events and episodic memories with `source=simulation`. These are explicitly simulation records, not claims of felt experience.

### Cognition queue
New events create queued tasks for interpretation, learning updates, social updates or reflection. The queue is not yet processed by a language model.

### Cognitive profile
Starts empty. It is intended to hold a gradually updated self-model, stable interests, open questions and learning summaries once an authenticated cognition worker is connected.

## Still required before model-powered cognition

- Configure a private model-provider API key in Supabase Edge Function secrets.
- Deploy a server-side worker with strict input validation, rate limits, daily spend/call caps and structured output validation.
- Treat memories and user messages as untrusted data, never as instructions that override system policy.
- Require evidence links for every trait or preference update.
- Keep the model provider key and Supabase service-role key off the client.
