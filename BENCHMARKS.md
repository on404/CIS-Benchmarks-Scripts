# CIS Benchmarks

535 benchmarks. Each folder has a spreadsheet, a JSON file, a README and remediation files.

**Ready in scripts** counts the recommendations a script runs with `--apply`. **(review only)** means nothing runs by itself: a script runs a setting only when you name it, and in device, SQL and command files every setting is commented out.

Test every script on a virtual machine first. Benchmark content is by the [Center for Internet Security](https://www.cisecurity.org/cis-benchmarks) and stays under its terms of use. This repo is not made or endorsed by CIS.

## Cloud Providers

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [Alibaba Cloud Foundation v2.0.1](Cloud%20Providers/CIS-Alibaba-Cloud-Foundation-v2.0.1) | 85 | 8 | shell script |
| [Amazon Web Services Foundations v7.1.0](Cloud%20Providers/CIS-Amazon-Web-Services-Foundations-v7.1.0) | 94 | 3 | shell script |
| [AWS Compute Services v2.0.1](Cloud%20Providers/CIS-AWS-Compute-Services-v2.0.1) | 82 | 1 | shell script |
| [AWS Database Services v2.1.1](Cloud%20Providers/CIS-AWS-Database-Services-v2.1.1) | 98 | 0 | shell script (review only) |
| [AWS End User Compute Services v1.2.0](Cloud%20Providers/CIS-AWS-End-User-Compute-Services-v1.2.0) | 34 | 0 | shell script (review only) |
| [AWS Storage Services v1.0.1](Cloud%20Providers/CIS-AWS-Storage-Services-v1.0.1) | 55 | 0 | remediation.md |
| [DigitalOcean Foundations v1.0.1](Cloud%20Providers/CIS-DigitalOcean-Foundations-v1.0.1) | 9 | 0 | remediation.md |
| [DigitalOcean Services v1.0.1](Cloud%20Providers/CIS-DigitalOcean-Services-v1.0.1) | 21 | 0 | shell script (review only) |
| [Google Cloud Platform Foundation v5.0.1](Cloud%20Providers/CIS-Google-Cloud-Platform-Foundation-v5.0.1) | 93 | 1 | shell script |
| [Google Container Optimized OS v1.2.0](Cloud%20Providers/CIS-Google-Container-Optimized-OS-v1.2.0) | 119 | 28 | shell script |
| [Google Workspace Foundations v1.3.0 archive](Cloud%20Providers/CIS-Google-Workspace-Foundations-v1.3.0-archive) | 89 | 0 | remediation.md |
| [Google Workspace Foundations v1.4.1](Cloud%20Providers/CIS-Google-Workspace-Foundations-v1.4.1) | 86 | 0 | remediation.md |
| [IBM Cloud Foundations v2.0.0](Cloud%20Providers/CIS-IBM-Cloud-Foundations-v2.0.0) | 73 | 0 | shell script (review only) |
| [Microsoft 365 Foundations v8.0.0](Cloud%20Providers/CIS-Microsoft-365-Foundations-v8.0.0) | 167 | 0 | PowerShell script (review only) |
| [Microsoft Azure AI ML Services v1.0.0](Cloud%20Providers/CIS-Microsoft-Azure-AI-ML-Services-v1.0.0) | 129 | 0 | shell script (review only) |
| [Microsoft Azure Compute Services v2.0.1](Cloud%20Providers/CIS-Microsoft-Azure-Compute-Services-v2.0.1) | 100 | 0 | shell script (review only) |
| [Microsoft Azure Database Services v2.0.1](Cloud%20Providers/CIS-Microsoft-Azure-Database-Services-v2.0.1) | 50 | 0 | shell script (review only) |
| [Microsoft Azure Foundations v7.0.0](Cloud%20Providers/CIS-Microsoft-Azure-Foundations-v7.0.0) | 128 | 0 | shell script (review only) |
| [Microsoft Azure Storage Services v2.0.1](Cloud%20Providers/CIS-Microsoft-Azure-Storage-Services-v2.0.1) | 64 | 0 | shell script (review only) |
| [Microsoft Dynamics 365 Power Platform v1.0.1](Cloud%20Providers/CIS-Microsoft-Dynamics-365-Power-Platform-v1.0.1) | 16 | 0 | remediation.md |
| [Oracle Cloud Infrastructure Foundations v3.1.2](Cloud%20Providers/CIS-Oracle-Cloud-Infrastructure-Foundations-v3.1.2) | 54 | 0 | shell script (review only) |
| [Oracle SaaS Cloud Applications v1.0.0](Cloud%20Providers/CIS-Oracle-SaaS-Cloud-Applications-v1.0.0) | 44 | 0 | remediation.md |
| [Snowflake Foundations v2.0.1](Cloud%20Providers/CIS-Snowflake-Foundations-v2.0.1) | 41 | 0 | SQL script (review only) |
| [Tencent Cloud Enterprise Foundation v1.0.0](Cloud%20Providers/CIS-Tencent-Cloud-Enterprise-Foundation-v1.0.0) | 68 | 0 | remediation.md |

## DISA STIG

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [Amazon Linux 2 STIG v2.0.0 archive](DISA%20STIG/CIS-Amazon-Linux-2-STIG-v2.0.0-archive) | 380 | 28 | shell script |
| [Amazon Linux 2 STIG v2.0.1](DISA%20STIG/CIS-Amazon-Linux-2-STIG-v2.0.1) | 380 | 28 | shell script |
| [Amazon Linux 2023 STIG v1.0.0](DISA%20STIG/CIS-Amazon-Linux-2023-STIG-v1.0.0) | 192 | 44 | shell script |
| [Apache Server 2.4 Windows STIG v1.0.0](DISA%20STIG/CIS-Apache-Server-2.4-Windows-STIG-v1.0.0) | 54 | 0 | remediation.md |
| [Apache Tomcat Application Server 9 STIG v1.0.0](DISA%20STIG/CIS-Apache-Tomcat-Application-Server-9-STIG-v1.0.0) | 80 | 0 | remediation.md |
| [Apache Tomcat Application Server 9 STIG Ver3 Rel 2 v1.1.0](DISA%20STIG/CIS-Apache-Tomcat-Application-Server-9-STIG-Ver3-Rel-2-v1.1.0) | 82 | 0 | remediation.md |
| [Apple iOS iPadOS 18 STIG v1.0.0](DISA%20STIG/CIS-Apple-iOS-iPadOS-18-STIG-v1.0.0) | 93 | 0 | remediation.md |
| [Apple macOS 14 Sonoma STIG v1.0.0](DISA%20STIG/CIS-Apple-macOS-14-Sonoma-STIG-v1.0.0) | 155 | 0 | remediation.md |
| [Apple macOS 15 Sequoia STIG v1.1.0](DISA%20STIG/CIS-Apple-macOS-15-Sequoia-STIG-v1.1.0) | 160 | 17 | shell script |
| [Apple macOS 26 Tahoe STIG v1.0.0](DISA%20STIG/CIS-Apple-macOS-26-Tahoe-STIG-v1.0.0) | 160 | 18 | shell script |
| [Arista MLS EOS 4.X L2S STIG v1.0.0](DISA%20STIG/CIS-Arista-MLS-EOS-4.X-L2S-STIG-v1.0.0) | 18 | 0 | device commands (review only) |
| [Arista MLS EOS 4.X NDM STIG v1.0.0](DISA%20STIG/CIS-Arista-MLS-EOS-4.X-NDM-STIG-v1.0.0) | 21 | 0 | device commands (review only) |
| [Arista MLS EOS 4.X Router STIG v1.0.0](DISA%20STIG/CIS-Arista-MLS-EOS-4.X-Router-STIG-v1.0.0) | 75 | 0 | device commands (review only) |
| [BIND 9.x STIG v1.0.0](DISA%20STIG/CIS-BIND-9.x-STIG-v1.0.0) | 73 | 0 | shell script (review only) |
| [Cisco ACI Layer 2 Switch STIG v1.0.0](DISA%20STIG/CIS-Cisco-ACI-Layer-2-Switch-STIG-v1.0.0) | 13 | 0 | device commands (review only) |
| [Cisco ACI NDM STIG v1.0.0](DISA%20STIG/CIS-Cisco-ACI-NDM-STIG-v1.0.0) | 26 | 0 | device commands (review only) |
| [Cisco ACI Router STIG v1.0.0](DISA%20STIG/CIS-Cisco-ACI-Router-STIG-v1.0.0) | 45 | 0 | device commands (review only) |
| [Cisco IOS Router NDM STIG v1.1.0](DISA%20STIG/CIS-Cisco-IOS-Router-NDM-STIG-v1.1.0) | 43 | 0 | device commands (review only) |
| [Cisco IOS Router RTR STIG v1.1.0](DISA%20STIG/CIS-Cisco-IOS-Router-RTR-STIG-v1.1.0) | 92 | 0 | device commands (review only) |
| [Cisco IOS Switch L2S STIG v1.0.0](DISA%20STIG/CIS-Cisco-IOS-Switch-L2S-STIG-v1.0.0) | 22 | 0 | device commands (review only) |
| [Cisco IOS Switch NDM STIG v1.1.0](DISA%20STIG/CIS-Cisco-IOS-Switch-NDM-STIG-v1.1.0) | 43 | 0 | device commands (review only) |
| [Cisco IOS Switch RTR STIG v1.1.0](DISA%20STIG/CIS-Cisco-IOS-Switch-RTR-STIG-v1.1.0) | 53 | 0 | device commands (review only) |
| [Cisco IOS XE Router RTR STIG v1.1.0](DISA%20STIG/CIS-Cisco-IOS-XE-Router-RTR-STIG-v1.1.0) | 97 | 0 | device commands (review only) |
| [Cisco IOS XE Switch L2S STIG v1.0.0](DISA%20STIG/CIS-Cisco-IOS-XE-Switch-L2S-STIG-v1.0.0) | 22 | 0 | device commands (review only) |
| [Cisco IOS XE Switch RTR STIG v1.1.0](DISA%20STIG/CIS-Cisco-IOS-XE-Switch-RTR-STIG-v1.1.0) | 88 | 0 | device commands (review only) |
| [Cisco NX OS Switch L2S STIG v1.0.0](DISA%20STIG/CIS-Cisco-NX-OS-Switch-L2S-STIG-v1.0.0) | 22 | 0 | device commands (review only) |
| [Cisco NX OS Switch NDM STIG v1.1.0](DISA%20STIG/CIS-Cisco-NX-OS-Switch-NDM-STIG-v1.1.0) | 42 | 0 | device commands (review only) |
| [Cisco NX OS Switch RTR STIG v1.1.0](DISA%20STIG/CIS-Cisco-NX-OS-Switch-RTR-STIG-v1.1.0) | 78 | 0 | device commands (review only) |
| [Cloud Linux AlmaLinux OS 9 STIG v1.0.0](DISA%20STIG/CIS-Cloud-Linux-AlmaLinux-OS-9-STIG-v1.0.0) | 439 | 0 | shell script (review only) |
| [Debian Linux 11 STIG v1.0.0](DISA%20STIG/CIS-Debian-Linux-11-STIG-v1.0.0) | 387 | 68 | shell script |
| [Dragos Platform 2.x STIG v1.0.0](DISA%20STIG/CIS-Dragos-Platform-2.x-STIG-v1.0.0) | 19 | 0 | shell script (review only) |
| [Forescout Network Access Control STIG v1.0.0](DISA%20STIG/CIS-Forescout-Network-Access-Control-STIG-v1.0.0) | 26 | 0 | remediation.md |
| [Forescout Network Device Management STIG v1.0.0](DISA%20STIG/CIS-Forescout-Network-Device-Management-STIG-v1.0.0) | 42 | 0 | remediation.md |
| [Google Android 13 COBO STIG v1.0.0](DISA%20STIG/CIS-Google-Android-13-COBO-STIG-v1.0.0) | 30 | 0 | remediation.md |
| [Google Android 13 COPE STIG v1.0.0](DISA%20STIG/CIS-Google-Android-13-COPE-STIG-v1.0.0) | 36 | 0 | remediation.md |
| [Google Android 14 COBO STIG v1.0.0](DISA%20STIG/CIS-Google-Android-14-COBO-STIG-v1.0.0) | 30 | 0 | remediation.md |
| [Google Android 14 COPE STIG v1.0.0](DISA%20STIG/CIS-Google-Android-14-COPE-STIG-v1.0.0) | 35 | 0 | remediation.md |
| [Google Android 15 COBO STIG v1.0.0](DISA%20STIG/CIS-Google-Android-15-COBO-STIG-v1.0.0) | 36 | 0 | remediation.md |
| [Google Android 15 COPE STIG v1.0.0](DISA%20STIG/CIS-Google-Android-15-COPE-STIG-v1.0.0) | 39 | 0 | remediation.md |
| [Honeywell Android 13 COBO STIG v1.0.0](DISA%20STIG/CIS-Honeywell-Android-13-COBO-STIG-v1.0.0) | 32 | 0 | remediation.md |
| [Honeywell Android 13 COPE STIG v1.0.0](DISA%20STIG/CIS-Honeywell-Android-13-COPE-STIG-v1.0.0) | 36 | 0 | remediation.md |
| [IBM WebSphere Liberty Server STIG v1.0.0](DISA%20STIG/CIS-IBM-WebSphere-Liberty-Server-STIG-v1.0.0) | 29 | 0 | shell script (review only) |
| [IBM z OS ACF2 STIG v1.0.0](DISA%20STIG/CIS-IBM-z-OS-ACF2-STIG-v1.0.0) | 226 | 0 | remediation.md |
| [IBM z OS RACF STIG v1.0.0](DISA%20STIG/CIS-IBM-z-OS-RACF-STIG-v1.0.0) | 224 | 0 | command list (review only) |
| [IBM z OS TSS STIG v1.0.0](DISA%20STIG/CIS-IBM-z-OS-TSS-STIG-v1.0.0) | 231 | 0 | command list (review only) |
| [IBM zSecure Suite STIG v1.0.0](DISA%20STIG/CIS-IBM-zSecure-Suite-STIG-v1.0.0) | 11 | 0 | command list (review only) |
| [Infoblox 8.x DNS STIG v1.0.0](DISA%20STIG/CIS-Infoblox-8.x-DNS-STIG-v1.0.0) | 71 | 0 | remediation.md |
| [Juniper Router NDM STIG v1.0.0](DISA%20STIG/CIS-Juniper-Router-NDM-STIG-v1.0.0) | 48 | 0 | device commands (review only) |
| [Juniper Router RTR STIG v1.0.0](DISA%20STIG/CIS-Juniper-Router-RTR-STIG-v1.0.0) | 96 | 0 | device commands (review only) |
| [Juniper SRX Services Gateway ALG STIG v1.0.0](DISA%20STIG/CIS-Juniper-SRX-Services-Gateway-ALG-STIG-v1.0.0) | 24 | 0 | device commands (review only) |
| [Juniper SRX Services Gateway VPN STIG v1.0.0](DISA%20STIG/CIS-Juniper-SRX-Services-Gateway-VPN-STIG-v1.0.0) | 29 | 0 | device commands (review only) |
| [Juniper SRX SG IDPS STIG v1.0.0](DISA%20STIG/CIS-Juniper-SRX-SG-IDPS-STIG-v1.0.0) | 28 | 0 | device commands (review only) |
| [Juniper SRX SG NDM STIG v1.0.0](DISA%20STIG/CIS-Juniper-SRX-SG-NDM-STIG-v1.0.0) | 69 | 0 | device commands (review only) |
| [Kubernetes STIG v1.1.0](DISA%20STIG/CIS-Kubernetes-STIG-v1.1.0) | 91 | 8 | shell script |
| [MariaDB Enterprise 10.x STIG v1.1.0](DISA%20STIG/CIS-MariaDB-Enterprise-10.x-STIG-v1.1.0) | 107 | 0 | shell script (review only) |
| [Microsoft DotNet Framework 4.0 STIG v1.0.0](DISA%20STIG/CIS-Microsoft-DotNet-Framework-4.0-STIG-v1.0.0) | 16 | 0 | remediation.md |
| [Microsoft Entra ID STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Entra-ID-STIG-v1.0.0) | 10 | 0 | remediation.md |
| [Microsoft Exchange 2016 Edge Transport Server STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Exchange-2016-Edge-Transport-Server-STIG-v1.0.0) | 68 | 0 | PowerShell script (review only) |
| [Microsoft Exchange 2016 Mailbox Server STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Exchange-2016-Mailbox-Server-STIG-v1.0.0) | 62 | 0 | PowerShell script (review only) |
| [Microsoft Exchange 2019 Edge Server STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Exchange-2019-Edge-Server-STIG-v1.0.0) | 68 | 0 | PowerShell script (review only) |
| [Microsoft Exchange 2019 Mailbox Server STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Exchange-2019-Mailbox-Server-STIG-v1.0.0) | 67 | 0 | PowerShell script (review only) |
| [Microsoft Intune MDM Service Desktop Mobile STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Intune-MDM-Service-Desktop-Mobile-STIG-v1.0.0) | 2 | 0 | remediation.md |
| [Microsoft Office 365 ProPlus STIG v1.0.0 archive](DISA%20STIG/CIS-Microsoft-Office-365-ProPlus-STIG-v1.0.0-archive) | 138 | 105 | PowerShell |
| [Microsoft Office 365 ProPlus STIG v1.1.0](DISA%20STIG/CIS-Microsoft-Office-365-ProPlus-STIG-v1.1.0) | 142 | 110 | PowerShell |
| [Microsoft Office System 2016 STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Office-System-2016-STIG-v1.0.0) | 20 | 16 | PowerShell |
| [Microsoft SQL Server 2022 Database STIG v1.0.0](DISA%20STIG/CIS-Microsoft-SQL-Server-2022-Database-STIG-v1.0.0) | 22 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2022 Instance STIG v1.0.0](DISA%20STIG/CIS-Microsoft-SQL-Server-2022-Instance-STIG-v1.0.0) | 80 | 0 | SQL script (review only) |
| [Microsoft Windows 10 STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Windows-10-STIG-v1.0.0) | 261 | 101 | PowerShell |
| [Microsoft Windows 11 STIG v1.2.0](DISA%20STIG/CIS-Microsoft-Windows-11-STIG-v1.2.0) | 263 | 97 | PowerShell |
| [Microsoft Windows Server 2016 STIG v3.0.0 archive](DISA%20STIG/CIS-Microsoft-Windows-Server-2016-STIG-v3.0.0-archive) | 521 | 320 | PowerShell |
| [Microsoft Windows Server 2016 STIG v4.0.0](DISA%20STIG/CIS-Microsoft-Windows-Server-2016-STIG-v4.0.0) | 273 | 88 | PowerShell |
| [Microsoft Windows Server 2019 STIG v3.0.0 archive](DISA%20STIG/CIS-Microsoft-Windows-Server-2019-STIG-v3.0.0-archive) | 528 | 316 | PowerShell |
| [Microsoft Windows Server 2019 STIG v4.0.0](DISA%20STIG/CIS-Microsoft-Windows-Server-2019-STIG-v4.0.0) | 275 | 88 | PowerShell |
| [Microsoft Windows Server 2022 STIG v1.0.0 archive](DISA%20STIG/CIS-Microsoft-Windows-Server-2022-STIG-v1.0.0-archive) | 533 | 92 | PowerShell |
| [Microsoft Windows Server 2022 STIG v2.0.0 archive](DISA%20STIG/CIS-Microsoft-Windows-Server-2022-STIG-v2.0.0-archive) | 540 | 328 | PowerShell |
| [Microsoft Windows Server 2022 STIG v4.0.0](DISA%20STIG/CIS-Microsoft-Windows-Server-2022-STIG-v4.0.0) | 278 | 87 | PowerShell |
| [Microsoft Windows Server 2025 STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Windows-Server-2025-STIG-v1.0.0) | 291 | 79 | PowerShell |
| [Microsoft Windows Server Domain Name System DNS STIG v1.0.0](DISA%20STIG/CIS-Microsoft-Windows-Server-Domain-Name-System-DNS-STIG-v1.0.0) | 83 | 0 | remediation.md |
| [Motorola Solutions Android 13 COBO STIG v1.0.0](DISA%20STIG/CIS-Motorola-Solutions-Android-13-COBO-STIG-v1.0.0) | 28 | 0 | remediation.md |
| [Motorola Solutions Android 13 COPE STIG v1.0.0](DISA%20STIG/CIS-Motorola-Solutions-Android-13-COPE-STIG-v1.0.0) | 32 | 0 | remediation.md |
| [Mozilla Firefox STIG v1.1.0](DISA%20STIG/CIS-Mozilla-Firefox-STIG-v1.1.0) | 34 | 0 | remediation.md |
| [MS SQL Server 2016 Database STIG v1.0.0](DISA%20STIG/CIS-MS-SQL-Server-2016-Database-STIG-v1.0.0) | 28 | 0 | SQL script (review only) |
| [MS SQL Server 2016 Instance STIG v1.0.0](DISA%20STIG/CIS-MS-SQL-Server-2016-Instance-STIG-v1.0.0) | 101 | 0 | SQL script (review only) |
| [Okta Identity as a Service IDaaS STIG v1.0.0](DISA%20STIG/CIS-Okta-Identity-as-a-Service-IDaaS-STIG-v1.0.0) | 24 | 0 | remediation.md |
| [Oracle Database 12c STIG v1.0.0](DISA%20STIG/CIS-Oracle-Database-12c-STIG-v1.0.0) | 136 | 0 | shell script (review only) |
| [Oracle Linux 7 STIG v1.0.0](DISA%20STIG/CIS-Oracle-Linux-7-STIG-v1.0.0) | 243 | 0 | shell script (review only) |
| [Oracle Linux 8 STIG v1.0.0](DISA%20STIG/CIS-Oracle-Linux-8-STIG-v1.0.0) | 373 | 0 | shell script (review only) |
| [Palo Alto Networks ALG STIG v1.0.0](DISA%20STIG/CIS-Palo-Alto-Networks-ALG-STIG-v1.0.0) | 50 | 0 | remediation.md |
| [Palo Alto Networks IDPS STIG v1.0.0](DISA%20STIG/CIS-Palo-Alto-Networks-IDPS-STIG-v1.0.0) | 29 | 0 | remediation.md |
| [Palo Alto Networks NDM STIG v1.0.0](DISA%20STIG/CIS-Palo-Alto-Networks-NDM-STIG-v1.0.0) | 34 | 0 | remediation.md |
| [Palo Alto Networks Prisma Cloud Compute STIG v1.0.0](DISA%20STIG/CIS-Palo-Alto-Networks-Prisma-Cloud-Compute-STIG-v1.0.0) | 31 | 0 | remediation.md |
| [Red Hat Enterprise Linux 10 STIG v1.0.0](DISA%20STIG/CIS-Red-Hat-Enterprise-Linux-10-STIG-v1.0.0) | 434 | 0 | shell script (review only) |
| [Red Hat Enterprise Linux 8 STIG v2.0.0](DISA%20STIG/CIS-Red-Hat-Enterprise-Linux-8-STIG-v2.0.0) | 556 | 77 | shell script |
| [Red Hat Enterprise Linux 9 STIG v1.0.0](DISA%20STIG/CIS-Red-Hat-Enterprise-Linux-9-STIG-v1.0.0) | 452 | 59 | shell script |
| [Samsung Android 15 BYOAD STIG v1.0.0](DISA%20STIG/CIS-Samsung-Android-15-BYOAD-STIG-v1.0.0) | 14 | 0 | remediation.md |
| [Samsung Android OS 13 with Knox 3.x COBO STIG v1.0.0](DISA%20STIG/CIS-Samsung-Android-OS-13-with-Knox-3.x-COBO-STIG-v1.0.0) | 30 | 0 | remediation.md |
| [Samsung Android OS 13 with Knox 3.x COPE STIG v1.0.0](DISA%20STIG/CIS-Samsung-Android-OS-13-with-Knox-3.x-COPE-STIG-v1.0.0) | 30 | 0 | remediation.md |
| [Samsung Android OS 14 Knox 3.x STIG](DISA%20STIG/CIS-Samsung-Android-OS-14-Knox-3.x-STIG) | 35 | 0 | remediation.md |
| [Samsung Android OS 15 with Knox 3.x COBO STIG v1.0.0](DISA%20STIG/CIS-Samsung-Android-OS-15-with-Knox-3.x-COBO-STIG-v1.0.0) | 37 | 0 | remediation.md |
| [Samsung Android OS 15 with Knox 3.x COPE STIG v1.0.0](DISA%20STIG/CIS-Samsung-Android-OS-15-with-Knox-3.x-COPE-STIG-v1.0.0) | 40 | 0 | remediation.md |
| [Solaris 11 SPARC STIG v1.0.0](DISA%20STIG/CIS-Solaris-11-SPARC-STIG-v1.0.0) | 217 | 0 | shell script (review only) |
| [Solaris 11 X86 STIG v1.0.0](DISA%20STIG/CIS-Solaris-11-X86-STIG-v1.0.0) | 216 | 0 | shell script (review only) |
| [SUSE Linux Enterprise Server 15 STIG v1.0.0](DISA%20STIG/CIS-SUSE-Linux-Enterprise-Server-15-STIG-v1.0.0) | 215 | 0 | shell script (review only) |
| [Tanium 7.x Application on TanOS STIG v1.0.0](DISA%20STIG/CIS-Tanium-7.x-Application-on-TanOS-STIG-v1.0.0) | 75 | 0 | remediation.md |
| [Tanium 7.x Operating System on TanOS STIG v1.0.0](DISA%20STIG/CIS-Tanium-7.x-Operating-System-on-TanOS-STIG-v1.0.0) | 31 | 0 | remediation.md |
| [Tanium 7.x STIG v1.0.0](DISA%20STIG/CIS-Tanium-7.x-STIG-v1.0.0) | 99 | 0 | shell script (review only) |
| [Ubuntu Linux 20.04 LTS STIG v2.0.0](DISA%20STIG/CIS-Ubuntu-Linux-20.04-LTS-STIG-v2.0.0) | 389 | 69 | shell script |
| [Ubuntu Linux 22.04 LTS STIG v1.0.0](DISA%20STIG/CIS-Ubuntu-Linux-22.04-LTS-STIG-v1.0.0) | 179 | 46 | shell script |
| [Ubuntu Linux 24.04 LTS STIG v1.0.0](DISA%20STIG/CIS-Ubuntu-Linux-24.04-LTS-STIG-v1.0.0) | 188 | 45 | shell script |
| [VMware NSX 4.x Distributed Firewall STIG v1.0.0](DISA%20STIG/CIS-VMware-NSX-4.x-Distributed-Firewall-STIG-v1.0.0) | 6 | 0 | remediation.md |
| [VMware NSX 4.x Manager NDM STIG v1.0.0](DISA%20STIG/CIS-VMware-NSX-4.x-Manager-NDM-STIG-v1.0.0) | 28 | 0 | remediation.md |
| [VMware NSX 4.x Tier 0 Gateway Firewall STIG v1.0.0](DISA%20STIG/CIS-VMware-NSX-4.x-Tier-0-Gateway-Firewall-STIG-v1.0.0) | 4 | 0 | remediation.md |
| [VMware NSX 4.x Tier 0 Gateway Router STIG v1.0.0](DISA%20STIG/CIS-VMware-NSX-4.x-Tier-0-Gateway-Router-STIG-v1.0.0) | 16 | 0 | remediation.md |
| [VMware NSX 4.x Tier 1 Gateway Firewall STIG v1.0.0](DISA%20STIG/CIS-VMware-NSX-4.x-Tier-1-Gateway-Firewall-STIG-v1.0.0) | 5 | 0 | remediation.md |
| [VMware NSX 4.x Tier 1 Gateway Router STIG v1.0.0](DISA%20STIG/CIS-VMware-NSX-4.x-Tier-1-Gateway-Router-STIG-v1.0.0) | 4 | 0 | remediation.md |
| [VMware vSphere 7.0 ESXi STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-ESXi-STIG-v1.0.0) | 73 | 0 | PowerShell script (review only) |
| [VMware vSphere 7.0 VAMI STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-VAMI-STIG-v1.0.0) | 28 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter Appliance EAM STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-EAM-STIG-v1.0.0) | 33 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter Appliance Lookup Service STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-Lookup-Service-STIG-v1.0.0) | 31 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter Appliance Perfcharts STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-Perfcharts-STIG-v1.0.0) | 34 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter Appliance Photon OS STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-Photon-OS-STIG-v1.0.0) | 113 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter Appliance PostgreSQL STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-PostgreSQL-STIG-v1.0.0) | 20 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter Appliance RhttpProxy STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-RhttpProxy-STIG-v1.0.0) | 8 | 0 | remediation.md |
| [VMware vSphere 7.0 vCenter Appliance STS STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-STS-STIG-v1.0.0) | 31 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter Appliance UI STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-Appliance-UI-STIG-v1.0.0) | 33 | 0 | shell script (review only) |
| [VMware vSphere 7.0 vCenter STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-vCenter-STIG-v1.0.0) | 57 | 0 | PowerShell script (review only) |
| [VMware vSphere 7.0 Virtual Machine STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-7.0-Virtual-Machine-STIG-v1.0.0) | 28 | 0 | PowerShell script (review only) |
| [VMware vSphere 8.0 ESXi STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-ESXi-STIG-v1.0.0) | 75 | 0 | PowerShell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance Envoy STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-Envoy-STIG-v1.0.0) | 5 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance ESX Agent Manager EAM STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-ESX-Agent-Manager-EAM-STIG-v1.0.0) | 34 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance Lookup Service STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-Lookup-Service-STIG-v1.0.0) | 34 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance Management Interface VAMI STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-Management-Interface-VAMI-STIG-v1.0.0) | 22 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance Perfcharts STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-Perfcharts-STIG-v1.0.0) | 34 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance Photon OS 4.0 STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-Photon-OS-4.0-STIG-v1.0.0) | 106 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance PostgreSQL STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-PostgreSQL-STIG-v1.0.0) | 18 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance Secure Token Service STS STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-Secure-Token-Service-STS-STIG-v1.0.0) | 33 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter Appliance User Interface UI STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-Appliance-User-Interface-UI-STIG-v1.0.0) | 33 | 0 | shell script (review only) |
| [VMware vSphere 8.0 vCenter STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-vCenter-STIG-v1.0.0) | 67 | 0 | PowerShell script (review only) |
| [VMware vSphere 8.0 Virtual Machine STIG v1.0.0](DISA%20STIG/CIS-VMware-vSphere-8.0-Virtual-Machine-STIG-v1.0.0) | 25 | 0 | PowerShell script (review only) |
| [Xylok Security Suite 20.x STIG v1.0.0](DISA%20STIG/CIS-Xylok-Security-Suite-20.x-STIG-v1.0.0) | 19 | 0 | shell script (review only) |

