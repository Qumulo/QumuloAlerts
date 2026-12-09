# QumuloAlerts Changelog

## 7.2.8
- Bug Fix: Multiple publisher plugin bug fixes — fan deviation crash on dead fan, restriper estimated seconds always reported as zero, cloud monitoring state never refreshed between poll cycles
- Bug Fix: Multiple consumer plugin bug fixes — restriper blocked events dropped delivery for all users, disk/node/capacity/FTP plugins could crash on certain message types
- Bug Fix: Base plugin class `is_activated()` method was unreachable after plugin startup due to a name collision with its own internal state variable
- Bug Fix: Several AlertsUtils correctness fixes — ConfigDB returned wrong value from ClickSend lookup, ClusterRoutines raised exception class instead of instance, exception class had wrong attribute reference in its string method
- Bug Fix: Users API role assignment failed with an AttributeError on every update request
- Enhancement: Cluster connectivity alerts now include the cluster name in the message body; translations updated for all 20 supported locales
- New: Added missing `restriper-blocked` translation key for all 20 supported locales
- Bug Fix: Cloud monitoring settings change events always produced a "translation unavailable" message instead of the expected notification
- Bug Fix: VPN/remote support plugin could crash with an AttributeError when a new node appeared after the first poll cycle; existing node connection state was also never refreshed, causing disconnect alerts to never fire after the first check
- Bug Fix: Capacity alert emails always produced a "translation unavailable" message — the consumer was looking up incorrect translation key names
- Bug Fix: NFS global setting change events always produced a "translation unavailable" message; translation keys added for all 20 locales
- Bug Fix: Japanese capacity alert emails failed with a KeyError due to a placeholder name typo in the translation string
- Bug Fix: Several additional AlertsUtils and AlertsAPI correctness fixes — SimpleExchange logger initialization crash, ConfigDB crash when no InfluxDB is configured, capacity router error message crash on update, log level endpoint mutated shared class state

## 7.2.7
- Enhancement: Dynamic plugin version gating — each `.plugin` file now declares an optional `MinimumClusterVersion`; the Collector skips any plugin whose minimum exceeds the connected cluster's Core version and logs the reason; `ThreadedPlugin` exposes `self.cluster_version` as a version tuple so plugins can branch between API endpoints at runtime without additional cluster calls
- Enhancement: NTP time-sync monitor selects the correct API endpoint based on cluster Core version — `/v2/time/status` (per-node status list) on Core 7.10.0 and later, `/v1/time/status` (single cluster-wide status) on earlier releases
- Bug Fix: License monitor always read an empty enforcement state on currently-released Core builds — `license_enforcement_state` was not yet present in any released Qumulo Core version; the plugin now falls back to the `license_is_enforced` boolean field available on all supported releases
- New: Auto-Provision clusters from the Web UI — the Add Cluster dialog now offers an Auto-Provision mode; entering cluster credentials creates the QumuloAlerts role, service user, and access token automatically, then adds the cluster, eliminating the need to manually configure access on the cluster before adding it to QumuloAlerts
- Bug Fix: Publisher plugins stopped firing alerts after a RabbitMQ reconnection
- Bug Fix: Default quota prefix of "/" could be created via the Web UI or API, conflicting with the catch-all default quota
- Bug Fix: Grafana dashboards returned a "1,000,000 data points" error when viewing time ranges longer than a few days — all affected panels now use dynamic window periods so data is aggregated to fit the panel's resolution at any range
- New: Container Logs viewer in the Web UI — select any running container and fetch its recent log output, with configurable tail size and optional auto-refresh
- Cleanup: Removed the never-implemented `email_suffix` field and `user_mode="name"` option from quota, soft quota, and default quota configuration — the feature was designed but the consumer never used it; existing deployments are migrated automatically
- New: Role privileges monitor — the Collector checks every 24 hours whether the QumuloAlerts role on each cluster is missing privileges added by a Qumulo Core upgrade; a warning alert fires on the first detection so administrators know to visit the Clusters page and update the role
- New: Cloud Data Fabric portal monitor — tracks status of all hub and spoke portals and fires alerts on state transitions (disconnected → critical, degraded/inactive → warning, recovered → informational); also monitors spoke cache filesystem utilisation against the auto-eviction ceiling (configurable via eviction free threshold), alerting at 60% (warning) and 80% (critical) of the ceiling, with a recovery alert when usage drops back below the warning threshold
- New: Encryption key store monitor — monitors at-rest encryption KMS connectivity and fires on transitions to error states (configuration corrupted, authentication error, cannot connect, key not found → critical; key inactive → warning) and a recovery alert when the key store becomes healthy again; clusters without KMS (local encryption or no encryption) are tracked but generate no alerts unless a problem develops
- New: License monitor — tracks software licence enforcement state and fires a warning when the cluster enters its grace period (no licence, grace period active) and a critical alert when the grace period ends (cluster may be throttled); a recovery alert fires when a valid licence is applied; clusters that do not require a licence are silently tracked and never alerted
- New: NTP time-sync monitor — checks all nodes' NTP synchronisation status each poll cycle; fires a warning alert when any node loses sync (listing affected node IDs), and an informational recovery alert when all nodes are synchronised again; first run seeds state without firing
- New: SSL certificate expiry monitor — checks the cluster's leaf SSL certificate against three severity buckets (warning ≤30 days, critical ≤7 days, expired); fires on the first run if already below a threshold, and again on transitions between buckets; a recovery alert fires when the certificate is renewed and no longer in a warning state
- New: Data protection status monitor — checks cluster protection levels each poll cycle; fires a critical alert when remaining node-failure tolerance or drive-failure tolerance reaches zero (both conditions checked independently), and an informational recovery alert when protection is restored; first run seeds state without firing
- New: Upgrade status monitor — monitors software upgrade state via the upgrade status and blocked-upgrade APIs; fires a critical alert on upgrade error, a warning when the upgrade is blocked, an informational alert when an upgrade starts, and an informational alert when an upgrade completes; state is tracked across poll cycles to avoid duplicate alerts
- New: SSD endurance monitor — polls drive endurance levels for all SSD drives; fires a warning alert when any drive's endurance falls to 20% or below, a critical alert at 5% or below, and an informational recovery alert when endurance rises above the warning threshold; per-drive state is tracked independently so multi-drive fleets report each drive's condition separately
- New: LDAP status monitor — polls LDAP health across all nodes; fires a critical alert for sustained LDAP errors, a warning for intermittent errors, and an informational recovery alert when all nodes report no recent errors; worst health across all nodes drives the alert state
- New: Node replacement plan monitor — polls the node replacement plan API; fires an informational alert when nodes are scheduled for replacement, an informational alert when replacement is in progress (listing nodes being replaced), and a recovery alert when no nodes remain pending replacement

