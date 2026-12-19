---
trigger: model_decision
description: Apply when implementing HTTP/REST/GraphQL/RPC APIs, external API clients, webhooks, or service-to-service error handling and retry logic.
---

# API Rate-Limit & Error Handling Standards

Apply these standards whenever building outbound API clients or inbound server endpoints.

## 1. Timeouts & Cancellation
- **Mandatory Timeouts**: Every outbound HTTP, RPC, or network call must configure an explicit connect and request timeout. Never rely on infinite default client timeouts.
- **Propagate Cancellation**: Pass request context / `AbortSignal` / `context.Context` through downstream calls so abandoned client requests stop wasting upstream quota and worker threads.

## 2. Retries, Backoff & Rate Limits
- **Retry Only Safe Failures**: Retry only transient errors (`429 Too Many Requests`, `502`, `503`, `504`, connection resets, DNS blips) on idempotent operations (or requests carrying an explicit `Idempotency-Key`). Never blindly retry `400`, `401`, `403`, `404`, or non-idempotent mutations.
- **Exponential Backoff With Jitter**: Use bounded exponential backoff plus randomized jitter (e.g. `base * 2^attempt + jitter`, capped at a strict max attempts and max delay) to prevent thundering herds.
- **Honor Server Signals**: Respect `Retry-After` and `X-RateLimit-Reset` headers before falling back to local backoff schedules.
- **Inbound Rate Limiting**: Protect public, authentication, and expensive endpoints with rate limits and return `429` with an accurate `Retry-After` header.

## 3. Structured Error Handling
- **Never Swallow Exceptions**: Never use empty `catch`/`except` blocks or silently turn failures into `null`/`[]`/`false` without explicit handling and structured logging.
- **Consistent Error Envelopes**: Return structured machine-readable API error responses (e.g. RFC 9457 `Problem Details` or `{ code, message, requestId, details }`) with accurate HTTP status codes (`4xx` for caller faults, `5xx` for server faults).
- **Safe Client Messages**: Log full error context, upstream status, and stack traces server-side with a correlation/request ID, but never leak raw stack traces, SQL errors, or internal secrets in client responses.

## 4. Resilience Verification
Before finishing an API integration or endpoint:
1. Verify timeout, max-retry cap, and backoff behavior on simulated `429` and `503` responses.
2. Confirm non-retryable `4xx` errors fail fast without retry loops.
3. Confirm error logs include correlation IDs without logging `Authorization` headers, cookies, or tokens.