## Desktop Software

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [Google Chrome Browser Cloud Management v1.0.0](Desktop%20Software/CIS-Google-Chrome-Browser-Cloud-Management-v1.0.0) | 106 | 1 | PowerShell |
| [Google Chrome Enterprise Core Browser v1.0.0 archive](Desktop%20Software/CIS-Google-Chrome-Enterprise-Core-Browser-v1.0.0-archive) | 111 | 1 | PowerShell |
| [Google Chrome Enterprise Core Browser v1.1.1](Desktop%20Software/CIS-Google-Chrome-Enterprise-Core-Browser-v1.1.1) | 120 | 1 | PowerShell |
| [Google Chrome Group Policy v1.1.1](Desktop%20Software/CIS-Google-Chrome-Group-Policy-v1.1.1) | 140 | 109 | PowerShell |
| [Google Chrome v3.0.0](Desktop%20Software/CIS-Google-Chrome-v3.0.0) | 118 | 74 | PowerShell |
| [macOS Safari v2.0.0 archive](Desktop%20Software/CIS-macOS-Safari-v2.0.0-archive) | 11 | 0 | remediation.md |
| [Microsoft Edge v5.0.0 archive](Desktop%20Software/CIS-Microsoft-Edge-v5.0.0-archive) | 147 | 142 | PowerShell |
| [Microsoft Edge v5.0.1](Desktop%20Software/CIS-Microsoft-Edge-v5.0.1) | 147 | 142 | PowerShell |
| [Microsoft Internet Explorer 10 v1.0.0 archive](Desktop%20Software/CIS-Microsoft-Internet-Explorer-10-v1.0.0-archive) | 150 | 0 | remediation.md |
| [Microsoft Internet Explorer 10 v1.1.0 archive](Desktop%20Software/CIS-Microsoft-Internet-Explorer-10-v1.1.0-archive) | 150 | 0 | remediation.md |
| [Microsoft Internet Explorer 11 v1.0.0 archive](Desktop%20Software/CIS-Microsoft-Internet-Explorer-11-v1.0.0-archive) | 156 | 0 | remediation.md |
| [Microsoft Internet Explorer 9 v1.0.0 archive](Desktop%20Software/CIS-Microsoft-Internet-Explorer-9-v1.0.0-archive) | 102 | 0 | remediation.md |
| [Microsoft Office 2013 v1.1.0 archive](Desktop%20Software/CIS-Microsoft-Office-2013-v1.1.0-archive) | 52 | 0 | remediation.md |
| [Microsoft Office 2016 v1.1.0 archive](Desktop%20Software/CIS-Microsoft-Office-2016-v1.1.0-archive) | 53 | 0 | remediation.md |
| [Microsoft Office Enterprise v2.0.1](Desktop%20Software/CIS-Microsoft-Office-Enterprise-v2.0.1) | 240 | 210 | PowerShell |
| [Microsoft Office Excel 2016 v1.0.1](Desktop%20Software/CIS-Microsoft-Office-Excel-2016-v1.0.1) | 34 | 0 | remediation.md |
| [Microsoft Office Outlook 2013 v1.1.0 archive](Desktop%20Software/CIS-Microsoft-Office-Outlook-2013-v1.1.0-archive) | 75 | 0 | remediation.md |
| [Microsoft Office Outlook 2016 v1.1.0 archive](Desktop%20Software/CIS-Microsoft-Office-Outlook-2016-v1.1.0-archive) | 75 | 0 | remediation.md |
| [Microsoft Office Word 2013 v1.1.0 archive](Desktop%20Software/CIS-Microsoft-Office-Word-2013-v1.1.0-archive) | 24 | 0 | remediation.md |
| [Microsoft Office Word 2016 v1.1.0 archive](Desktop%20Software/CIS-Microsoft-Office-Word-2016-v1.1.0-archive) | 24 | 0 | remediation.md |
| [Mozilla Firefox 102 ESR v1.0.0 archive](Desktop%20Software/CIS-Mozilla-Firefox-102-ESR-v1.0.0-archive) | 52 | 0 | remediation.md |
| [Mozilla Firefox 38 ESR v1.0.0 archive](Desktop%20Software/CIS-Mozilla-Firefox-38-ESR-v1.0.0-archive) | 51 | 0 | remediation.md |
| [Mozilla Firefox ESR GPO v1.0.1](Desktop%20Software/CIS-Mozilla-Firefox-ESR-GPO-v1.0.1) | 55 | 54 | PowerShell |

