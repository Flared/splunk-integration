# Flare

## 1.0.5

- Adds a tenant-specific Flare link. It is the original URL with `?tenant_id=<id>` added.
- Raw event / raw log still shows the original Flare URL from Flare.
- Dashboard and Search views show the reconstructed URL in the **Flare URL (Tenant)** column, and in the **flare_url** field when you expand an event in Search.
- Next poll starts after the last event time (`gt`) so the last event is not fetched again.
- Search filters follow the selected Time Range and list all matching values.
- Large events are no longer truncated, so tenant fields stay in the raw event.
- Python compatibility set to `3.9,3.13`.

## 1.3.5

- Restore `passAuth` on save so the scheduled ingest job receives a Splunk session token.
- Update SSL handling for compatibility with current Splunk Python runtimes.

    1.3.4

---

- Update the minimum version of the Flare SDK.

    1.3.3

---

- Bump the version number and to update the splunkbase listing to support Splunk v10.

    1.3.2

---

- Improve debugging and fix an issue where ingestion would terminate when an exception occurs.

    1.3.1

---

- Adds support for custom number of days to backfill

    1.3.0

---

- Multi-tenant configuration is now supported
- Adds retry mechanism for full event data
- Removes dependency on KV store for improved compatibility
- Various bug fixes

    1.2.2

---

- Various bug fixes
- Changes start date to now - 30 days

    1.2.1

---

- Various bug fixes
- Prevents use of Python 3.7

    1.2.0

---

- Various bug fixes
- 'Events metadata only' option has been changed to 'Full event data' and is now off by default
- Severity filter
- Source type filter

    1.1.0

---

- Various bug fixes
- Adds index chooser during configuration

    1.0.0

---

- Release of Splunk Flare app.

    0.1.0

---

- Initial pre-release of Splunk Flare app.
