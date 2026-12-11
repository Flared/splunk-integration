# Change Log

## 1.0.5 – 2026‑11‑20

- Added a tenant-specific Flare link on each event. The link is the original Flare URL with `?tenant_id=<id>` added, so it opens in the correct tenant.
- **Raw event / raw log:** still shows the original Flare URL from Flare (no change).
- **Dashboard and Search views:** show the reconstructed URL in the **Flare URL (Tenant)** column, and in the **flare_url** field when you expand an event in Search.
- Event search uses `matched_at` greater-than (`gt`) so the last ingested event is not fetched again.
- Search filters (Severity, Event Type, Tenant) follow the selected Time Range and show all matching values.
- Disabled truncation for large Flare events so fields like `tenant_id` / `tenant_name` are kept in raw JSON.
- Declared Python compatibility as `3.9,3.13` for Splunk scripted inputs and REST handlers.

## 1.0.1 – 2026‑08‑21

- Restore `passAuth` on save so the scheduled ingest job receives a Splunk session token.
- Update SSL handling for compatibility with current Splunk Python runtimes.

## 1.0.0 – 2026‑05‑28

- Added **tenant filter** support in the Search UI.
- Introduced **Application Logs** and **Dashboard Charts** tabs for richer visualisation of events.
- Added configuration options:
    - Ingestion interval selector.
    - “Ingest full event data” checkbox to toggle between metadata‑only and full payload.
- Implemented **dynamic links** from the result table to the corresponding Flare event in the Flare UI.
- Improved tenant extraction and filtering across search results and dashboards.
- Refreshed documentation to describe the new UI tabs and configuration options.
- Migrated workspace dependency management from Yarn to pnpm for improved performance and reliability.