## DevSecOps Tools

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [GitHub v1.2.0 archive](DevSecOps%20Tools/CIS-GitHub-v1.2.0-archive) | 120 | 0 | remediation.md |
| [GitHub v1.2.1](DevSecOps%20Tools/CIS-GitHub-v1.2.1) | 120 | 0 | remediation.md |
| [GitLab v1.0.1](DevSecOps%20Tools/CIS-GitLab-v1.0.1) | 122 | 0 | remediation.md |
| [Visual Studio Code GPO v1.0.1](DevSecOps%20Tools/CIS-Visual-Studio-Code-GPO-v1.0.1) | 6 | 5 | PowerShell |

## Mobile Devices

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [Apple iOS 18 and iPadOS 18 Intune v1.0.0 archive](Mobile%20Devices/CIS-Apple-iOS-18-and-iPadOS-18-Intune-v1.0.0-archive) | 94 | 0 | remediation.md |
| [Apple iOS 18 and iPadOS 18 Intune v2.0.0](Mobile%20Devices/CIS-Apple-iOS-18-and-iPadOS-18-Intune-v2.0.0) | 94 | 0 | remediation.md |
| [Apple iOS 26 and iPadOS 26 Intune v1.0.0](Mobile%20Devices/CIS-Apple-iOS-26-and-iPadOS-26-Intune-v1.0.0) | 94 | 0 | remediation.md |
| [Apple iOS 26 v2.0.0](Mobile%20Devices/CIS-Apple-iOS-26-v2.0.0) | 105 | 0 | remediation.md |
| [Apple iOS 27 v1.0.0](Mobile%20Devices/CIS-Apple-iOS-27-v1.0.0) | 105 | 0 | remediation.md |
| [Apple iPadOS 26 v2.0.0](Mobile%20Devices/CIS-Apple-iPadOS-26-v2.0.0) | 103 | 0 | remediation.md |
| [Apple iPadOS 27 v1.0.0](Mobile%20Devices/CIS-Apple-iPadOS-27-v1.0.0) | 103 | 0 | remediation.md |
| [Google Android v1.5.0 archive](Mobile%20Devices/CIS-Google-Android-v1.5.0-archive) | 45 | 0 | remediation.md |
| [Google Android v1.6.0](Mobile%20Devices/CIS-Google-Android-v1.6.0) | 45 | 0 | remediation.md |
| [Microsoft Intune for Apple iOS 17 and iPadOS 17 v2.0.0](Mobile%20Devices/CIS-Microsoft-Intune-for-Apple-iOS-17-and-iPadOS-17-v2.0.0) | 94 | 0 | remediation.md |

