# Remediation steps - CIS IBM i V7R4M0 Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 4.1 User Profile (*USRPRF) Access Controls (*PUBLIC authority) (Automated)

Level: L1

To establish the recommended configuration, change any *USRPRF objects identified
in the audit to the default shipped and creation value *EXCLUDE to secure all user
profiles from malicious use.
GRTOBJAUT OBJ(\<xxxxxx\>) OBJTYPE(*USRPRF) USER(*PUBLIC) AUT(*EXCLUDE)
REPLACE(*YES)

## 4.2 User Profile (*USRPRF) Access Controls (Private authority) (Automated)

Level: L1

To establish the recommended configuration, change any *USRPRF
(SYSTEM_OBJECT NAME) objects identified in the audit to the default shipped and
creation value *EXCLUDE to secure all user profiles from malicious use.
RVKOBJAUT OBJ(\<xxxxxx\>) OBJTYPE(*USRPRF) USER(\<xxxxxx\>) AUT(*ALL)
• Note: Replace xxxxxx for OBJ(\<xxxxxx\>) with the SYSTEM_OBJECT_NAME from the
audit
• Replace xxxxxx for USER(\<xxxxxx\>) with the USER_NAME from the audit

## 4.3 User Profile (*USRPRF) Object Ownership (Automated)

Level: L1

To establish the recommended configuration, change the owner of all non-IBM supplied
*USRPRF objects to QSECOFR:
CHGOBJOWN OBJ(\<xxxxxx\>) OBJTYPE(*USRPRF) NEWOWN(QSECOFR)
CUROWNAUT(*REVOKE)

## 4.4 Administrative Special Authorities (Automated)

Level: L1

To establish the recommended configuration, lower all administrators to the special
authorities commensurate with their job roles.
CHGUSRPRF USRPRF(\<xxxxxx\>) SPCAUT(\<xxxxxx\>)
Change all non-administrative *USER class users and groups to SPCAUT = *NONE:
CHGUSRPRF USRPRF(\<xxxxxx\>) SPCAUT(*NONE)

## 4.5 User Profile Action Auditing (Automated)

Level: L1

To establish the recommended configuration, change the action auditing value of all
administrative special authority users to include *CMD action auditing:
CHGUSRAUD USRPRF(\<xxxxxx\>) AUDLVL(*CMD)

## 4.6 Default Passwords (Automated)

Level: L1

To establish the recommended configuration, change the password of all user profiles
with default passwords to a non-trivial password and set the password to expire.
CHGUSRPRF USRPRF(\<xxxxxx\>) PASSWORD(\<xxxxxx\>) PWDEXP(*YES)
Additionally, the command ANZDFTPWD ACTION (*DISABLE) should be added to a
job schedule entry to periodically scan for and *DISABLE any profiles with *DEFAULT
passwords, and system value QPWDRULES should contain the parameters
*ALLCRTCHG and *LMTPRFNAME to prevent the creation of profiles with *DEFAULT
passwords.

## 4.7 Inactive Profiles (Automated)

Level: L1

To establish the recommended configuration, remove/disable all inactive profiles
displayed.
CHGUSRPRF USRPRF(\<xxxxxx\>) STATUS(*DISABLED)
Optional (recommended) on a regular basis such as 30-90 days after inactive profiles
have been *DISABLED, they should be archived and removed.
DLTUSRPRF USRPRF(\<xxxxxx\>)
Note that when removing user profiles, there needs to be consideration of changing
ownership of the objects they own.

## 4.8 User Profile With Non-Expiring Passwords (Automated)

Level: L1

To establish the recommended configuration, change all interactive user profile
password expiration intervals to *SYSVAL.
Note: Service profiles may be set to a non-expiring password (*NOMAX) commensurate
with your organization policy.
CHGUSRPRF USRPRF(\<xxxxxx\>) PWDEXPITV(*SYSVAL)

## 4.9 User Profiles With Command Line Access (Automated)

Level: L1

To establish the recommended configuration, change all non-administrative application
users to command line capability to *YES:
CHGUSRPRF USRPRF(\<xxxxxx\>) LMTCPB(*YES)

