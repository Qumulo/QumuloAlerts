use alerts;

# Alarms Plugins

insert into plugins
       (name, category, description)
   values
       ('CPU', 'Alarms', 'Get CPU Overtemp'),
       ('Disks', 'Alarms', 'Get Disk State Information'),
       ('Fans', 'Alarms', 'Get Fan Failures'),
       ('Network', 'Alarms', 'Get Network Link Failures'),
       ('Nodes', 'Alarms', 'Get Cluster Node Failures'),
       ('PSU', 'Alarms', 'Get Power Supply Failures'),
       ('SSD', 'Alarms', 'Monitor SSD drive endurance levels on all cluster nodes');

# Alerts Plugins

insert into plugins
       (name, category, description)
   values
       ('AD', 'Alerts', 'Get Active Directory State'),
       ('Audit', 'Alerts', 'Get Audit Status'),
       ('Capacity', 'Alerts', 'Get Cluster Volume Capacity'),
       ('Encryption', 'Alerts', 'Monitor at-rest encryption key store connectivity and status'),
       ('Exports', 'Alerts', 'Get NFS Exports'),
       ('FTP', 'Alerts', 'Get FTP Status'),
       ('Groups', 'Alerts', 'Get Local Groups'),
       ('Health', 'Alerts', 'Monitor cluster reachability and alert when all floating IPs are unreachable'),
       ('LDAP', 'Alerts', 'Monitor LDAP connection health across all cluster nodes'),
       ('License', 'Alerts', 'Monitor software license status and enforcement state'),
       ('Monitoring', 'Alerts', 'Get Cloud Monitoring Information'),
       ('NodeReplacement', 'Alerts', 'Monitor node replacement plan status on a Qumulo cluster'),
       ('Portal', 'Alerts', 'Monitor Cloud Data Fabric portal status and spoke cache capacity'),
       ('Protection', 'Alerts', 'Monitor cluster data protection status (node and drive failure tolerance)'),
       ('Quorum', 'Alerts', 'Monitor cluster quorum health and alert on state transitions'),
       ('Quotas', 'Alerts', 'Get Quota Notifications'),
       ('Replication', 'Alerts', 'Get Replication Notifications'),
       ('Restriper', 'Alerts', 'Get Restriper Status Information'),
       ('RolePrivileges', 'Alerts', 'Alert when the QumuloAlerts role is missing privileges after a Core upgrade'),
       ('Shares', 'Alerts', 'Get SMB Shares'),
       ('Softquotas', 'Alerts', 'Get Softquota Notifications'),
       ('SSL', 'Alerts', 'Monitor SSL certificate expiry on a Qumulo cluster'),
       ('TimeSync', 'Alerts', 'Monitor NTP time synchronisation status on all cluster nodes'),
       ('Upgrade', 'Alerts', 'Monitor software upgrade status and blocked-upgrade conditions'),
       ('Users', 'Alerts', 'Get Local Users'),
       ('VPN', 'Alerts', 'Get Remote Support Information');

# Informational

insert into plugins
       (name, category, description, frequency)
   values
       ('Metrics', 'Informational', 'Get all of the info from the Metrics API', 5),
       ('OSUpgrade', 'Informational', 'Get OS Upgrade Information', 5);