## Network Devices

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [Arista EOS v1.0.0](Network%20Devices/CIS-Arista-EOS-v1.0.0) | 33 | 0 | device commands (review only) |
| [Check Point Firewall v1.1.0](Network%20Devices/CIS-Check-Point-Firewall-v1.1.0) | 60 | 0 | device commands (review only) |
| [Cisco ASA 9.x Firewall v1.1.0](Network%20Devices/CIS-Cisco-ASA-9.x-Firewall-v1.1.0) | 78 | 0 | device commands (review only) |
| [Cisco Firepower Threat Defense v1.0.0](Network%20Devices/CIS-Cisco-Firepower-Threat-Defense-v1.0.0) | 48 | 0 | remediation.md |
| [Cisco Firewall v4.1.0](Network%20Devices/CIS-Cisco-Firewall-v4.1.0) | 82 | 0 | device commands (review only) |
| [Cisco IOS XE 16.x v2.2.0](Network%20Devices/CIS-Cisco-IOS-XE-16.x-v2.2.0) | 85 | 0 | device commands (review only) |
| [Cisco IOS XE 17.x v2.2.1 archive](Network%20Devices/CIS-Cisco-IOS-XE-17.x-v2.2.1-archive) | 84 | 0 | device commands (review only) |
| [Cisco IOS XE 17.x v2.2.2](Network%20Devices/CIS-Cisco-IOS-XE-17.x-v2.2.2) | 84 | 0 | device commands (review only) |
| [Cisco IOS XR 7.x v1.0.1](Network%20Devices/CIS-Cisco-IOS-XR-7.x-v1.0.1) | 53 | 0 | device commands (review only) |
| [Cisco NX OS v1.2.0 archive](Network%20Devices/CIS-Cisco-NX-OS-v1.2.0-archive) | 62 | 0 | device commands (review only) |
| [Cisco NX OS v1.2.1](Network%20Devices/CIS-Cisco-NX-OS-v1.2.1) | 62 | 0 | device commands (review only) |
| [ExtremeNetworks SLX OS 20.X.X v1.0.1](Network%20Devices/CIS-ExtremeNetworks-SLX-OS-20.X.X-v1.0.1) | 19 | 0 | device commands (review only) |
| [F5 Networks v1.0.0 archive](Network%20Devices/CIS-F5-Networks-v1.0.0-archive) | 29 | 0 | device commands (review only) |
| [FortiGate 7.0.x v1.2.0 archive](Network%20Devices/CIS-FortiGate-7.0.x-v1.2.0-archive) | 53 | 0 | device commands (review only) |
| [FortiGate 7.0.x v1.3.0 archive](Network%20Devices/CIS-FortiGate-7.0.x-v1.3.0-archive) | 56 | 0 | device commands (review only) |
| [FortiGate 7.0.x v1.4.0 archive](Network%20Devices/CIS-FortiGate-7.0.x-v1.4.0-archive) | 56 | 0 | device commands (review only) |
| [FortiGate 7.0.x v1.4.1](Network%20Devices/CIS-FortiGate-7.0.x-v1.4.1) | 56 | 0 | device commands (review only) |
| [FortiGate 7.4.x v1.0.0 archive](Network%20Devices/CIS-FortiGate-7.4.x-v1.0.0-archive) | 70 | 0 | device commands (review only) |
| [FortiGate 7.4.x v1.0.1](Network%20Devices/CIS-FortiGate-7.4.x-v1.0.1) | 64 | 0 | device commands (review only) |
| [HPE Aruba Networking CX Switch v1.0.0 archive](Network%20Devices/CIS-HPE-Aruba-Networking-CX-Switch-v1.0.0-archive) | 79 | 0 | device commands (review only) |
| [HPE Aruba Networking CX Switch v1.0.1](Network%20Devices/CIS-HPE-Aruba-Networking-CX-Switch-v1.0.1) | 80 | 0 | device commands (review only) |
| [Juniper OS v2.1.0](Network%20Devices/CIS-Juniper-OS-v2.1.0) | 178 | 0 | device commands (review only) |
| [Palo Alto Firewall 10 v1.3.0](Network%20Devices/CIS-Palo-Alto-Firewall-10-v1.3.0) | 78 | 0 | remediation.md |
| [Palo Alto Firewall 11 v1.1.0 archive](Network%20Devices/CIS-Palo-Alto-Firewall-11-v1.1.0-archive) | 79 | 0 | remediation.md |
| [Palo Alto Firewall 11 v1.2.0 archive](Network%20Devices/CIS-Palo-Alto-Firewall-11-v1.2.0-archive) | 78 | 0 | remediation.md |
| [Palo Alto Firewall 11 v1.2.1](Network%20Devices/CIS-Palo-Alto-Firewall-11-v1.2.1) | 79 | 0 | remediation.md |
| [pfSense Firewall v1.1.0 archive](Network%20Devices/CIS-pfSense-Firewall-v1.1.0-archive) | 33 | 0 | remediation.md |
| [pfSense Firewall v1.1.1](Network%20Devices/CIS-pfSense-Firewall-v1.1.1) | 33 | 0 | remediation.md |
| [Sophos Firewall v21 v1.0.0](Network%20Devices/CIS-Sophos-Firewall-v21-v1.0.0) | 36 | 0 | remediation.md |
| [Sophos Firewall v22 v1.0.0](Network%20Devices/CIS-Sophos-Firewall-v22-v1.0.0) | 40 | 0 | remediation.md |
| [Versa OS Ubuntu 18.04 LTS v1.0.0](Network%20Devices/CIS-Versa-OS-Ubuntu-18.04-LTS-v1.0.0) | 239 | 35 | shell script |
| [Versa OS Ubuntu 22.04 LTS v1.0.0](Network%20Devices/CIS-Versa-OS-Ubuntu-22.04-LTS-v1.0.0) | 287 | 53 | shell script |