## 4.10 IBM Supplied User Profiles (Automated)

Level: L1

• Change any IBM-Supplied user profile found in the audit that are different from
the defaults or values different from the list in the referenced table
https://www.ibm.com/docs/en/i/7.4?topic=sup-supplied-user-profiles
CHGUSRPRF USRPRF(\<xxxxxx\>) \<parameter\>(\<xxxxxx\>)
• Change any User Profile that is a group member of an IBM-Supplied user profile
found in the audit to remove the IBM-Supplied user profile from its Group
(GRPPRF) and/or Supplemental Group (SUPGRPPRF) parameters.
CHGUSRPRF USRPRF(\<xxxxxx\>) GRPPRF(\<xxxxxx\>) SUPGRPPRF(\<xxxxxx\>)
Note: Many of the IBM-supplied user profiles cannot be specified on CHGUSRPRF. If
there are IBM supplied user profiles that don't match the documented default values,
they can be reset using the Reset Profile Attributes (QSYRESPA) API.

## 4.11 Group Profiles With Passwords (Automated)

Level: L1

CHGUSRPRF USRPRF(\<xxxxxx\>) PASSWORD(*NONE)
Where USRPRF(\<xxxxxx\>) in the above example is the group profile/s from the above
audit.

## 4.12 Implement Multi-factor authentication (MFA) (Manual)

Level: L1

Evaluate 3rd party MFA solutions available from various vendors or develop an in-
house MFA solution.
Where USRPRF(\<xxxxxx\>) in the above example is the group profile/s from the above
audit.

## 5.1.1.1 Set Allow Restoration of Security-Sensitive Objects (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*ALWPTF:
QALWOBJRST
CHGSYSVAL SYSVAL(QALWOBJRST) VALUE('*ALWPTF')

## 5.1.1.2 Set Attention Program (Automated)

Level: L1

To establish the recommended configuration, set the following system value to *NONE:
QATNPGM
CHGSYSVAL SYSVAL(QATNPGM) VALUE('*NONE')

## 5.1.1.3 Set Auditing Control (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*NOQTEMP, *OBJAUD, *AUDLVL:
QAUDCTL
CHGSYSVAL SYSVAL(QAUDCTL) VALUE('*NOQTEMP *OBJAUD *AUDLVL')

## 5.1.1.4 Set Auditing End Action (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*NOTIFY:
QAUDENDACN
CHGSYSVAL SYSVAL(QAUDENDACN) VALUE('*NOTIFY')

## 5.1.1.5 Set Auditing Force Level (Automated)

Level: L1

To establish the recommended configuration, set the following system value to *SYS:
QAUDFRCLVL
CHGSYSVAL SYSVAL(QAUDFRCLVL) VALUE('*SYS')

