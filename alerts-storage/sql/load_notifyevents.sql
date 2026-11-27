use alerts;

# Individual Event(s) for NotifyGroup

insert into notifyevents
       (name, category, subcategory, description)
   values
       ('NOTIFY_AD', 'Alerts', 'AD', 'Join/Leave Active Directory, plus any parameter changes'),
       ('NOTIFY_AUDIT', 'Alerts', 'Audit', 'Auditing enabled/disabled'),
       ('NOTIFY_CAPACITY', 'Alerts', 'Capacity', 'Notification when cluster has reached certain thresholds of capacity: I.E: 70, 80, 90%'),
       ('NOTIFY_CPU', 'Alarms', 'CPU', 'CPU Overtemp'),
       ('NOTIFY_DISKS', 'Alarms', 'Disks', 'Disk failure, removal, and replacement'),
       ('NOTIFY_ENCRYPTION', 'Alerts', 'Encryption', 'Notification when encryption key store status changes'),
       ('NOTIFY_EXPORTS', 'Alerts', 'Exports', 'NFS Export creation, deletion, and parameter changes'),
       ('NOTIFY_FANS', 'Alarms', 'Fans', 'Fan failure and replacement'),
       ('NOTIFY_FTP', 'Alerts', 'FTP', 'FTP enabled/disabled'),
       ('NOTIFY_GROUPS', 'Alerts', 'Groups', 'Creation, modification, or deletion of a Local Group'),
       ('NOTIFY_HEALTH', 'Alerts', 'ClusterHealth', 'Notification when cluster floating IPs are unreachable or recovered'),
       ('NOTIFY_LDAP', 'Alerts', 'LDAP', 'Notification when LDAP connection health changes on any cluster node'),
       ('NOTIFY_LICENSE', 'Alerts', 'License', 'Notification when software license status or enforcement state changes'),
       ('NOTIFY_MONITORING', 'Alerts', 'Monitoring', 'Cloud Monitoring / Remote Support enabled/disabled and failure to connect'),
       ('NOTIFY_NETWORK', 'Alarms', 'Network', 'Network link failure and repair'),
       ('NOTIFY_NODEREPLACEMENT', 'Alerts', 'NodeReplacement', 'Notification when node replacement plan status changes'),
       ('NOTIFY_NODES', 'Alarms', 'Nodes', 'Node failure, repair, and addition'),
       ('NOTIFY_OSUPGRADE', 'Informational', 'OSUpgrade', 'OS Upgraded from one revision to another'),
       ('NOTIFY_PORTAL', 'Alerts', 'Portal', 'Notification when Cloud Data Fabric portal status or cache capacity changes'),
       ('NOTIFY_PROTECTION', 'Alerts', 'Protection', 'Notification when cluster data protection status changes'),
       ('NOTIFY_PSU', 'Alarms', 'PSU', 'Notification when a Power Supply has failed'),
       ('NOTIFY_QUORUM', 'Alerts', 'Quorum', 'Notification when cluster quorum is lost, degraded, or restored'),
       ('NOTIFY_QUOTAS', 'Alerts', 'Quotas', 'Notification when a hard quota has reached certain thresholds of capacity: I.E: 70, 80, 90%'),
       ('NOTIFY_REPLICATION', 'Alerts', 'Replication', 'Notification when a Replication job changes or has errors'),
       ('NOTIFY_RESTRIPER', 'Alerts', 'Restriper', 'Restriper start, stop, and percentage completion'),
       ('NOTIFY_ROLEPRIVILEGES', 'Alerts', 'RolePrivileges', 'Notification when the QumuloAlerts role is missing privileges after a Core upgrade'),
       ('NOTIFY_SHARES', 'Alerts', 'Shares', 'SMB Share creation, deletion, and parameter changes'),
       ('NOTIFY_SOFTQUOTAS', 'Alerts', 'Softquotas', 'Notification when a soft quota has reached certain thresholds of capacity: I.E: 70, 80, 90%'),
       ('NOTIFY_SSD', 'Alarms', 'SSD', 'Notification when SSD drive endurance reaches a warning or critical threshold'),
       ('NOTIFY_SSL', 'Alerts', 'SSL', 'Notification when an SSL certificate is approaching expiry'),
       ('NOTIFY_TIMESYNC', 'Alerts', 'TimeSync', 'Notification when NTP time synchronisation status changes on any cluster node'),
       ('NOTIFY_UPGRADE', 'Alerts', 'Upgrade', 'Notification when a software upgrade starts, completes, or is blocked'),
       ('NOTIFY_USERS', 'Alerts', 'Users', 'Creation, modification, or delete of a Local User'),
       ('NOTIFY_VPN', 'Alerts', 'VPN', 'Notification when a node remote support connection has failed');