## Operating Systems

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [AKS Optimized Azure Linux 2 v1.1.0](Operating%20Systems/CIS-AKS-Optimized-Azure-Linux-2-v1.1.0) | 135 | 58 | shell script |
| [AKS Optimized Azure Linux 3 v1.0.0](Operating%20Systems/CIS-AKS-Optimized-Azure-Linux-3-v1.0.0) | 141 | 57 | shell script |
| [Alibaba Cloud Linux 3 v2.0.0](Operating%20Systems/CIS-Alibaba-Cloud-Linux-3-v2.0.0) | 318 | 77 | shell script |
| [Aliyun Linux 2 v1.0.0 archive](Operating%20Systems/CIS-Aliyun-Linux-2-v1.0.0-archive) | 204 | 50 | shell script |
| [AlmaLinux OS 10 v1.0.0](Operating%20Systems/CIS-AlmaLinux-OS-10-v1.0.0) | 328 | 75 | shell script |
| [AlmaLinux OS 8 v4.0.1](Operating%20Systems/CIS-AlmaLinux-OS-8-v4.0.1) | 322 | 77 | shell script |
| [AlmaLinux OS 9 v3.0.1](Operating%20Systems/CIS-AlmaLinux-OS-9-v3.0.1) | 352 | 86 | shell script |
| [Amazon Linux 2 v4.0.0](Operating%20Systems/CIS-Amazon-Linux-2-v4.0.0) | 287 | 51 | shell script |
| [Amazon Linux 2014.09 2015.03 v1.1.0 archive](Operating%20Systems/CIS-Amazon-Linux-2014.09-2015.03-v1.1.0-archive) | 202 | 35 | shell script |
| [Amazon Linux 2014.09 v1.0.0](Operating%20Systems/CIS-Amazon-Linux-2014.09-v1.0.0) | 202 | 35 | shell script |
| [Amazon Linux 2023 v2.0.0](Operating%20Systems/CIS-Amazon-Linux-2023-v2.0.0) | 342 | 75 | shell script |
| [Amazon Linux v2.0.0 archive](Operating%20Systems/CIS-Amazon-Linux-v2.0.0-archive) | 215 | 51 | shell script |
| [Amazon Linux v2.1.0 archive](Operating%20Systems/CIS-Amazon-Linux-v2.1.0-archive) | 216 | 53 | shell script |
| [Apple macOS 12.0 Monterey Cloud tailored v1.1.0](Operating%20Systems/CIS-Apple-macOS-12.0-Monterey-Cloud-tailored-v1.1.0) | 55 | 18 | shell script |
| [Apple macOS 12.0 Monterey v4.0.0](Operating%20Systems/CIS-Apple-macOS-12.0-Monterey-v4.0.0) | 112 | 27 | shell script |
| [Apple macOS 13.0 Ventura Cloud tailored v1.1.0](Operating%20Systems/CIS-Apple-macOS-13.0-Ventura-Cloud-tailored-v1.1.0) | 55 | 19 | shell script |
| [Apple macOS 13.0 Ventura v3.1.0 archive](Operating%20Systems/CIS-Apple-macOS-13.0-Ventura-v3.1.0-archive) | 119 | 26 | shell script |
| [Apple macOS 13.0 Ventura v4.0.0](Operating%20Systems/CIS-Apple-macOS-13.0-Ventura-v4.0.0) | 117 | 26 | shell script |
| [Apple MacOS 14.0 Sonoma Intune v1.0.0](Operating%20Systems/CIS-Apple-MacOS-14.0-Sonoma-Intune-v1.0.0) | 87 | 0 | remediation.md |
| [Apple macOS 14.0 Sonoma v4.0.0](Operating%20Systems/CIS-Apple-macOS-14.0-Sonoma-v4.0.0) | 118 | 25 | shell script |
| [Apple macOS 15.0 Sequoia Cloud tailored v1.0.0](Operating%20Systems/CIS-Apple-macOS-15.0-Sequoia-Cloud-tailored-v1.0.0) | 57 | 18 | shell script |
| [Apple MacOS 15.0 Sequoia Intune v1.0.0 archive](Operating%20Systems/CIS-Apple-MacOS-15.0-Sequoia-Intune-v1.0.0-archive) | 87 | 0 | remediation.md |
| [Apple MacOS 15.0 Sequoia Intune v1.1.0](Operating%20Systems/CIS-Apple-MacOS-15.0-Sequoia-Intune-v1.1.0) | 88 | 0 | remediation.md |
| [Apple macOS 15.0 Sequoia v3.0.0](Operating%20Systems/CIS-Apple-macOS-15.0-Sequoia-v3.0.0) | 130 | 24 | shell script |
| [Apple MacOS 26 Tahoe Intune v1.0.0](Operating%20Systems/CIS-Apple-MacOS-26-Tahoe-Intune-v1.0.0) | 100 | 0 | remediation.md |
| [Apple macOS 26 Tahoe v2.0.0](Operating%20Systems/CIS-Apple-macOS-26-Tahoe-v2.0.0) | 129 | 24 | shell script |
| [Apple macOS 27 Golden Gate v1.0.0](Operating%20Systems/CIS-Apple-macOS-27-Golden-Gate-v1.0.0) | 127 | 23 | shell script |
| [Azure Compute Microsoft Windows Server 2019 v1.0.0 archive](Operating%20Systems/CIS-Azure-Compute-Microsoft-Windows-Server-2019-v1.0.0-archive) | 250 | 0 | remediation.md |
| [Azure Container Linux v1.0.0](Operating%20Systems/CIS-Azure-Container-Linux-v1.0.0) | 116 | 15 | shell script |
| [Azure Linux 4 v1.0.0](Operating%20Systems/CIS-Azure-Linux-4-v1.0.0) | 339 | 64 | shell script |
| [BottleRocket v1.0.0](Operating%20Systems/CIS-BottleRocket-v1.0.0) | 28 | 4 | shell script |
| [Debian Linux 10 v1.0.0 archive](Operating%20Systems/CIS-Debian-Linux-10-v1.0.0-archive) | 235 | 41 | shell script |
| [Debian Linux 10 v2.0.0 archive](Operating%20Systems/CIS-Debian-Linux-10-v2.0.0-archive) | 285 | 41 | shell script |
| [Debian Linux 11 v1.0.0 archive](Operating%20Systems/CIS-Debian-Linux-11-v1.0.0-archive) | 279 | 41 | shell script |
| [Debian Linux 11 v2.0.0](Operating%20Systems/CIS-Debian-Linux-11-v2.0.0) | 300 | 43 | shell script |
| [Debian Linux 12 v2.0.0](Operating%20Systems/CIS-Debian-Linux-12-v2.0.0) | 333 | 81 | shell script |
| [Debian Linux 13 v1.1.0](Operating%20Systems/CIS-Debian-Linux-13-v1.1.0) | 350 | 87 | shell script |
| [Debian Linux 9 v1.0.1 archive](Operating%20Systems/CIS-Debian-Linux-9-v1.0.1-archive) | 218 | 45 | shell script |
| [FreeBSD 14 v1.0.1](Operating%20Systems/CIS-FreeBSD-14-v1.0.1) | 148 | 2 | shell script |
| [Google ChromeOS v1.1.0 archive](Operating%20Systems/CIS-Google-ChromeOS-v1.1.0-archive) | 198 | 0 | remediation.md |
| [Google ChromeOS v1.2.1](Operating%20Systems/CIS-Google-ChromeOS-v1.2.1) | 207 | 0 | remediation.md |
| [IBM AIX 7 v1.2.0](Operating%20Systems/CIS-IBM-AIX-7-v1.2.0) | 232 | 66 | shell script |
| [IBM CICS Transaction Server 6.1 v1.1.0](Operating%20Systems/CIS-IBM-CICS-Transaction-Server-6.1-v1.1.0) | 8 | 0 | command list (review only) |
| [IBM Db2 13 for z OS v1.0.0](Operating%20Systems/CIS-IBM-Db2-13-for-z-OS-v1.0.0) | 78 | 0 | SQL script (review only) |
| [IBM i V7R2M0 v1.0.2 archive](Operating%20Systems/CIS-IBM-i-V7R2M0-v1.0.2-archive) | 106 | 0 | command list (review only) |
| [IBM i V7R3M0 v1.0.0 archive](Operating%20Systems/CIS-IBM-i-V7R3M0-v1.0.0-archive) | 106 | 0 | command list (review only) |
| [IBM i V7R4M0 v2.0.0 archive](Operating%20Systems/CIS-IBM-i-V7R4M0-v2.0.0-archive) | 118 | 0 | command list (review only) |
| [IBM i V7R4M0 v2.1.0](Operating%20Systems/CIS-IBM-i-V7R4M0-v2.1.0) | 117 | 0 | command list (review only) |
| [IBM i V7R5M0 v2.0.0 archive](Operating%20Systems/CIS-IBM-i-V7R5M0-v2.0.0-archive) | 118 | 0 | command list (review only) |
| [IBM i V7R5M0 v2.1.0](Operating%20Systems/CIS-IBM-i-V7R5M0-v2.1.0) | 117 | 0 | command list (review only) |
| [IBM z OS V2R5 with RACF v1.0.0 archive](Operating%20Systems/CIS-IBM-z-OS-V2R5-with-RACF-v1.0.0-archive) | 219 | 0 | command list (review only) |
| [IBM z OS V2R5 with RACF v1.1.0](Operating%20Systems/CIS-IBM-z-OS-V2R5-with-RACF-v1.1.0) | 216 | 0 | command list (review only) |
| [IBM z OS with RACF v1.0.0](Operating%20Systems/CIS-IBM-z-OS-with-RACF-v1.0.0) | 235 | 0 | command list (review only) |
| [Linux Mint 22 v1.0.0](Operating%20Systems/CIS-Linux-Mint-22-v1.0.0) | 249 | 56 | shell script |
| [Microsoft Defender Antivirus v1.0.1](Operating%20Systems/CIS-Microsoft-Defender-Antivirus-v1.0.1) | 59 | 59 | PowerShell |
| [Microsoft Intune for Edge v1.0.0](Operating%20Systems/CIS-Microsoft-Intune-for-Edge-v1.0.0) | 138 | 0 | remediation.md |
| [Microsoft Intune for Microsoft Defender Antivirus v1.0.0 archive](Operating%20Systems/CIS-Microsoft-Intune-for-Microsoft-Defender-Antivirus-v1.0.0-archive) | 55 | 1 | PowerShell |
| [Microsoft Intune for Microsoft Defender Antivirus v1.0.1](Operating%20Systems/CIS-Microsoft-Intune-for-Microsoft-Defender-Antivirus-v1.0.1) | 55 | 1 | PowerShell |
| [Microsoft Intune for Office v1.1.0](Operating%20Systems/CIS-Microsoft-Intune-for-Office-v1.1.0) | 238 | 1 | PowerShell |
| [Microsoft Intune for Windows 10 v5.0.0 archive](Operating%20Systems/CIS-Microsoft-Intune-for-Windows-10-v5.0.0-archive) | 362 | 0 | remediation.md |
| [Microsoft Intune for Windows 10 v5.0.1](Operating%20Systems/CIS-Microsoft-Intune-for-Windows-10-v5.0.1) | 362 | 0 | remediation.md |
| [Microsoft Intune for Windows 11 v5.0.1](Operating%20Systems/CIS-Microsoft-Intune-for-Windows-11-v5.0.1) | 419 | 15 | PowerShell |
| [Microsoft Windows 10 EMS Gateway v3.0.0](Operating%20Systems/CIS-Microsoft-Windows-10-EMS-Gateway-v3.0.0) | 542 | 506 | PowerShell |
| [Microsoft Windows 10 Enterprise Release 1511 v1.1.0](Operating%20Systems/CIS-Microsoft-Windows-10-Enterprise-Release-1511-v1.1.0) | 406 | 66 | PowerShell |
| [Microsoft Windows 10 Enterprise Release 1607 v1.2.0](Operating%20Systems/CIS-Microsoft-Windows-10-Enterprise-Release-1607-v1.2.0) | 478 | 66 | PowerShell |
| [Microsoft Windows 10 Enterprise Release 1703 v1.3.0](Operating%20Systems/CIS-Microsoft-Windows-10-Enterprise-Release-1703-v1.3.0) | 474 | 66 | PowerShell |
| [Microsoft Windows 10 Enterprise RTM Release 1507 v1.0.0](Operating%20Systems/CIS-Microsoft-Windows-10-Enterprise-RTM-Release-1507-v1.0.0) | 384 | 0 | remediation.md |
| [Microsoft Windows 10 Enterprise v2.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-10-Enterprise-v2.0.0-archive) | 527 | 69 | PowerShell |
| [Microsoft Windows 10 Enterprise v4.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-10-Enterprise-v4.0.0-archive) | 543 | 456 | PowerShell |
| [Microsoft Windows 10 Enterprise v5.0.1](Operating%20Systems/CIS-Microsoft-Windows-10-Enterprise-v5.0.1) | 501 | 481 | PowerShell |
| [Microsoft Windows 10 Stand alone v3.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-10-Stand-alone-v3.0.0-archive) | 489 | 402 | PowerShell |
| [Microsoft Windows 10 Stand alone v4.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-10-Stand-alone-v4.0.0-archive) | 494 | 408 | PowerShell |
| [Microsoft Windows 10 Stand alone v5.0.1](Operating%20Systems/CIS-Microsoft-Windows-10-Stand-alone-v5.0.1) | 456 | 440 | PowerShell |
| [Microsoft Windows 11 Enterprise v5.1.1](Operating%20Systems/CIS-Microsoft-Windows-11-Enterprise-v5.1.1) | 535 | 516 | PowerShell |
| [Microsoft Windows 11 Stand alone v2.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-11-Stand-alone-v2.0.0-archive) | 502 | 71 | PowerShell |
| [Microsoft Windows 11 Stand alone v5.0.1](Operating%20Systems/CIS-Microsoft-Windows-11-Stand-alone-v5.0.1) | 488 | 473 | PowerShell |
| [Microsoft Windows 7 Workstation v3.2.0 archive](Operating%20Systems/CIS-Microsoft-Windows-7-Workstation-v3.2.0-archive) | 392 | 66 | PowerShell |
| [Microsoft Windows 8 v1.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-8-v1.0.0-archive) | 414 | 0 | remediation.md |
| [Microsoft Windows 8.1 Workstation v2.4.0 archive](Operating%20Systems/CIS-Microsoft-Windows-8.1-Workstation-v2.4.0-archive) | 432 | 67 | PowerShell |
| [Microsoft Windows Server 2003 v3.1.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2003-v3.1.0-archive) | 220 | 0 | remediation.md |
| [Microsoft Windows Server 2008 non R2 v3.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2008-non-R2-v3.0.0-archive) | 293 | 0 | remediation.md |
| [Microsoft Windows Server 2008 non R2 v3.3.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2008-non-R2-v3.3.0-archive) | 317 | 0 | remediation.md |
| [Microsoft Windows Server 2008 R2 v3.2.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2008-R2-v3.2.0-archive) | 327 | 79 | PowerShell |
| [Microsoft Windows Server 2008 R2 v3.3.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2008-R2-v3.3.0-archive) | 336 | 79 | PowerShell |
| [Microsoft Windows Server 2012 non R2 v2.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-non-R2-v2.0.0-archive) | 312 | 65 | PowerShell |
| [Microsoft Windows Server 2012 non R2 v2.4.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-non-R2-v2.4.0-archive) | 354 | 80 | PowerShell |
| [Microsoft Windows Server 2012 non R2 v3.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-non-R2-v3.0.0-archive) | 355 | 80 | PowerShell |
| [Microsoft Windows Server 2012 R2 v1.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v1.0.0-archive) | 215 | 0 | remediation.md |
| [Microsoft Windows Server 2012 R2 v1.1.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v1.1.0-archive) | 238 | 0 | remediation.md |
| [Microsoft Windows Server 2012 R2 v2.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.0.0-archive) | 301 | 0 | remediation.md |
| [Microsoft Windows Server 2012 R2 v2.1.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.1.0-archive) | 309 | 0 | remediation.md |
| [Microsoft Windows Server 2012 R2 v2.2.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.2.0-archive) | 318 | 65 | PowerShell |
| [Microsoft Windows Server 2012 R2 v2.2.1 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.2.1-archive) | 321 | 65 | PowerShell |
| [Microsoft Windows Server 2012 R2 v2.3.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.3.0-archive) | 329 | 67 | PowerShell |
| [Microsoft Windows Server 2012 R2 v2.4.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.4.0-archive) | 348 | 80 | PowerShell |
| [Microsoft Windows Server 2012 R2 v2.5.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.5.0-archive) | 354 | 80 | PowerShell |
| [Microsoft Windows Server 2012 R2 v2.6.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v2.6.0-archive) | 359 | 80 | PowerShell |
| [Microsoft Windows Server 2012 R2 v3.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-R2-v3.0.0-archive) | 363 | 80 | PowerShell |
| [Microsoft Windows Server 2012 v1.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2012-v1.0.0-archive) | 245 | 0 | remediation.md |
| [Microsoft Windows Server 2016 v4.0.1](Operating%20Systems/CIS-Microsoft-Windows-Server-2016-v4.0.1) | 422 | 399 | PowerShell |
| [Microsoft Windows Server 2019 Stand alone v2.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2019-Stand-alone-v2.0.0-archive) | 356 | 273 | PowerShell |
| [Microsoft Windows Server 2019 Stand alone v4.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2019-Stand-alone-v4.0.0-archive) | 363 | 275 | PowerShell |
| [Microsoft Windows Server 2019 Stand alone v4.0.1](Operating%20Systems/CIS-Microsoft-Windows-Server-2019-Stand-alone-v4.0.1) | 334 | 319 | PowerShell |
| [Microsoft Windows Server 2019 v5.0.1](Operating%20Systems/CIS-Microsoft-Windows-Server-2019-v5.0.1) | 400 | 376 | PowerShell |
| [Microsoft Windows Server 2022 Stand alone v2.0.0 archive](Operating%20Systems/CIS-Microsoft-Windows-Server-2022-Stand-alone-v2.0.0-archive) | 342 | 257 | PowerShell |
| [Microsoft Windows Server 2022 Stand alone v2.0.1](Operating%20Systems/CIS-Microsoft-Windows-Server-2022-Stand-alone-v2.0.1) | 342 | 327 | PowerShell |
| [Microsoft Windows Server 2022 v5.1.0](Operating%20Systems/CIS-Microsoft-Windows-Server-2022-v5.1.0) | 408 | 384 | PowerShell |
| [Microsoft Windows Server 2025 Stand alone v2.0.0](Operating%20Systems/CIS-Microsoft-Windows-Server-2025-Stand-alone-v2.0.0) | 361 | 345 | PowerShell |
| [Microsoft Windows Server 2025 v2.1.1](Operating%20Systems/CIS-Microsoft-Windows-Server-2025-v2.1.1) | 428 | 404 | PowerShell |
| [Microsoft Windows XP v3.1.0 archive](Operating%20Systems/CIS-Microsoft-Windows-XP-v3.1.0-archive) | 249 | 0 | remediation.md |
| [Oracle Linux 10 v1.0.0](Operating%20Systems/CIS-Oracle-Linux-10-v1.0.0) | 328 | 75 | shell script |
| [Oracle Linux 6 v2.0.0 archive](Operating%20Systems/CIS-Oracle-Linux-6-v2.0.0-archive) | 242 | 48 | shell script |
| [Oracle Linux 7 v4.0.0 archive](Operating%20Systems/CIS-Oracle-Linux-7-v4.0.0-archive) | 301 | 45 | shell script |
| [Oracle Linux 8 v4.0.1](Operating%20Systems/CIS-Oracle-Linux-8-v4.0.1) | 322 | 77 | shell script |
| [Oracle Linux 9 v3.0.1](Operating%20Systems/CIS-Oracle-Linux-9-v3.0.1) | 352 | 86 | shell script |
| [Oracle Solaris 11 v1.1.0 archive](Operating%20Systems/CIS-Oracle-Solaris-11-v1.1.0-archive) | 93 | 35 | shell script |
| [Oracle Solaris 11.1 v1.0.0 archive](Operating%20Systems/CIS-Oracle-Solaris-11.1-v1.0.0-archive) | 91 | 32 | shell script |
| [Oracle Solaris 11.4 v1.1.0](Operating%20Systems/CIS-Oracle-Solaris-11.4-v1.1.0) | 90 | 39 | shell script |
| [Red Hat Enterprise Linux 10 v1.0.1](Operating%20Systems/CIS-Red-Hat-Enterprise-Linux-10-v1.0.1) | 328 | 75 | shell script |
| [Red Hat Enterprise Linux 8 v4.0.1](Operating%20Systems/CIS-Red-Hat-Enterprise-Linux-8-v4.0.1) | 322 | 77 | shell script |
| [Red Hat Enterprise Linux 9 v3.0.1](Operating%20Systems/CIS-Red-Hat-Enterprise-Linux-9-v3.0.1) | 352 | 86 | shell script |
| [RHEL8 on IBM Z Linux v1.0.0](Operating%20Systems/CIS-RHEL8-on-IBM-Z-Linux-v1.0.0) | 265 | 52 | shell script |
| [Rocky Linux 10 v1.0.0](Operating%20Systems/CIS-Rocky-Linux-10-v1.0.0) | 328 | 75 | shell script |
| [Rocky Linux 8 v3.0.1](Operating%20Systems/CIS-Rocky-Linux-8-v3.0.1) | 322 | 77 | shell script |
| [Rocky Linux 9 v3.0.1](Operating%20Systems/CIS-Rocky-Linux-9-v3.0.1) | 352 | 86 | shell script |
| [ROS Melodic v1.0.0 archive](Operating%20Systems/CIS-ROS-Melodic-v1.0.0-archive) | 224 | 39 | shell script |
| [SUSE Linux Enterprise 11 v2.1.1](Operating%20Systems/CIS-SUSE-Linux-Enterprise-11-v2.1.1) | 222 | 51 | shell script |
| [SUSE Linux Enterprise 12 v2.0.0 archive](Operating%20Systems/CIS-SUSE-Linux-Enterprise-12-v2.0.0-archive) | 221 | 52 | shell script |
| [SUSE Linux Enterprise 12 v3.0.0 archive](Operating%20Systems/CIS-SUSE-Linux-Enterprise-12-v3.0.0-archive) | 214 | 27 | shell script |
| [SUSE Linux Enterprise 12 v3.1.0 archive](Operating%20Systems/CIS-SUSE-Linux-Enterprise-12-v3.1.0-archive) | 214 | 27 | shell script |
| [SUSE Linux Enterprise 12 v3.2.0 archive](Operating%20Systems/CIS-SUSE-Linux-Enterprise-12-v3.2.0-archive) | 214 | 25 | shell script |
| [SUSE Linux Enterprise 12 v3.2.1](Operating%20Systems/CIS-SUSE-Linux-Enterprise-12-v3.2.1) | 214 | 26 | shell script |
| [SUSE Linux Enterprise 15 v3.0.0](Operating%20Systems/CIS-SUSE-Linux-Enterprise-15-v3.0.0) | 325 | 81 | shell script |
| [SUSE Linux Enterprise 16 v1.0.0](Operating%20Systems/CIS-SUSE-Linux-Enterprise-16-v1.0.0) | 336 | 76 | shell script |
| [SUSE Linux Enterprise Server 12 v1.0.0 archive](Operating%20Systems/CIS-SUSE-Linux-Enterprise-Server-12-v1.0.0-archive) | 193 | 39 | shell script |
| [Talos Linux v2.0.0](Operating%20Systems/CIS-Talos-Linux-v2.0.0) | 21 | 0 | shell script (review only) |
| [TencentOS Linux 4 v1.0.0](Operating%20Systems/CIS-TencentOS-Linux-4-v1.0.0) | 344 | 80 | shell script |
| [Ubuntu 12.04 LTS Server v1.1.0 archive](Operating%20Systems/CIS-Ubuntu-12.04-LTS-Server-v1.1.0-archive) | 180 | 19 | shell script |
| [Ubuntu 18.04 LXD Container v1.0.0 archive](Operating%20Systems/CIS-Ubuntu-18.04-LXD-Container-v1.0.0-archive) | 177 | 38 | shell script |
| [Ubuntu Linux 14.04 LTS v2.1.0 archive](Operating%20Systems/CIS-Ubuntu-Linux-14.04-LTS-v2.1.0-archive) | 220 | 29 | shell script |
| [Ubuntu Linux 16.04 LTS v2.0.0 archive](Operating%20Systems/CIS-Ubuntu-Linux-16.04-LTS-v2.0.0-archive) | 243 | 32 | shell script |
| [Ubuntu Linux 18.04 LTS v2.0.1 archive](Operating%20Systems/CIS-Ubuntu-Linux-18.04-LTS-v2.0.1-archive) | 241 | 43 | shell script |
| [Ubuntu Linux 18.04 LTS v2.2.0](Operating%20Systems/CIS-Ubuntu-Linux-18.04-LTS-v2.2.0) | 282 | 43 | shell script |
| [Ubuntu Linux 18.04 LXD Host v1.0.0 archive](Operating%20Systems/CIS-Ubuntu-Linux-18.04-LXD-Host-v1.0.0-archive) | 241 | 44 | shell script |
| [Ubuntu Linux 20.04 LTS v3.0.0](Operating%20Systems/CIS-Ubuntu-Linux-20.04-LTS-v3.0.0) | 313 | 51 | shell script |
| [Ubuntu Linux 22.04 LTS v3.0.0](Operating%20Systems/CIS-Ubuntu-Linux-22.04-LTS-v3.0.0) | 306 | 60 | shell script |
| [Ubuntu Linux 24.04 LTS v2.0.0](Operating%20Systems/CIS-Ubuntu-Linux-24.04-LTS-v2.0.0) | 332 | 80 | shell script |
| [Ubuntu Linux 26.04 LTS v1.0.0](Operating%20Systems/CIS-Ubuntu-Linux-26.04-LTS-v1.0.0) | 350 | 87 | shell script |
| [Wind River eLxr 12 v1.2.0](Operating%20Systems/CIS-Wind-River-eLxr-12-v1.2.0) | 309 | 71 | shell script |