## 5.1.1.6 Set Auditing Level (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*AUTFAIL, *CREATE, *DELETE, *OBJMGT, *PGMFAIL, *SAVRST, *SECURITY,
*SERVICE, *SYSMGT:
QAUDLVL
CHGSYSVAL SYSVAL(QAUDLVL) VALUE('*AUTFAIL *CREATE *DELETE *OBJMGT
*PGMFAIL *SAVRST *SECURITY *SERVICE *SYSMGT')

## 5.1.1.7 Set Security Auditing Level Extensions (Automated)

Level: L1

CHGSYSVAL SYSVAL(QAUDLVL2) VALUE(*NONE)

## 5.1.1.8 Set Automatic Device Configuration (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "0"
(OFF):
QAUTOCFG
CHGSYSVAL SYSVAL(QAUTOCFG) VALUE('0')

## 5.1.1.9 Set Automatic Remote Controller Configuration (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "0"
(OFF):
QAUTORMT
CHGSYSVAL SYSVAL(QAUTORMT) VALUE('0')

## 5.1.1.10 Set Automatic Virtual Device Creation (Automated)

Level: L1

To establish the recommended configuration, set the following system value to 32500 or
less to specify an adequate number of devices to support the business:
QAUTOVRT
CHGSYSVAL SYSVAL(QAUTOVRT) VALUE(\<XXXXXX\>)

## 5.1.1.11 Set Create Authority (Automated)

Level: L1

To establish the recommended configuration, set the following system value to *USE:
QCRTAUT
CHGSYSVAL SYSVAL(QCRTAUT) VALUE('*USE')

## 5.1.1.12 Set Disconnect-Job Interval (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "30"
(Times out disconnected jobs after 30 minutes):
QDSCJOBITV
CHGSYSVAL SYSVAL(QDSCJOBITV) VALUE('30')

## 5.1.1.13 Set Display User Sign-on Information (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "1" (ON):
QDSPSGNINF
CHGSYSVAL SYSVAL(QDSPSGNINF) VALUE('1')

## 5.1.1.14 Set Force Conversion On Restore (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "3":
QFRCCVNRST
CHGSYSVAL SYSVAL(QFRCCVNRST) VALUE('3')

## 5.1.1.15 Set Inactivity Time-out Interval (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "30"
(The system times out inactive jobs after 30 minutes of inactivity):
QINACTITV
CHGSYSVAL SYSVAL(QINACTITV) VALUE('30')

## 5.1.1.16 Set Inactivity Message Queue (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*DSCJOB:
QINACTMSGQ
CHGSYSVAL SYSVAL(QINACTMSGQ) VALUE('*DSCJOB')

## 5.1.1.17 Set Limit Device Sessions (Automated)

Level: L1

To establish the recommended configuration, set the following system value to any
value between 1 and 9:
QLMTDEVSSN
CHGSYSVAL SYSVAL(QLMTDEVSSN) VALUE(\<x\>)

## 5.1.1.18 Set Limit Security Officer Access to Workstations (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "0":
QLMTSECOFR
CHGSYSVAL SYSVAL(QLMTSECOFR) VALUE('0')

## 5.1.1.19 Set Maximum Sign-on Action (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "2":
QMAXSGNACN
CHGSYSVAL SYSVAL(QMAXSGNACN) VALUE('2')

## 5.1.1.20 Set Maximum Sign-on Attempts (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "5":
QMAXSIGN
CHGSYSVAL SYSVAL(QMAXSIGN) VALUE('5')

## 5.1.1.21 Set Block Password Change (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "24":
QPWDCHGBLK
CHGSYSVAL SYSVAL(QPWDCHGBLK) VALUE('24')

## 5.1.1.22 Set Password Expiration Interval (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "45":
QPWDEXPITV
CHGSYSVAL SYSVAL(QPWDEXPITV) VALUE('45')

## 5.1.1.23 Set Password Expiration Warning (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "7":
QPWDEXPWRN
CHGSYSVAL SYSVAL(QPWDEXPWRN) VALUE('7')

## 5.1.1.24 Set Password Level (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "3":
QPWDLVL
CHGSYSVAL SYSVAL(QPWDLVL) VALUE(3)

## 5.1.1.25 Set Required Difference in Passwords (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "2":
QPWDRQDDIF
CHGSYSVAL SYSVAL(QPWDRQDDIF) VALUE('2')

## 5.1.1.26 Set Password Rules (Automated)

Level: L1

• CALL QCMD
• CHGSYSVAL SYSVAL(QPWDRULES) VALUE('*ALLCRTCHG *DGTLMTAJC
*DGTLMTFST *DGTLMTLST *LMTPRFNAME *MAXLEN10 *MINLEN8 *REQANY3
*SPCCHRLMTAJC *SPCCHRLMTFST *SPCCHRLMTLST')

## 5.1.1.27 Set Retain Server Security (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "1":
QRETSVRSEC
CHGSYSVAL SYSVAL(QRETSVRSEC) VALUE('1')

## 5.1.1.28 Set Remote IPL (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "0":
QRMTIPL
CHGSYSVAL SYSVAL(QRMTIPL) VALUE('0')

## 5.1.1.29 Set Remote Sign-on Value (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*VERIFY:
QRMTSIGN
CHGSYSVAL SYSVAL(QRMTSIGN) VALUE('*VERIFY')

## 5.1.1.30 Set Remote Service Attribute (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "0":
QRMTSRVATR
CHGSYSVAL SYSVAL(QRMTSRVATR) VALUE('0')

## 5.1.1.31 Set Scan File System (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*ROOTOPNUD:
QSCANFS
CHGSYSVAL SYSVAL(QSCANFS) VALUE('*ROOTOPNUD')

## 5.1.1.32 Set Scan File System Control (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*ERRFAIL and *NOWRTUPG:
QSCANFSCTL
CHGSYSVAL SYSVAL(QSCANFSCTL) VALUE('*ERRFAIL *NOWRTUPG')

## 5.1.1.33 Set System Security Level (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "40":
QSECURITY
CHGSYSVAL SYSVAL(QSECURITY) VALUE('40')

## 5.1.1.34 Set Shared Memory Control (Automated)

Level: L1

To establish the recommended configuration, set the following value to "1":
QSHRMEMCTL
CHGSYSVAL SYSVAL(QSHRMEMCTL) VALUE('1')

## 5.1.1.35 Set Secure Sockets Layer Cipher Specification List (Automated)

Level: L1

Specify the following cipher suites that are supported by System:
• CALL QCMD
• CHGSYSVAL SYSVAL(QSSLCSL) VALUE('*AES_128_GCM_SHA256
*AES_256_GCM_SHA384 *CHACHA20_POLY1305_SHA256
*ECDHE_ECDSA_AES_128_GCM_SHA256
*ECDHE_ECDSA_AES_256_GCM_SHA384 *ECDHE_RSA_AES_128_GCM_SHA256
*ECDHE_RSA_AES_256_GCM_SHA384
*ECDHE_ECDSA_CHACHA20_POLY1305_SHA256
*ECDHE_RSA_CHACHA20_POLY1305_SHA256')

## 5.1.1.36 Set Secure Sockets Layer Cipher Control (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*OPSYS:
QSSLCSLCTL
CHGSYSVAL SYSVAL(QSSLCSLCTL) VALUE('*OPSYS')

## 5.1.1.37 Set Secure Socket Layer Security Protocols (Automated)

Level: L1

To establish the recommended configuration, set the following system value to
*OPSYS:
QSSLPCL
CHGSYSVAL QSSLPCL VALUE('*OPSYS')

## 5.1.1.38 Set System Library List (Automated)

Level: L1

To establish the recommended configuration, set the *PUBLIC authority to *USE to all
libraries in the System part of the library list QSYSLIBL that grant an authority greater
than *USE:
GRTOBJAUT OBJ(\<xxxxxx\>) OBJTYPE(*LIB) USER(*PUBLIC) AUT(*USE)
REPLACE(*YES)

## 5.1.1.39 Set Use Adopted Authority (Automated)

Level: L1

To establish the recommended configuration, enter a name for the authorization list for
the following system value:
QUSEADPAUT
• CRTAUTL AUTL(QUSEADPAUT) AUT(*EXCLUDE)
• CHGOBJOWN OBJ(QUSEADPAUT) OBJTYPE(*AUTL) NEWOWN(QSYS)
• CHGSYSVAL SYSVAL(QUSEADPAUT) VALUE(QUSEADPAUT)

## 5.1.1.40 Set Verify Object On Restore (Automated)

Level: L1

To establish the recommended configuration, set the following system value to "3":
QVFYOBJRST
CHGSYSVAL SYSVAL(QVFYOBJRST) VALUE('3')

## 5.1.2.1 Set Allow Restoration of Security-Sensitive Objects (Automated)

Level: L2

To establish the recommended configuration, set the following system value to *NONE:
QALWOBJRST
CHGSYSVAL SYSVAL(QALWOBJRST) VALUE('*NONE')

## 5.1.2.2 Set Allow User Domain Objects in These Libraries (Automated)

Level: L2

To establish the recommended configuration, set the following system value to QTEMP:
QALWUSRDMN
CHGSYSVAL SYSVAL(QALWUSRDMN) VALUE('QTEMP')

## 5.1.2.3 Set Auditing Control (Automated)

Level: L2

To establish the recommended configuration, set the following system value to
*OBJAUD, *AUDLVL :
QAUDCTL
CHGSYSVAL SYSVAL(QAUDCTL) VALUE('*OBJAUD *AUDLVL')

## 5.1.2.4 Set Auditing End Action (Automated)

Level: L2

To establish the recommended configuration, set the following system value to
*PWRDWNSYS:
QAUDENDACN
CHGSYSVAL SYSVAL(QAUDENDACN) VALUE('*PWRDWNSYS')

## 5.1.2.5 Set Auditing Force Level (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "1":
QAUDFRCLVL
CHGSYSVAL SYSVAL(QAUDFRCLVL) VALUE(1)

## 5.1.2.6 Set Automatic Virtual Device Creation (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "0":
QAUTOVRT
CHGSYSVAL SYSVAL(QAUTOVRT) VALUE(0)

## 5.1.2.7 Set Create Authority (Automated)

Level: L2

To establish the recommended configuration, set the following system value to
*EXCLUDE:
QCRTAUT
CHGSYSVAL SYSVAL(QCRTAUT) VALUE('*EXCLUDE')

## 5.1.2.8 Set Create Object Audit Level (Automated)

Level: L2

To establish the recommended configuration, set the following system value to *ALL:
QCRTOBJAUD
CHGSYSVAL SYSVAL(QCRTOBJAUD) VALUE('*ALL')

## 5.1.2.9 Set Disconnect-Job Interval (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "15"
(Times out disconnected jobs after 15 minutes):
QDSCJOBITV
CHGSYSVAL SYSVAL(QDSCJOBITV) VALUE('15')

## 5.1.2.10 Set Force Conversion On Restore (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "7":
QFRCCVNRST
CHGSYSVAL SYSVAL(QFRCCVNRST) VALUE('7')

## 5.1.2.11 Set Inactivity Time-out Interval (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "15"
(The system times out inactive jobs after 15 minutes of inactivity):
QINACTITV
CHGSYSVAL SYSVAL(QINACTITV) VALUE('15')

## 5.1.2.12 Set Inactivity Message Queue (Automated)

Level: L2

To establish the recommended configuration, set the following system value to
*ENDJOB:
QINACTMSGQ
CHGSYSVAL SYSVAL(QINACTMSGQ) VALUE('*ENDJOB')

## 5.1.2.13 Set Limit Device Sessions (Automated)

Level: L2

To establish the recommended configuration, set the following system value to '1':
QLMTDEVSSN
CHGSYSVAL SYSVAL(QLMTDEVSSN) VALUE('1')

## 5.1.2.14 Set Limit Security Officer Access to Workstations (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "1":
QLMTSECOFR
CHGSYSVAL SYSVAL(QLMTSECOFR) VALUE('1')

## 5.1.2.15 Set Maximum Sign-on Action (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "3":
QMAXSGNACN
CHGSYSVAL SYSVAL(QMAXSGNACN) VALUE('3')

## 5.1.2.16 Set Maximum Sign-on Attempts (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "3":
QMAXSIGN
CHGSYSVAL SYSVAL(QMAXSIGN) VALUE('3')

## 5.1.2.17 Set Block Password Change (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "99":
QPWDCHGBLK
CHGSYSVAL SYSVAL(QPWDCHGBLK) VALUE('99')

## 5.1.2.18 Set Password Expiration Interval (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "365":
QPWDEXPITV
CHGSYSVAL SYSVAL(QPWDEXPITV) VALUE('365')

## 5.1.2.19 Set Required Difference in Passwords (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "1":
QPWDRQDDIF
CHGSYSVAL SYSVAL(QPWDRQDDIF) VALUE('1')

## 5.1.2.20 Set Password Rules (Automated)

Level: L2

• CALL QCMD
• CHGSYSVAL SYSVAL(QPWDRULES) VALUE('*ALLCRTCHG *LMTPRFNAME
*MAXLEN128 *MINLEN14 *REQANY3')

## 5.1.2.21 Set Password Validation Program (Automated)

Level: L2

To establish the recommended configuration, create a password validation program and
set the following system value to either a value of the name of your program and library
or *REGFAC:
QPWDVLDPGM
CHGSYSVAL SYSVAL(QPWDVLDPGM) VALUE(\<pgmxxx libxxx\>)
Note that if using a value of *REGFAC, you must also register the program to the
QIBM_QSY_VLD_PASSWRD exit point, format VLDP0200.
ADDEXITPGM EXITPNT(QIBM_QSY_VLD_PASSWRD) FORMAT(VLDP0200)
PGMNBR(*HIGH) PGM(\<libxxx/pgmxxx\>)
See the References for additional information.

## 5.1.2.22 Set Retain Server Security (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "0":
QRETSVRSEC
CHGSYSVAL SYSVAL(QRETSVRSEC) VALUE('0')

## 5.1.2.23 Set Remote Sign-on Value (Automated)

Level: L2

To establish the recommended configuration, set the following system value to
*FRCSIGNON:
QRMTSIGN
CHGSYSVAL SYSVAL(QRMTSIGN) VALUE('*FRCSIGNON')

## 5.1.2.24 Set System Security Level (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "50":
QSECURITY
CHGSYSVAL SYSVAL(QSECURITY) VALUE('50')

## 5.1.2.25 Set Shared Memory Control (Automated)

Level: L2

To establish the recommended configuration, set the following value to "0":
QSHRMEMCTL
CHGSYSVAL SYSVAL(QSHRMEMCTL) VALUE('0')

## 5.1.2.26 Set Verify Object On Restore (Automated)

Level: L2

To establish the recommended configuration, set the following system value to "5":
QVFYOBJRST
CHGSYSVAL SYSVAL(QVFYOBJRST) VALUE('5')

## 5.2.1 Network Attribute JOBACN (Network Job Action) (Automated)

Level: L1

To establish the recommended configuration, change the Network Attribute JOBACN to
*REJECT:
CHGNETA JOBACN(*REJECT)

## 5.2.2 DDM Remote Configuration List (SNA) Attributes (Automated)

Level: L1

To establish the recommended configuration, change all Remote Location Secure Loc
parameters to *VFYENCPWD.
WRKCFGL CFGL(QAPPNRMT)
Select 2 to change the QAPPNRMT Configuration List
Change all Secure Loc parameters to *VFYENCPWD

## 5.2.3 DDM TCP/IP Attributes (Automated)

Level: L1

CHGDDMTCPA AUTOSTART(*YES) PWDRQD(*USRENCPWD) ENCALG(*AES)

## 5.2.4 DDM TCP/IP Attributes (Automated)

Level: L2

CHGDDMTCPA AUTOSTART(*YES) PWDRQD(*ENCUSRPWD) ENCALG(*AES)

## 5.2.5 NFS Shares (Automated)

Level: L1

To change existing exports that allow anonymous access you can either modify the
/etc/exports file or use the CHGNFSEXP command. Specify the ANON=-1 option and
any additional required options.
Example:
CHGNFSEXP '-O XX,ANON=-1' '/xxxxxx'
A sample entry in /etc/exports might look like: /home/data -anon=-1.

## 5.2.6 NFS Shares (Automated)

Level: L2

To change existing exports to require NFSv4 and RPCSEC_GSS authentication with
Kerberos you can either modify the /etc/exports file or use the CHGNFSEXP command.
Specify VERS=4 and SEC=KRB5 and any additional required options.
Example:
CHGNFSEXP '-O XX,VERS=4,SEC=KRB5' '/xxxxxx'
A sample entry in /etc/exports might look like: /home/data -vers=4,sec=krb5.

## 5.2.7 Exit Points (Automated)

Level: L1

Write or purchase user exit programs and register to associated exit points using the
WRKREGINF and ADDEXITPGM commands.

## 5.2.8 Function Usage (Automated)

Level: L1

Set all functions in the audit procedure to a default usage of DENIED and authorize
specific administrative users/groups in accordance with the Principle of Least Privilege
(PoLP) using the CHGFCNUSG command as in the following example.
CHGFCNUSG FCNID(QIBM_XXXXXX_XXXXXX) DEFAULT(*DENIED).

## 5.2.9 Intrusion Detection (Manual)

Level: L1

To establish the recommended configuration, review Intrusion Detection in the IBM i
Knowledge Center and Configure Intrusion Detection per your specific requirements.

## 5.2.10 Telnet Protocol (Automated)

Level: L1

To establish the recommended configuration, change telnet to use SSL only:
CHGTELNA ALWSSL(*ONLY)

## 5.2.11 FTP Protocol (Automated)

Level: L1

To establish the recommended configuration, change FTP to use SSL only:
CHGFTPA ALWSSL(*ONLY)

## 5.2.12 SMTP Mail Relay (Manual)

Level: L1

To establish the recommended configuration, disable mail relay for SMTP:
CHGSMTPA ALWRLY(*NONE) ALWAUTH(*NONE)

## 5.2.13 SNMP Access (Manual)

Level: L1

To establish the recommended configuration, change SNMP to use *V3ONLY only:
CHGSNMPA ALWSNMPV3(*V3ONLY)

## 5.3.1 IBM i NetServer Guest Profile (Automated)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA GUESTPRF(*NONE)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 5.3.2 IBM i NetServer LANMAN Password Hash (Automated)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA LANMANOPT(*NO)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 5.3.3 IBM i SMB Signing (Automated)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA MSGAUT(*REQUIRED)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 5.3.4 IBM i SMBv2 Server (Automated)

Level: L1

To allow SMB2 and SMB3 only, set the flags to a value of 100.
• CALL QZLSMAINT PARM('40' '3')
• CALL QZLSMAINT PARM('40' '1' '0X100')

## 5.3.5 IBM i NetServer Shares (Automated)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type GO NETS
• Select option 4 to remove the root (/) file share if detected

## 5.3.6 NetServer Browse Interval (Automated)

Level: L2

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA BROWSEITV(*NONE)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 5.3.7 Malware Defenses (Manual)

Level: L1

Evaluate Scanning Options and 3rd party anti-virus products to adequately protect your
system. See information on NetServer Shares for more information. Additionally, review
information on system values QSCANFS and QSCANFSCTL

## 5.4.1 Configuring SSH – server protocol 2 (Automated)

Level: L1

EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file and explicitly
define the SSH2 protocol:
• Replace:
#Protocol 2,1
• With:
Protocol 2
Re-cycle the sshd daemon to pick up the configuration changes:

## 5.4.2 Configuring SSH – banner configuration (Automated)

Level: L1

• Create an SSH banner file:
• EDTF '/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/ssh_banner'
• Enter appropriate text and save the file.
• NOTE: The content of the banner file can reflect any internal acceptable usage policy
standards
• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file and customize
the Banner parameter
• Replace:
#Banner /some/path
• With:
Banner /QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/ssh_banner
• Re-cycle the sshd daemon to pick up the configuration changes:

## 5.4.3 Configuring SSH – disallow host based authentication (Automated)

Level: L1

•EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file to ensure that
host based authentication is disallowed:
•Replace:
#HostbasedAuthentication no
•With:
HostbasedAuthentication no
•Re-cycle the sshd daemon to pick up the configuration changes:

## 5.4.4 Configuring SSH – set privilege separation (Automated)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file to ensure that
privilege separation is enabled:
• Replace:
UsePrivilegeSeparation no
• With:
UsePrivilegeSeparation yes
• Re-cycle the sshd daemon to pick up the configuration changes:
Note: In IBM i OpenSSH 6.9p1, UsePrivilegeSeparation is explicitly set to "no". Once
upgrading to 8.0p1, UsePrivilegeSeparation is deprecated. There is a warning message
generated when the sshd server is started when the option exists in sshd_config. To
disable the warning, you can comment out or remove the line containing
UsePrivilegeSeparation from the sshd_config file.

## 5.4.5 Configuring SSH – set MaxAuthTries to 4 or Less (Automated)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file:
• Replace:
#MaxAuthTries 4
• With:
MaxAuthTries 4
• Re-cycle the sshd daemon to pick up the configuration changes:

## 5.4.6 Configuring SSH – set Idle Timeout Interval for User Login Profile Applicability: (Automated)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file:
• Replace:
#ClientAliveCountMax 0
#ClientAliveInterval 300
• With:
ClientAliveCountMax 0
ClientAliveInterval 300
• Re-cycle the sshd daemon to pick up the configuration changes:

## 5.4.7 Configuring SSH – restrict Cipher list (Automated)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd’_config file:
• Insert:
Ciphers aes256-ctr,aes192-ctr,aes128-ctr
• Re-cycle the sshd daemon to pick up the configuration changes:

## 5.4.8 Configuring SSH – Limit Access Via SSH (Automated)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd’_config file:
• Set one of the following:
AllowUsers \<userlist\>
AllowGroups \<grouplist\>
DenyUsers \<userlist\>
DenyGroups \<grouplist\>
• Re-cycle the sshd daemon to pick up the configuration changes:

## 5.5.1 IBM i Patch Management (Automated)

Level: L1

Download and apply the current PTF group levels.

## 5.6.1 System Service Tools Password Expiration Interval (Manual)

Level: L1

1. Access service tools using SST. On a command line, type STRSST and press
Enter.
2. Select option 8 (Work with service tools user IDs and Devices)
3. Select option 5 (Work with service tools security options)
4. Change the value for the Password expiration interval in days to 365.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 5.6.2 System Service Tools Changing the maximum failed sign-on attempts (Manual)

Level: L1

1. Access service tools using SST. On a command line, type STRSST and press
Enter.
2. Select option 8 (Work with service tools user IDs and Devices)
3. Select option 5 (Work with service tools security options)
4. Change the value for the Maximum sign-on attempts allowed to 5.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 5.6.3 System Service Tools Changing the duplicate password control (Manual)

Level: L1

1. Access service tools using SST. On a command line, type STRSST and press
Enter.
2. Select option 8 (Work with service tools user IDs and Devices)
3. Select option 5 (Work with service tools security options)
4. Change the value for the Duplicate password control to 18.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 5.6.4 System Service Tools Password Level (Automated)

Level: L1

To change the service tools password level.
CHGSSTSECA REQUSRID(\<xxxxxx\>) REQPWD(\<xxxxxx\>) SSTPWDLVL(2)

## 5.6.5 System Service Tools Allow New Digital Certificates (Automated)

Level: L1

1. Access service tools using SST. On a command line, type STRSST and press
Enter.
2. Enter a security officer service tools user ID and password on the DST Sign-On
display.
3. Select option 7 (Work with system security).
4. Change the value for Allow new digital certificates to 0.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 5.6.6 System Service Tools IDs and Privileges (Automated)

Level: L1

Disable/Remove default and inactive IDs and ensure that each ID has the required
privileges.
Ensure that each unique SST ID has privileges commensurate with the Principle of
Least Privilege for each unique job role.

## 5.6.7 System Service Tools locking security-related system values (Automated)

Level: L1

To lock System Security Values.
CHGSSTSECA REQUSRID(\<xxxxxx\>) REQPWD(\<xxxxxx\>) SECSYSVAL(*NO)

## 5.6.8 System Service Tools Password Rules (Automated)

Level: L1

To establish the recommended configuration, set SST Password Rules with the
following command:
CHGSSTSECA PWDRULES(*YES 24 14 128 *YES *NO *NO *NO 1 *NOMAX *NO *NO
*NO *NONE *NOMAX *NO *NO *NO *NONE *NONE *NOMAX *NO *NO *NO)

## 6.1 QSECOFR Profile Shall Be *DISABLED (Automated)

Level: L1

CHGUSRPRF USRPRF(QSECOFR) STATUS(*DISABLED)

## 6.2 QSECOFR Shall Not be Configured as a Group Profile (Automated)

Level: L1

Change any QSECOFR group members to another user created group with appropriate
privileges (special authorities) commensurate with your job roles and the Principle of
Least Privilege (PoLP).
• CHGUSRPRF USRPRF(\<XXXXXX\>) GRPPRF(\<XXXXXX\>)
