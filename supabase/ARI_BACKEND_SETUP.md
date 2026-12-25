# Ari backend setup

This folder contains the server-side AI and memory layer for the Ari prototype.

## Architecture
- GitHub Pages serves the public interface.
- Supabase Edge Function `ari-api` is the only component that calls the model provider.
- Supabase Postgres stores each Ari session and its conversation history.
- The browser receives a signed, expiring session token. It never receives the Supabase service-role key or OpenAI API key.

## Required secrets
Configure these as Supabase Edge Function secrets:
- `OPENAI_API_KEY`: an API key from the OpenAI API platform (API billing is separate from a ChatGPT subscription).
- `ARI_ACCESS_PASSWORD`: a private password used to access this prototype.
- `ARI_SESSION_SECRET`: a long random secret (at least 32 random bytes).

Supabase supplies `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` to Edge Functions.

## Deploy
1. Create a separate Supabase project for Ari. Do not reuse the personal-website project.
2. Run `migrations/202612250001_ari_sessions.sql` in that project's SQL editor.
3. Deploy `functions/ari-api/index.ts` as an Edge Function named `ari-api`, with JWT verification disabled because this function uses its own password and signed-session authentication. Keep the three secrets above private.
4. The frontend must call the function URL with JSON actions `login`, `load`, and `chat`. Store only the returned signed session token in browser storage. Never put server secrets in frontend code.

## Current scope and limits
The function provides AI-generated, age-aware conversations and server-side persistence. It uses the Responses API and the `gpt-6-luna` model. It enforces a 40-message daily per-session limit and an 800-character message limit.

This is still a behavioural simulation, not evidence of consciousness or human-like subjective experience. It does not yet run an autonomous daily reflection process while the user is away. That requires a separately scheduled, budget-limited job and a carefully designed memory-consolidation process.

## Security notes
The function currently accepts requests only from the GitHub Pages origin for this repository. Change the allowlist deliberately if you move the site to a custom domain. The access password is a prototype gate, not a substitute for user accounts if the project becomes public.