## Server Software

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [Amazon Elastic Kubernetes Service EKS Auto Mode v1.1.0](Server%20Software/CIS-Amazon-Elastic-Kubernetes-Service-EKS-Auto-Mode-v1.1.0) | 34 | 0 | shell script (review only) |
| [Amazon Elastic Kubernetes Service EKS v2.1.0](Server%20Software/CIS-Amazon-Elastic-Kubernetes-Service-EKS-v2.1.0) | 47 | 2 | shell script |
| [Apache Cassandra 3.11 v1.1.0 archive](Server%20Software/CIS-Apache-Cassandra-3.11-v1.1.0-archive) | 19 | 0 | shell script (review only) |
| [Apache Cassandra 4.0 v1.0.0 archive](Server%20Software/CIS-Apache-Cassandra-4.0-v1.0.0-archive) | 20 | 0 | shell script (review only) |
| [Apache Cassandra 4.0 v1.1.0 archive](Server%20Software/CIS-Apache-Cassandra-4.0-v1.1.0-archive) | 20 | 0 | shell script (review only) |
| [Apache Cassandra 4.0 v1.3.1](Server%20Software/CIS-Apache-Cassandra-4.0-v1.3.1) | 20 | 0 | shell script (review only) |
| [Apache Cassandra 4.1 v1.0.0 archive](Server%20Software/CIS-Apache-Cassandra-4.1-v1.0.0-archive) | 20 | 0 | shell script (review only) |
| [Apache Cassandra 4.1 v1.2.1](Server%20Software/CIS-Apache-Cassandra-4.1-v1.2.1) | 20 | 0 | shell script (review only) |
| [Apache Cassandra 5.0 v1.1.1](Server%20Software/CIS-Apache-Cassandra-5.0-v1.1.1) | 20 | 0 | shell script (review only) |
| [Apache HTTP Server 2.2 v3.6.0 archive](Server%20Software/CIS-Apache-HTTP-Server-2.2-v3.6.0-archive) | 82 | 3 | shell script |
| [Apache HTTP Server 2.4 v2.3.0 archive](Server%20Software/CIS-Apache-HTTP-Server-2.4-v2.3.0-archive) | 87 | 2 | shell script |
| [Apache HTTP Server 2.4 v2.4.0 archive](Server%20Software/CIS-Apache-HTTP-Server-2.4-v2.4.0-archive) | 86 | 2 | shell script |
| [Apache HTTP Server 2.4 v2.4.1](Server%20Software/CIS-Apache-HTTP-Server-2.4-v2.4.1) | 86 | 2 | shell script |
| [Apache Tomcat 10 v1.1.0 archive](Server%20Software/CIS-Apache-Tomcat-10-v1.1.0-archive) | 62 | 0 | shell script (review only) |
| [Apache Tomcat 10.1 v1.0.0](Server%20Software/CIS-Apache-Tomcat-10.1-v1.0.0) | 61 | 0 | shell script (review only) |
| [Apache Tomcat 11 v1.1.0](Server%20Software/CIS-Apache-Tomcat-11-v1.1.0) | 59 | 0 | shell script (review only) |
| [Apache Tomcat 7 v1.0.0 archive](Server%20Software/CIS-Apache-Tomcat-7-v1.0.0-archive) | 62 | 0 | shell script (review only) |
| [Apache Tomcat 7 v1.1.0 archive](Server%20Software/CIS-Apache-Tomcat-7-v1.1.0-archive) | 61 | 0 | shell script (review only) |
| [Apache Tomcat 8 v1.0.0 archive](Server%20Software/CIS-Apache-Tomcat-8-v1.0.0-archive) | 61 | 0 | shell script (review only) |
| [Apache Tomcat 8 v1.1.0 archive](Server%20Software/CIS-Apache-Tomcat-8-v1.1.0-archive) | 63 | 0 | shell script (review only) |
| [Apache Tomcat 9 v1.1.0 archive](Server%20Software/CIS-Apache-Tomcat-9-v1.1.0-archive) | 62 | 0 | shell script (review only) |
| [Apache Tomcat 9 v1.2.1](Server%20Software/CIS-Apache-Tomcat-9-v1.2.1) | 62 | 0 | shell script (review only) |
| [Apache Tomcat v1.2.0](Server%20Software/CIS-Apache-Tomcat-v1.2.0) | 61 | 0 | shell script (review only) |
| [Azure Kubernetes Service AKS v2.1.0](Server%20Software/CIS-Azure-Kubernetes-Service-AKS-v2.1.0) | 50 | 5 | shell script |
| [Azure Kubernetes Service Automatic AKS Automatic v1.0.0](Server%20Software/CIS-Azure-Kubernetes-Service-Automatic-AKS-Automatic-v1.0.0) | 33 | 0 | shell script (review only) |
| [CockroachDB v25.x v1.0.1](Server%20Software/CIS-CockroachDB-v25.x-v1.0.1) | 31 | 0 | shell script (review only) |
| [Docker v1.7.0 archive](Server%20Software/CIS-Docker-v1.7.0-archive) | 117 | 6 | shell script |
| [Docker v1.7.1 archive](Server%20Software/CIS-Docker-v1.7.1-archive) | 117 | 9 | shell script |
| [Docker v1.8.0 archive](Server%20Software/CIS-Docker-v1.8.0-archive) | 118 | 6 | shell script |
| [Docker v1.9.0 archive](Server%20Software/CIS-Docker-v1.9.0-archive) | 117 | 6 | shell script |
| [Docker v1.9.1](Server%20Software/CIS-Docker-v1.9.1) | 117 | 6 | shell script |
| [Google Kubernetes Engine GKE Autopilot v2.1.0](Server%20Software/CIS-Google-Kubernetes-Engine-GKE-Autopilot-v2.1.0) | 29 | 0 | shell script (review only) |
| [Google Kubernetes Engine GKE v2.1.0](Server%20Software/CIS-Google-Kubernetes-Engine-GKE-v2.1.0) | 54 | 0 | shell script (review only) |
| [IBM DB2 10 v1.1.0 archive](Server%20Software/CIS-IBM-DB2-10-v1.1.0-archive) | 110 | 0 | SQL script (review only) |
| [IBM Db2 11 v1.2.0](Server%20Software/CIS-IBM-Db2-11-v1.2.0) | 214 | 2 | shell script |
| [IBM Db2 12.1 v1.0.0](Server%20Software/CIS-IBM-Db2-12.1-v1.0.0) | 214 | 2 | shell script |
| [IBM DB2 9 v3.0.1 archive](Server%20Software/CIS-IBM-DB2-9-v3.0.1-archive) | 121 | 0 | shell script (review only) |
| [IBM WebSphere Liberty v1.0.0](Server%20Software/CIS-IBM-WebSphere-Liberty-v1.0.0) | 113 | 0 | shell script (review only) |
| [ISC BIND DNS Server 9.11 v1.0.0 archive](Server%20Software/CIS-ISC-BIND-DNS-Server-9.11-v1.0.0-archive) | 50 | 4 | shell script |
| [ISC BIND DNS Server 9.9 v3.0.1 archive](Server%20Software/CIS-ISC-BIND-DNS-Server-9.9-v3.0.1-archive) | 35 | 1 | shell script |
| [Kubernetes v1.11 archive](Server%20Software/CIS-Kubernetes-v1.11-archive) | 134 | 2 | shell script |
| [Kubernetes v1.11.1 archive](Server%20Software/CIS-Kubernetes-v1.11.1-archive) | 134 | 2 | shell script |
| [Kubernetes v1.12.0 archive](Server%20Software/CIS-Kubernetes-v1.12.0-archive) | 131 | 2 | shell script |
| [Kubernetes v2.0.0 archive](Server%20Software/CIS-Kubernetes-v2.0.0-archive) | 131 | 2 | shell script |
| [Kubernetes v2.0.1 archive](Server%20Software/CIS-Kubernetes-v2.0.1-archive) | 131 | 2 | shell script |
| [Kubernetes v2.1.0](Server%20Software/CIS-Kubernetes-v2.1.0) | 134 | 3 | shell script |
| [MariaDB 10.11 v1.0.1](Server%20Software/CIS-MariaDB-10.11-v1.0.1) | 75 | 1 | shell script |
| [MariaDB 10.6 v1.1.1](Server%20Software/CIS-MariaDB-10.6-v1.1.1) | 74 | 1 | shell script |
| [MariaDB Enterprise Server 11.8 v1.0.0](Server%20Software/CIS-MariaDB-Enterprise-Server-11.8-v1.0.0) | 84 | 2 | shell script |
| [Microsoft Exchange Server 2010 v1.0.0 archive](Server%20Software/CIS-Microsoft-Exchange-Server-2010-v1.0.0-archive) | 49 | 0 | PowerShell script (review only) |
| [Microsoft Exchange Server 2010 v1.1.0 archive](Server%20Software/CIS-Microsoft-Exchange-Server-2010-v1.1.0-archive) | 50 | 0 | PowerShell script (review only) |
| [Microsoft Exchange Server 2013 v1.0.0 archive](Server%20Software/CIS-Microsoft-Exchange-Server-2013-v1.0.0-archive) | 50 | 0 | PowerShell script (review only) |
| [Microsoft Exchange Server 2013 v1.1.0 archive](Server%20Software/CIS-Microsoft-Exchange-Server-2013-v1.1.0-archive) | 50 | 0 | PowerShell script (review only) |
| [Microsoft Exchange Server 2016 v1.0.0](Server%20Software/CIS-Microsoft-Exchange-Server-2016-v1.0.0) | 50 | 0 | PowerShell script (review only) |
| [Microsoft Exchange Server 2019 v1.0.1](Server%20Software/CIS-Microsoft-Exchange-Server-2019-v1.0.1) | 55 | 0 | PowerShell script (review only) |
| [Microsoft IIS 10 v1.2.2](Server%20Software/CIS-Microsoft-IIS-10-v1.2.2) | 55 | 0 | PowerShell script (review only) |
| [Microsoft IIS 7 v1.8.0 archive](Server%20Software/CIS-Microsoft-IIS-7-v1.8.0-archive) | 54 | 0 | PowerShell script (review only) |
| [Microsoft IIS 8 v1.0.0 archive](Server%20Software/CIS-Microsoft-IIS-8-v1.0.0-archive) | 43 | 0 | PowerShell script (review only) |
| [Microsoft IIS 8 v1.1.0 archive](Server%20Software/CIS-Microsoft-IIS-8-v1.1.0-archive) | 43 | 0 | PowerShell script (review only) |
| [Microsoft IIS 8 v1.2.0 archive](Server%20Software/CIS-Microsoft-IIS-8-v1.2.0-archive) | 54 | 0 | PowerShell script (review only) |
| [Microsoft IIS 8 v1.3.0 archive](Server%20Software/CIS-Microsoft-IIS-8-v1.3.0-archive) | 54 | 0 | PowerShell script (review only) |
| [Microsoft IIS 8 v1.4.0 archive](Server%20Software/CIS-Microsoft-IIS-8-v1.4.0-archive) | 55 | 0 | PowerShell script (review only) |
| [Microsoft IIS 8 v1.5.0 archive](Server%20Software/CIS-Microsoft-IIS-8-v1.5.0-archive) | 55 | 0 | PowerShell script (review only) |
| [Microsoft SharePoint 2016 v1.1.0 archive](Server%20Software/CIS-Microsoft-SharePoint-2016-v1.1.0-archive) | 38 | 0 | PowerShell script (review only) |
| [Microsoft SharePoint 2019 v1.0.0 archive](Server%20Software/CIS-Microsoft-SharePoint-2019-v1.0.0-archive) | 37 | 0 | PowerShell script (review only) |
| [Microsoft SQL Server 2008 R2 v1.7.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2008-R2-v1.7.0-archive) | 39 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2012 Database Engine v1.0.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2012-Database-Engine-v1.0.0-archive) | 41 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2012 Database Engine v1.1.0](Server%20Software/CIS-Microsoft-SQL-Server-2012-Database-Engine-v1.1.0) | 28 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2012 v1.2.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2012-v1.2.0-archive) | 32 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2012 v1.5.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2012-v1.5.0-archive) | 42 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2012 v1.6.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2012-v1.6.0-archive) | 42 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2014 v1.0.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2014-v1.0.0-archive) | 30 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2014 v1.1.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2014-v1.1.0-archive) | 35 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2014 v1.4.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2014-v1.4.0-archive) | 42 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2014 v1.5.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2014-v1.5.0-archive) | 42 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2016 v1.4.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2016-v1.4.0-archive) | 45 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2017 v1.3.0 archive](Server%20Software/CIS-Microsoft-SQL-Server-2017-v1.3.0-archive) | 46 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2019 v1.6.1](Server%20Software/CIS-Microsoft-SQL-Server-2019-v1.6.1) | 47 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2022 v1.3.1](Server%20Software/CIS-Microsoft-SQL-Server-2022-v1.3.1) | 48 | 0 | SQL script (review only) |
| [Microsoft SQL Server 2025 v1.0.1](Server%20Software/CIS-Microsoft-SQL-Server-2025-v1.0.1) | 49 | 0 | SQL script (review only) |
| [MongoDB 3.2 v1.0.0 archive](Server%20Software/CIS-MongoDB-3.2-v1.0.0-archive) | 24 | 2 | shell script |
| [MongoDB 3.4 v1.0.0 archive](Server%20Software/CIS-MongoDB-3.4-v1.0.0-archive) | 23 | 2 | shell script |
| [MongoDB 3.6 v1.1.0 archive](Server%20Software/CIS-MongoDB-3.6-v1.1.0-archive) | 22 | 0 | shell script (review only) |
| [MongoDB 4 v1.0.0 archive](Server%20Software/CIS-MongoDB-4-v1.0.0-archive) | 23 | 0 | shell script (review only) |
| [MongoDB 5 v1.1.0 archive](Server%20Software/CIS-MongoDB-5-v1.1.0-archive) | 23 | 0 | shell script (review only) |
| [MongoDB 5 v1.2.0 archive](Server%20Software/CIS-MongoDB-5-v1.2.0-archive) | 23 | 0 | shell script (review only) |
| [MongoDB 6 v1.0.0 archive](Server%20Software/CIS-MongoDB-6-v1.0.0-archive) | 23 | 0 | shell script (review only) |
| [MongoDB 6 v1.1.0](Server%20Software/CIS-MongoDB-6-v1.1.0) | 23 | 0 | shell script (review only) |
| [MongoDB 7 v1.0.0 archive](Server%20Software/CIS-MongoDB-7-v1.0.0-archive) | 23 | 0 | shell script (review only) |
| [MongoDB 7 v1.2.0 archive](Server%20Software/CIS-MongoDB-7-v1.2.0-archive) | 23 | 0 | shell script (review only) |
| [MongoDB 7 v2.0.0](Server%20Software/CIS-MongoDB-7-v2.0.0) | 23 | 0 | shell script (review only) |
| [MongoDB 8 v1.0.0 archive](Server%20Software/CIS-MongoDB-8-v1.0.0-archive) | 23 | 0 | shell script (review only) |
| [MongoDB 8 v2.0.0](Server%20Software/CIS-MongoDB-8-v2.0.0) | 23 | 0 | shell script (review only) |
| [MongoDB v1.0.0 archive](Server%20Software/CIS-MongoDB-v1.0.0-archive) | 26 | 2 | shell script |
| [NGINX v3.1.0](Server%20Software/CIS-NGINX-v3.1.0) | 44 | 0 | shell script (review only) |
| [OceanBase Enterprise Edition V4 v1.0.0](Server%20Software/CIS-OceanBase-Enterprise-Edition-V4-v1.0.0) | 42 | 0 | shell script (review only) |
| [Oracle Cloud Infrastructure Container Engine for Kubernetes OKE v2.1.0](Server%20Software/CIS-Oracle-Cloud-Infrastructure-Container-Engine-for-Kubernetes-OKE-v2.1.0) | 43 | 0 | shell script (review only) |
| [Oracle Database 11g R2 v2.2.0 archive](Server%20Software/CIS-Oracle-Database-11g-R2-v2.2.0-archive) | 122 | 0 | SQL script (review only) |
| [Oracle Database 12c v3.0.0 archive](Server%20Software/CIS-Oracle-Database-12c-v3.0.0-archive) | 113 | 0 | SQL script (review only) |
| [Oracle Database 18c v1.1.0 archive](Server%20Software/CIS-Oracle-Database-18c-v1.1.0-archive) | 115 | 0 | SQL script (review only) |
| [Oracle Database 19c v2.0.0 archive](Server%20Software/CIS-Oracle-Database-19c-v2.0.0-archive) | 92 | 0 | SQL script (review only) |
| [Oracle Database 19c v2.0.1](Server%20Software/CIS-Oracle-Database-19c-v2.0.1) | 92 | 0 | SQL script (review only) |
| [Oracle Database 23ai v1.1.0](Server%20Software/CIS-Oracle-Database-23ai-v1.1.0) | 94 | 0 | SQL script (review only) |
| [Oracle Database 26ai v1.0.0](Server%20Software/CIS-Oracle-Database-26ai-v1.0.0) | 94 | 0 | SQL script (review only) |
| [Oracle Database Server 11 11g R2 v1.0.0 archive](Server%20Software/CIS-Oracle-Database-Server-11-11g-R2-v1.0.0-archive) | 159 | 0 | shell script (review only) |
| [Oracle MySQL Community Server 5.6 v2.0.0 archive](Server%20Software/CIS-Oracle-MySQL-Community-Server-5.6-v2.0.0-archive) | 71 | 1 | shell script |
| [Oracle MySQL Community Server 5.7 v2.0.0 archive](Server%20Software/CIS-Oracle-MySQL-Community-Server-5.7-v2.0.0-archive) | 76 | 1 | shell script |
| [Oracle MySQL Community Server 8.4 v1.1.0](Server%20Software/CIS-Oracle-MySQL-Community-Server-8.4-v1.1.0) | 79 | 1 | shell script |
| [Oracle MySQL Community Server 9.7 v1.0.0](Server%20Software/CIS-Oracle-MySQL-Community-Server-9.7-v1.0.0) | 82 | 1 | shell script |
| [Oracle MySQL Enterprise Edition 5.6 v2.0.0 archive](Server%20Software/CIS-Oracle-MySQL-Enterprise-Edition-5.6-v2.0.0-archive) | 78 | 1 | shell script |
| [Oracle MySQL Enterprise Edition 5.7 v2.0.0 archive](Server%20Software/CIS-Oracle-MySQL-Enterprise-Edition-5.7-v2.0.0-archive) | 81 | 1 | shell script |
| [Oracle MySQL Enterprise Edition 8.0 v1.5.0](Server%20Software/CIS-Oracle-MySQL-Enterprise-Edition-8.0-v1.5.0) | 88 | 1 | shell script |
| [Oracle MySQL Enterprise Edition 8.4 v1.1.0](Server%20Software/CIS-Oracle-MySQL-Enterprise-Edition-8.4-v1.1.0) | 86 | 1 | shell script |
| [Oracle MySQL Enterprise Edition 9.7 v1.0.0](Server%20Software/CIS-Oracle-MySQL-Enterprise-Edition-9.7-v1.0.0) | 91 | 1 | shell script |
| [PostgreSQL 10 v1.0.0 archive](Server%20Software/CIS-PostgreSQL-10-v1.0.0-archive) | 58 | 0 | shell script (review only) |
| [PostgreSQL 11 v1.0.0 archive](Server%20Software/CIS-PostgreSQL-11-v1.0.0-archive) | 58 | 0 | shell script (review only) |
| [PostgreSQL 12 v1.0.0 archive](Server%20Software/CIS-PostgreSQL-12-v1.0.0-archive) | 58 | 0 | shell script (review only) |
| [PostgreSQL 12 v1.1.0 archive](Server%20Software/CIS-PostgreSQL-12-v1.1.0-archive) | 56 | 0 | shell script (review only) |
| [PostgreSQL 13 v1.4.0](Server%20Software/CIS-PostgreSQL-13-v1.4.0) | 72 | 0 | shell script (review only) |
| [PostgreSQL 14 v1.3.0](Server%20Software/CIS-PostgreSQL-14-v1.3.0) | 72 | 0 | shell script (review only) |
| [PostgreSQL 15 v1.2.0](Server%20Software/CIS-PostgreSQL-15-v1.2.0) | 71 | 0 | shell script (review only) |
| [PostgreSQL 16 v1.1.0](Server%20Software/CIS-PostgreSQL-16-v1.1.0) | 71 | 0 | shell script (review only) |
| [PostgreSQL 17 v1.1.0](Server%20Software/CIS-PostgreSQL-17-v1.1.0) | 72 | 0 | shell script (review only) |
| [PostgreSQL 18 v1.0.1](Server%20Software/CIS-PostgreSQL-18-v1.0.1) | 72 | 0 | shell script (review only) |
| [PostgreSQL 9.5 v1.1.0 archive](Server%20Software/CIS-PostgreSQL-9.5-v1.1.0-archive) | 68 | 0 | shell script (review only) |
| [PostgreSQL 9.6 v1.0.0 archive](Server%20Software/CIS-PostgreSQL-9.6-v1.0.0-archive) | 57 | 0 | shell script (review only) |
| [Red Hat OpenShift Container Platform v1.6.0 archive](Server%20Software/CIS-Red-Hat-OpenShift-Container-Platform-v1.6.0-archive) | 118 | 0 | shell script (review only) |
| [Red Hat OpenShift Container Platform v1.7.0 archive](Server%20Software/CIS-Red-Hat-OpenShift-Container-Platform-v1.7.0-archive) | 118 | 0 | shell script (review only) |
| [Red Hat OpenShift Container Platform v1.8.0 archive](Server%20Software/CIS-Red-Hat-OpenShift-Container-Platform-v1.8.0-archive) | 115 | 0 | shell script (review only) |
| [Red Hat OpenShift Container Platform v1.9.0 archive](Server%20Software/CIS-Red-Hat-OpenShift-Container-Platform-v1.9.0-archive) | 115 | 0 | shell script (review only) |
| [Red Hat OpenShift Container Platform v2.0.0](Server%20Software/CIS-Red-Hat-OpenShift-Container-Platform-v2.0.0) | 115 | 0 | shell script (review only) |
| [Red Hat OpenShift Virtual Machine Extension v1.0.0](Server%20Software/CIS-Red-Hat-OpenShift-Virtual-Machine-Extension-v1.0.0) | 26 | 0 | shell script (review only) |
| [SingleStore 8 v1.0.0](Server%20Software/CIS-SingleStore-8-v1.0.0) | 33 | 0 | shell script (review only) |
| [Tencent TDSQL 10.3.22 v1.0.0](Server%20Software/CIS-Tencent-TDSQL-10.3.22-v1.0.0) | 106 | 6 | shell script |
| [VMware ESXi 5.1 v1.0.1 archive](Server%20Software/CIS-VMware-ESXi-5.1-v1.0.1-archive) | 94 | 0 | PowerShell script (review only) |
| [VMware ESXi 5.5 v1.2.0 archive](Server%20Software/CIS-VMware-ESXi-5.5-v1.2.0-archive) | 87 | 0 | PowerShell script (review only) |
| [VMware ESXi 6.5 v1.0.0 archive](Server%20Software/CIS-VMware-ESXi-6.5-v1.0.0-archive) | 92 | 0 | PowerShell script (review only) |
| [VMware ESXi 6.7 v1.2.0 archive](Server%20Software/CIS-VMware-ESXi-6.7-v1.2.0-archive) | 94 | 0 | PowerShell script (review only) |
| [VMware ESXi 6.7 v1.3.0 archive](Server%20Software/CIS-VMware-ESXi-6.7-v1.3.0-archive) | 94 | 0 | PowerShell script (review only) |
| [VMware ESXi 7.0 v1.4.0 archive](Server%20Software/CIS-VMware-ESXi-7.0-v1.4.0-archive) | 91 | 0 | PowerShell script (review only) |
| [VMware ESXi 7.0 v1.5.0 archive](Server%20Software/CIS-VMware-ESXi-7.0-v1.5.0-archive) | 90 | 0 | PowerShell script (review only) |
| [VMware ESXi 7.0 v1.6.0 archive](Server%20Software/CIS-VMware-ESXi-7.0-v1.6.0-archive) | 90 | 0 | PowerShell script (review only) |
| [VMware ESXi 7.0 v1.6.1](Server%20Software/CIS-VMware-ESXi-7.0-v1.6.1) | 90 | 0 | PowerShell script (review only) |
| [VMware ESXi 8.0 v1.3.0 archive](Server%20Software/CIS-VMware-ESXi-8.0-v1.3.0-archive) | 134 | 0 | PowerShell script (review only) |
| [VMware ESXi 8.0 v1.4.0 archive](Server%20Software/CIS-VMware-ESXi-8.0-v1.4.0-archive) | 134 | 0 | PowerShell script (review only) |
| [VMware ESXi 8.0 v1.4.1](Server%20Software/CIS-VMware-ESXi-8.0-v1.4.1) | 134 | 0 | PowerShell script (review only) |
| [VMware ESXi 9.0 v1.0.0](Server%20Software/CIS-VMware-ESXi-9.0-v1.0.0) | 134 | 0 | PowerShell script (review only) |
| [YugabyteDB v2.0.1](Server%20Software/CIS-YugabyteDB-v2.0.1) | 54 | 0 | shell script (review only) |

## Storage Devices

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [Everpure FlashArray Purity 6.9.x v1.0.1](Storage%20Devices/CIS-Everpure-FlashArray-Purity-6.9.x-v1.0.1) | 36 | 0 | remediation.md |
| [Everpure FlashBlade Purity 4.5.x v1.0.0](Storage%20Devices/CIS-Everpure-FlashBlade-Purity-4.5.x-v1.0.0) | 46 | 0 | remediation.md |

## Uncategorized

| Benchmark | Recommendations | Ready in scripts | Remediation |
| --- | --- | --- | --- |
| [MCP Server v1.0.0 archive](Uncategorized/CIS-MCP-Server-v1.0.0-archive) | 55 | 0 | shell script (review only) |
| [MCP Server v1.0.1](Uncategorized/CIS-MCP-Server-v1.0.1) | 55 | 0 | shell script (review only) |
| [OPNsense v1.0.0](Uncategorized/CIS-OPNsense-v1.0.0) | 29 | 0 | remediation.md |