## 7.2.6
- Bug Fix: Replication plugin sent malformed OpenMetrics messages — the label set was closed with a trailing comma instead of a space before the value, causing the Metrics consumer to fail parsing and silently drop all replication metrics
- Bug Fix: `y_update_database.sql.add` used `=` instead of `IN` when matching multiple event names, causing the `NotifyHardware` notification group to be created with no associated events
- Improvement: Publisher and consumer plugin alerting logic overhauled — all alert callbacks now carry correct severity levels, and consumers handle all severity values without risk of crash
- Enhancement: Replication plugin now sends an informational alert when a replication error clears
- Enhancement: Default Quota configuration now supports user email notification — administrators can specify email addresses and enable user notification directly on default quota prefix rules via the Web UI
- Enhancement: Log level for all running containers can now be changed at runtime without restarting services
- Enhancement: Quota and soft quota plugins now send an informational alert when usage drops back below alert thresholds — administrators receive a notification that the quota has returned to normal
- New: Cluster health plugin monitors cluster reachability and sends a critical alert when all configured floating IPs become unreachable, and an informational recovery alert when the cluster becomes reachable again; alerts only fire on state transitions so a sustained outage generates exactly one alert
- New: Web UI displays an "update available" notice in the sidebar when a newer release is published, linking to the Qumulo Alerts upgrade guide; version is checked against GitHub releases once per week and cached so no network calls are made beyond that
- New: Container health plugin monitors all running Docker containers and sends a critical alert when any managed container stops or its Docker health check reports unhealthy, and an informational recovery alert when the container returns to a running healthy state; state is tracked across poll cycles so a sustained outage generates exactly one alert
- New: Quorum plugin monitors cluster quorum health via the debug API and alerts on four state transitions — quorum abandoned (critical), quorum restored (informational), quorum degraded with nodes out (warning), and all nodes back in quorum (informational); continuous quorum status and node-count metrics are sent to InfluxDB on every poll, and quorum formation time in seconds is recorded as a separate InfluxDB data point each time quorum is restored

## 7.2.5
- Fix: Alerts container crashed on startup due to an incompatibility between fastapi-pagination
- Fix: Email address fields on quota, default quota, and soft quota alerts were limited to 255 characters (VARCHAR), columns expanded to TEXT with a migration for existing deployments
- Update: Grafana updated to 11.2.10-security-01

## 7.2.4
- Fix: Removed `PRIVILEGE_SNAPSHOT_CALCULATE_USED_CAPACITY_READ` as a required cluster privilege — this privilege no longer exists in newer Qumulo Core releases, causing cluster verification to fail on upgrade
- Enhancement: Improved internal release versioning to support greater flexibility in how QumuloAlerts and Qumulo Core versions are aligned

## 7.2.3
- Bug Fix: Collector failed to reconnect to the cluster after a connection loss due to an uninitialized reconnect delay counter
- Bug Fix: RabbitMQ queues were declared as transient non-durable, causing connection failures on RabbitMQ 4.x
- Bug Fix: Monitoring plugin crashed when a previously offline node rejoined the cluster
- Bug Fix: Disk error alerts fired spuriously on Collector startup for drives with pre-existing cumulative error counters
- Bug Fix: Email consumer crashed in an infinite reconnect loop when a message arrived with an unknown translation key (e.g. `audit-connect-error`) — consumer plugin now catches missing translation keys and logs an error instead of propagating the exception into the RabbitMQ channel
- Bug Fix: Metrics consumer crashed in an infinite reconnect loop when the VPN plugin sent a malformed OpenMetrics message — the VPN metrics label set was never closed and had no value or timestamp, causing a parse failure in the Metrics consumer; both the malformed output and the unguarded parse call are now fixed
- Fix: Added database migration file to insert missing `audit-connected` and `audit-connect-error` translation keys for all 20 supported locales into existing deployments

## 7.2.2
- Bug Fix: Publisher plugins failed to reconnect to the cluster after a network outage or cluster reboot — all plugins now attempt reconnection before retrying
- Bug Fix: SMB shares with user-variable paths (e.g. `/home/%U`) caused directory aggregate lookups to fail
- Bug Fix: Login page credentials were sent as a GET request instead of POST
- Enhancement: Audit plugin now monitors syslog connection status and generates alerts when the connection is established or lost
- Enhancement: Email server port field in the Web UI is now a dropdown with standard SMTP ports (25, 587, 465)

## 7.2.1
- New: Web UI introduced for managing QumuloAlerts configuration
