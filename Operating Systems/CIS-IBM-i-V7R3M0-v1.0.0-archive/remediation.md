# Remediation steps - CIS IBM i V7R3M0 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 3.1 User Profile (*USRPRF) Access Controls (*PUBLIC authority) (Scored)

Level: L1

To establish the recommended configuration, change any *USRPRF objects identified in the
audit to the default shipped and creation value *EXCLUDE to secure all user profiles from
malicious use.
GRTOBJAUT OBJ(\<xxxxxx\>) OBJTYPE(*USRPRF) USER(*PUBLIC) AUT(*EXCLUDE)
REPLACE(*YES)

## 3.2 User Profile (*USRPRF) Access Controls (Private authority) (Scored)

Level: L1

To establish the recommended configuration, change any *USRPRF (SYSTEM_OBJECT
NAME) objects identified in the audit to the default shipped and creation value *EXCLUDE
to secure all user profiles from malicious use.
RVKOBJAUT OBJ(\<xxxxxx\>) OBJTYPE(*USRPRF) USER(\<xxxxxx\>) AUT(*ALL)
• Note: Replace xxxxxx for OBJ(\<xxxxxx\>) with the SYSTEM_OBJECT_NAME from the audit
• Replace xxxxxx for USER(\<xxxxxx\>) with the USER_NAME from the audit

## 3.3 User Profile (*USRPRF) Object Ownership (Scored)

Level: L1

To establish the recommended configuration, change the owner of all non-IBM supplied
*USRPRF objects to QSECOFR:
CHGOBJOWN OBJ() OBJTYPE(*USRPRF) NEWOWN(QSECOFR) CUROWNAUT(*REVOKE)

## 3.4 Administrative Special Authorities (Unscored)

Level: L1

To establish the recommended configuration, lower all administrators to the special
authorities commensurate with their job roles.
CHGUSRPRF USRPRF(\<xxxxxx\>) SPCAUT(\<xxxxxx\>)
Change all non-administrative *USER class users and groups to SPCAUT = *NONE:
CHGUSRPRF USRPRF(\<xxxxxx\>) SPCAUT(*NONE)

## 3.5 User Profile Action Auditing (Scored)

Level: L1

To establish the recommended configuration, change the action auditing value of all
administrative special authority users to include *CMD action auditing:
CHGUSRAUD USRPRF(\<xxxxxx\>) AUDLVL(*CMD)

## 3.6 Default Passwords (Scored)

Level: L1

To establish the recommended configuration, change the password of all user profiles with
default passwords to a non-trivial password and set the password to expire.
CHGUSRPRF USRPRF(\<xxxxxx\>) PASSWORD(\<xxxxxx\>) PWDEXP(*YES)
Additionally, the command ANZDFTPWD ACTION (*DISABLE) should be added to a job
schedule entry to periodically scan for and *DISABLE any profiles with *DEFAULT
passwords, and system value QPWDRULES should contain the parameters *ALLCRTCHG
and *LMTPRFNAME to prevent the creation of profiles with *DEFAULT passwords.

## 3.7 Inactive Profiles (Scored)

Level: L1

To establish the recommended configuration, remove/disable all inactive profiles
displayed.
CHGUSRPRF USRPRF(\<xxxxxx\>) STATUS(*DISABLED)
Optional (recommended) on a regular basis such as 30-90 days after inactive profiles have
been *DISABLED, they should be archived and removed.
DLTUSRPRF USRPRF(\<xxxxxx\>)
Note that when removing user profiles, there needs to be consideration of changing
ownership of the objects they own.

## 3.8 User Profile With Non-Expiring Passwords (Unscored)

Level: L1

To establish the recommended configuration, change all interactive user profile password
expiration intervals to *SYSVAL and ensure that your system value for QPWDEXPITV is set
to 90 days or less or a value commensurate with your policy:
CHGUSRPRF USRPRF(\<xxxxxx\>) PWDEXPITV(*SYSVAL)

## 3.9 User Profiles With Command Line Access (Unscored)

Level: L1

To establish the recommended configuration, change all non-administrative application
users to command line capability to *YES:
CHGUSRPRF USRPRF(\<xxxxxx\>) LMTCPB(*YES)

## 3.10 IBM Supplied User Profiles (Unscored)

Level: L1

• Change any IBM-Supplied user profile found in the audit that are different from the
defaults or values different from the list in the referenced table
https://www.ibm.com/support/knowledgecenter/en/ssw_ibm_i_73/rzarl/rzarlibm
sppl.htm
CHGUSRPRF USRPRF(\<xxxxxx\>) \<parameter\>(\<xxxxxx\>)
• Change any User Profile that is a group member of an IBM-Supplied user profile
found in the audit to remove the IBM-Supplied user profile from its Group (GRPPRF)
and/or Supplemental Group (SUPGRPPRF) paramaters.
CHGUSRPRF USRPRF(\<xxxxxx\>) GRPPRF(\<xxxxxx\>) SUPGRPPRF(\<xxxxxx\>)

## 3.11 Group Profiles With Passwords (Scored)

Level: L1

CHGUSRPRF USRPRF(\<xxxxxx\>) PASSWORD(*NONE)
Where USRPRF(\<xxxxxx\>) in the above example is the group profile/s from the above audit.

## 4.1.1.1 Allow Restoration of Security-Sensitive Objects (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *ALWPTF:
QALWOBJRST
CHGSYSVAL SYSVAL(QALWOBJRST) VALUE('*ALWPTF')

## 4.1.1.2 Set Attention Program (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *NONE:
QATNPGM
CHGSYSVAL SYSVAL(QATNPGM) VALUE('*NONE')

## 4.1.1.3 Set Auditing Control (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *NOQTEMP,
*OBJAUD, *AUDLVL:
QAUDCTL
CHGSYSVAL SYSVAL(QAUDCTL) VALUE('*NOQTEMP *OBJAUD *AUDLVL')

## 4.1.1.4 Set Auditing End Action (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *NOTIFY:
QAUDENDACN
CHGSYSVAL SYSVAL(QAUDENDACN) VALUE('*NOTIFY')

## 4.1.1.5 Set Auditing Force Level (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *SYS:
QAUDFRCLVL
CHGSYSVAL SYSVAL(QAUDFRCLVL) VALUE('*SYS')

## 4.1.1.6 Set Auditing Level (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *AUTFAIL,
*CREATE, *DELETE, *OBJMGT, *PGMFAIL, *SAVRST, *SECURITY, *SERVICE, *SYSMGT:
QAUDLVL
CHGSYSVAL SYSVAL(QAUDLVL) VALUE('*AUTFAIL *CREATE *DELETE *OBJMGT
*PGMFAIL *SAVRST *SECURITY *SERVICE *SYSMGT')

## 4.1.1.7 Set Security Auditing Level Extensions (Scored)

Level: L1

CHGSYSVAL SYSVAL(QAUDLVL2) VALUE(*NONE)

## 4.1.1.8 Set Automatic Device Configuration (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "0" (OFF):
QAUTOCFG
CHGSYSVAL SYSVAL(QAUTOCFG) VALUE('0')

## 4.1.1.9 Set Automatic Remote Controller Configuration (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "0" (OFF):
QAUTORMT
CHGSYSVAL SYSVAL(QAUTORMT) VALUE('0')

## 4.1.1.10 Set Automatic Virtual Device Creation (Scored)

Level: L1

To establish the recommended configuration, set the following system value to 32500 or
less to specify an adequate number of devices to support the business:
QAUTOVRT
CHGSYSVAL SYSVAL(QAUTOVRT) VALUE(\<XXXXXX\>)

## 4.1.1.11 Set Create Authority (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *USE:
QCRTAUT
CHGSYSVAL SYSVAL(QCRTAUT) VALUE('*USE')

## 4.1.1.12 Set Disconnect-Job Interval (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "30" (Times
out disconnected jobs after 30 minutes):
QDSCJOBITV
CHGSYSVAL SYSVAL(QDSCJOBITV) VALUE('30')

## 4.1.1.13 Set Display User Sign-on Information (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "1" (ON):
QDSPSGNINF
CHGSYSVAL SYSVAL(QDSPSGNINF) VALUE('1')

## 4.1.1.14 Set Force Conversion On Restore (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "3":
QFRCCVNRST
CHGSYSVAL SYSVAL(QFRCCVNRST) VALUE('3')

## 4.1.1.15 Set Inactivity Time-out Interval (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "30" (The
system times out inactive jobs after 30 minutes of inactivity):
QINACTITV
CHGSYSVAL SYSVAL(QINACTITV) VALUE('30')

## 4.1.1.16 Set Inactivity Message Queue (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *DSCJOB:
QINACTMSGQ
CHGSYSVAL SYSVAL(QINACTMSGQ) VALUE('*DSCJOB')

## 4.1.1.17 Set Limit Device Sessions (Scored)

Level: L1

To establish the recommended configuration, set the following system value to any value
between 1 and 9:
QLMTDEVSSN
CHGSYSVAL SYSVAL(QLMTDEVSSN) VALUE(\<x\>)

## 4.1.1.18 Set Limit Security Officer Access to Workstations (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "0":
QLMTSECOFR
CHGSYSVAL SYSVAL(QLMTSECOFR) VALUE('0')

## 4.1.1.19 Set Maximum Sign-on Action (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "2":
QMAXSGNACN
CHGSYSVAL SYSVAL(QMAXSGNACN) VALUE('2')

## 4.1.1.20 Set Maximum Sign-on Attempts (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "5":
QMAXSIGN
CHGSYSVAL SYSVAL(QMAXSIGN) VALUE('5')

## 4.1.1.21 Set Block Password Change (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "24":
QPWDCHGBLK
CHGSYSVAL SYSVAL(QPWDCHGBLK) VALUE('24')

## 4.1.1.22 Set Password Expiration Interval (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "90":
QPWDEXPITV
CHGSYSVAL SYSVAL(QPWDEXPITV) VALUE('90')

## 4.1.1.23 Set Password Expiration Warning (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "7":
QPWDEXPWRN
CHGSYSVAL SYSVAL(QPWDEXPWRN) VALUE('7')

## 4.1.1.24 Set Password Level (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "1":
QPWDLVL
CHGSYSVAL SYSVAL(QPWDLVL) VALUE(1)

## 4.1.1.25 Set Required Difference in Passwords (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "8":
QPWDRQDDIF
CHGSYSVAL SYSVAL(QPWDRQDDIF) VALUE('8')

## 4.1.1.26 Set Password Rules (Scored)

Level: L1

• CALL QCMD
• CHGSYSVAL SYSVAL(QPWDRULES) VALUE('*ALLCRTCHG *DGTLMTAJC *DGTLMTFST
*DGTLMTLST *DGTMIN1 *LMTPRFNAME *MAXLEN10 *MINLEN8 *REQANY3
*SPCCHRLMTAJC *SPCCHRLMTFST *SPCCHRLMTLST')

## 4.1.1.27 Retain Server Security (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "1":
QRETSVRSEC
CHGSYSVAL SYSVAL(QRETSVRSEC) VALUE('1')

## 4.1.1.28 Set Remote IPL (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "0":
QRMTIPL
CHGSYSVAL SYSVAL(QRMTIPL) VALUE('0')

## 4.1.1.29 Set Remote Sign-on Value (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *VERIFY:
QRMTSIGN
CHGSYSVAL SYSVAL(QRMTSIGN) VALUE('*VERIFY')

## 4.1.1.30 Set Remote Service Attribute (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "0":
QRMTSRVATR
CHGSYSVAL SYSVAL(QRMTSRVATR) VALUE('0')

## 4.1.1.31 Scan File System (Scored)

Level: L1

To establish the recommended configuration, set the following system value to
*ROOTOPNUD:
QSCANFS
CHGSYSVAL SYSVAL(QSCANFS) VALUE('*ROOTOPNUD')

## 4.1.1.32 Set Scan File System Control (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *ERRFAIL
and *NOWRTUPG:
QSCANFSCTL
CHGSYSVAL SYSVAL(QSCANFSCTL) VALUE('*ERRFAIL *NOWRTUPG')

## 4.1.1.33 Set System Security Level (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "40":
QSECURITY
CHGSYSVAL SYSVAL(QSECURITY) VALUE('40')

## 4.1.1.34 Set Shared Memory Control (Scored)

Level: L1

To establish the recommended configuration, set the following value to "1":
QSHRMEMCTL
CHGSYSVAL SYSVAL(QSHRMEMCTL) VALUE('1')

## 4.1.1.35 Secure Sockets Layer (SSL) cipher specification list (Scored)

Level: L1

Specify the following cipher suites that are supported by System SSL:
• CALL QCMD
• CHGSYSVAL SYSVAL(QSSLCSL) VALUE('*ECDHE_ECDSA_AES_256_GCM_SHA384
*ECDHE_ECDSA_AES_128_GCM_SHA256 *ECDHE_RSA_AES_256_GCM_SHA384
*ECDHE_RSA_AES_128_GCM_SHA256 *RSA_AES_256_GCM_SHA384
*RSA_AES_128_GCM_SHA256')

## 4.1.1.36 Set Transport Layer Security cipher control (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *USRDFN:
QSSLCSLCTL
CHGSYSVAL SYSVAL(QSSLCSLCTL) VALUE('*USRDFN')

## 4.1.1.37 Transport Layer Security protocols (Scored)

Level: L1

To establish the recommended configuration, set the following system value to *TLSV1.3
and *TLSV1.2:
QSSLPCL
CHGSYSVAL QSSLPCL VALUE('*TLSV1.3 *TLSV1.2')

## 4.1.1.38 System Library List (Scored)

Level: L1

To establish the recommended configuration, set the *PUBLIC authority to *USE to all
libraries in the System part of the library list QSYSLIBL that grant an authority greater than
*USE:
GRTOBJAUT OBJ(\<xxxxxx\>) OBJTYPE(*LIB) USER(*PUBLIC) AUT(*USE) REPLACE(*YES)

## 4.1.1.39 Set Use Adopted Authority (Scored)

Level: L1

To establish the recommended configuration, enter a name for the authorization list for the
following system value:
QUSEADPAUT
• CRTAUTL AUTL(QUSEADPAUT) AUT(*EXCLUDE)
• CHGOBJOWN OBJ(QUSEADPAUT) OBJTYPE(*AUTL) NEWOWN(QSYS)
• CHGSYSVAL SYSVAL(QUSEADPAUT) VALUE(QUSEADPAUT)

## 4.1.1.40 Verify Object On Restore (Scored)

Level: L1

To establish the recommended configuration, set the following system value to "3":
QVFYOBJRST
CHGSYSVAL SYSVAL(QVFYOBJRST) VALUE('3')

## 4.1.2.1 Allow Restoration of Security-Sensitive Objects (Scored)

Level: L2

To establish the recommended configuration, set the following system value to *NONE:
QALWOBJRST
CHGSYSVAL SYSVAL(QALWOBJRST) VALUE('*NONE')

## 4.1.2.2 Allow User Domain Objects in These Libraries (Scored)

Level: L2

To establish the recommended configuration, set the following system value to QTEMP:
QALWUSRDMN
CHGSYSVAL SYSVAL(QALWUSRDMN) VALUE('QTEMP')

## 4.1.2.3 Set Auditing Control (Scored)

Level: L2

To establish the recommended configuration, set the following system value to *OBJAUD,
*AUDLVL :
QAUDCTL
CHGSYSVAL SYSVAL(QAUDCTL) VALUE('*OBJAUD *AUDLVL')

## 4.1.2.4 Set Auditing End Action (Scored)

Level: L2

To establish the recommended configuration, set the following system value to
*PWRDWNSYS:
QAUDENDACN
CHGSYSVAL SYSVAL(QAUDENDACN) VALUE('*PWRDWNSYS')

## 4.1.2.5 Set Auditing Force Level (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "1":
QAUDFRCLVL
CHGSYSVAL SYSVAL(QAUDFRCLVL) VALUE(1)

## 4.1.2.6 Set Automatic Virtual Device Creation (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "0":
QAUTOVRT
CHGSYSVAL SYSVAL(QAUTOVRT) VALUE(0)

## 4.1.2.7 Set Create Authority (Scored)

Level: L2

To establish the recommended configuration, set the following system value to *EXCLUDE:
QCRTAUT
CHGSYSVAL SYSVAL(QCRTAUT) VALUE('*EXCLUDE')

## 4.1.2.8 Set Create Object Audit Level (Scored)

Level: L2

To establish the recommended configuration, set the following system value to *ALL:
QCRTOBJAUD
CHGSYSVAL SYSVAL(QCRTOBJAUD) VALUE('*ALL')

## 4.1.2.9 Set Disconnect-Job Interval (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "15" (Times
out disconnected jobs after 15 minutes):
QDSCJOBITV
CHGSYSVAL SYSVAL(QDSCJOBITV) VALUE('15')

## 4.1.2.10 Set Force Conversion On Restore (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "7":
QFRCCVNRST
CHGSYSVAL SYSVAL(QFRCCVNRST) VALUE('7')

## 4.1.2.11 Set Inactivity Time-out Interval (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "15" (The
system times out inactive jobs after 15 minutes of inactivity):
QINACTITV
CHGSYSVAL SYSVAL(QINACTITV) VALUE('15')

## 4.1.2.12 Set Inactivity Message Queue (Scored)

Level: L2

To establish the recommended configuration, set the following system value to *ENDJOB:
QINACTMSGQ
CHGSYSVAL SYSVAL(QINACTMSGQ) VALUE('*ENDJOB')

## 4.1.2.13 Set Limit Device Sessions (Scored)

Level: L2

To establish the recommended configuration, set the following system value to '1':
QLMTDEVSSN
CHGSYSVAL SYSVAL(QLMTDEVSSN) VALUE('1')

## 4.1.2.14 Set Limit Security Officer Access to Workstations (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "1":
QLMTSECOFR
CHGSYSVAL SYSVAL(QLMTSECOFR) VALUE('1')

## 4.1.2.15 Set Maximum Sign-on Action (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "3":
QMAXSGNACN
CHGSYSVAL SYSVAL(QMAXSGNACN) VALUE('3')

## 4.1.2.16 Set Maximum Sign-on Attempts (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "3":
QMAXSIGN
CHGSYSVAL SYSVAL(QMAXSIGN) VALUE('3')

## 4.1.2.17 Set Block Password Change (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "99":
QPWDCHGBLK
CHGSYSVAL SYSVAL(QPWDCHGBLK) VALUE('99')

## 4.1.2.18 Set Password Level (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "3":
QPWDLVL
CHGSYSVAL SYSVAL(QPWDLVL) VALUE(3)

## 4.1.2.19 Set Required Difference in Passwords (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "1":
QPWDRQDDIF
CHGSYSVAL SYSVAL(QPWDRQDDIF) VALUE('1')

## 4.1.2.20 Set Password Rules (Scored)

Level: L2

• CALL QCMD
• CHGSYSVAL SYSVAL(QPWDRULES) VALUE('*ALLCRTCHG *DGTLMTAJC *DGTLMTFST
*DGTLMTLST *DGTMIN1 *LMTPRFNAME *MAXLEN128 *MINLEN14 *REQANY3
*SPCCHRLMTAJC *SPCCHRLMTFST *SPCCHRLMTLST')

## 4.1.2.21 Set Password Validation Program (Scored)

Level: L2

To establish the recommended configuration, create a password validation program and
set the following system value to *REGFAC:
QPWDVLDPGM
CHGSYSVAL SYSVAL(QPWDVLDPGM) VALUE(*REGFAC)

## 4.1.2.22 Set Remote Sign-on Value (Scored)

Level: L2

To establish the recommended configuration, set the following system value to
*FRCSIGNON:
QRMTSIGN
CHGSYSVAL SYSVAL(QRMTSIGN) VALUE('*FRCSIGNON')

## 4.1.2.23 Retain Server Security (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "0":
QRETSVRSEC
CHGSYSVAL SYSVAL(QRETSVRSEC) VALUE('0')

## 4.1.2.24 Set System Security Level (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "50":
QSECURITY
CHGSYSVAL SYSVAL(QSECURITY) VALUE('50')

## 4.1.2.25 Set Shared Memory Control (Scored)

Level: L2

To establish the recommended configuration, set the following value to "0":
QSHRMEMCTL
CHGSYSVAL SYSVAL(QSHRMEMCTL) VALUE('0')

## 4.1.2.26 Verify Object On Restore (Scored)

Level: L2

To establish the recommended configuration, set the following system value to "5":
QVFYOBJRST
CHGSYSVAL SYSVAL(QVFYOBJRST) VALUE('5')

## 4.2.1 Network Attribute JOBACN (Network Job Action) (Scored)

Level: L1

To establish the recommended configuration, change the Network Attribute JOBACN to
*REJECT:

```text
CHGNETA JOBACN(*REJECT)
```

## 4.2.2 DDM Remote Configuration List (SNA) Attributes (Scored)

Level: L1

To establish the recommended configuration, change all Remote Location Secure Loc
parameters to *VFYENCPWD.

```text
WRKCFGL CFGL(QAPPNRMT)
```

Select 2 to change the QAPPNRMT Configuration List
Change all Secure Loc parameters to *VFYENCPWD

## 4.2.3 DDM TCP/IP Attributes (Scored)

Level: L1

To establish the recommended configuration, change all non-administrative *USER class
users and groups to SPCAUT = *NONE:

```text
CHGDDMTCPA AUTOSTART(*YES) PWDRQD(*USRENCPWD) ENCALG(*AES)
```

## 4.2.4 Telnet Protocol (Scored)

Level: L1

To establish the recommended configuration, change telnet to use SSL only:
CHGTELNA ALWSSL(*ONLY)

## 4.2.5 FTP Protocol (Scored)

Level: L1

To establish the recommended configuration, change FTP to use SSL only:

```text
CHGFTPA ALWSSL(*ONLY)
```

## 4.3.1 IBM i NetServer Guest Profile (Scored)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA GUESTPRF(*NONE)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 4.3.2 IBM i NetServer LANMAN Password Hash (Scored)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA LANMANOPT(*NO)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 4.3.3 IBM i SMB Signing (Scored)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA MSGAUT(*REQUIRED)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 4.3.4 IBM i SMBv2 Server (Scored)

Level: L1

To allow SMB2 only, set the flags to a value of 100.
• CALL QZLSMAINT PARM('40' '3')
• CALL QZLSMAINT PARM('40' '1' '0X100')

## 4.3.5 IBM i NetServer Shares (Scored)

Level: L1

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type GO NETS
• Select option 4 to remove the root (/) file share if detected

## 4.3.6 NetServer Browse Interval (Scored)

Level: L2

To establish the recommended configuration, do the following:
• Type ADDLIBLE NETSRVCMD
• Type CHGNSVA BROWSEITV(*NONE)
• Type ENDNSV
• Type STRNSV RESET(*YES)

## 4.4.1 Configuring SSH – server protocol 2 (Scored)

Level: L1

EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file and explicitly
define the SSH2 protocol:
• Replace:
#Protocol 2,1
• With:
Protocol 2
Re-cycle the sshd daemon to pick up the configuration changes:

## 4.4.2 Configuring SSH – banner configuration (Scored)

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

## 4.4.3 Configuring SSH – disallow host based authentication (Scored)

Level: L1

•EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file to ensure that
host based authentication is disallowed:
•Replace:
#HostbasedAuthentication no
•With:
HostbasedAuthentication no
•Re-cycle the sshd daemon to pick up the configuration changes:

## 4.4.4 Configuring SSH – set privilege separation (Unscored)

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
generated when the sshd server is started when the option exists in sshd_config. To disable
the warning, you can comment out or remove the line containing UsePrivilegeSeparation
from the sshd_config file.

## 4.4.5 Configuring SSH – set MaxAuthTries to 4 or Less (Scored)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file:
• Replace:
#MaxAuthTries 4
• With:
MaxAuthTries 4
• Re-cycle the sshd daemon to pick up the configuration changes:

## 4.4.6 Configuring SSH – set Idle Timeout Interval for User Login Profile Applicability: (Scored)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd_config’ file:
• Replace:
#ClientAliveCountMax 0
#ClientAliveInterval 300
• With:
ClientAliveCountMax 0
ClientAliveInterval 300
• Re-cycle the sshd daemon to pick up the configuration changes:

## 4.4.7 Configuring SSH – restrict Cipher list (Scored)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd’_config file:
• Insert:
Ciphers aes256-ctr,aes192-ctr,aes128-ctr
• Re-cycle the sshd daemon to pick up the configuration changes:

## 4.4.8 Configuring SSH – Limit Access Via SSH (Unscored)

Level: L1

• EDTF ‘/QOpenSys/QIBM/UserData/SC1/OpenSSH/etc/sshd’_config file:
• Set one of the following:
AllowUsers \<userlist\>
AllowGroups \<grouplist\>
DenyUsers \<userlist\>
DenyGroups \<grouplist\>
• Re-cycle the sshd daemon to pick up the configuration changes:

## 4.5.1 IBM i Patch Management (Scored)

Level: L1

Download and apply the current PTF group levels.

## 4.6.1 System Service Tools Password Expiration Interval (Unscored)

Level: L1

To change the default password expiration interval from 180 days, follow these steps.
1. Access service tools using SST. On a command line, type STRSST and press Enter.
2. Select option 8 (Work with service tools user IDs and Devices)
3. Select option 6 (Work with service tools security options)
4. Change the value for the Password expiration interval in days to 90.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 4.6.2 System Service Tools Changing the maximum failed sign-on attempts (Unscored)

Level: L1

To change the default maximum failed sign-on attempts before the user ID is disabled,
follow these steps.
1. Access service tools using SST. On a command line, type STRSST and press Enter.
2. Select option 8 (Work with service tools user IDs and Devices)
3. Select option 6 (Work with service tools security options)
4. Change the value for the Maximum sign-on attempts allowed to 3.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 4.6.3 System Service Tools Changing the duplicate password control (Unscored)

Level: L1

To change the default duplicate password control, complete these steps.
1. Access service tools using SST. On a command line, type STRSST and press Enter.
2. Select option 8 (Work with service tools user IDs and Devices)
3. Select option 6 (Work with service tools security options)
4. Change the value for the Duplicate password control to 18.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 4.6.4 System Service Tools Password Level (Unscored)

Level: L1

To change the service tools password level, complete these steps.
1. Access service tools using SST. On a command line, type STRSST and press Enter.
2. Select option 8 (Work with service tools user IDs and Devices)
3. Select option 5 (Change service tools password level)
4. Press Enter to confirm your choice to set password level 2.
5. Press Enter to save changes.
6. Press F3 2 times and press Enter to exit System Service Tools.

## 4.6.5 System Service Tools Allow New Digital Certificates (Scored)

Level: L1

1. Access service tools using SST. On a command line, type STRSST and press Enter.
2. Enter a security officer service tools user ID and password on the DST Sign-On
display.
3. Select option 7 (Work with system security).
4. Change the value for Allow new digital certificates to 2.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 4.6.6 System Service Tools IDs and Privileges (Unscored)

Level: L1

Disable/Remove inactive IDs and ensure that each ID has the required privileges.

## 4.6.7 System Service Tools locking security-related system values (Scored)

Level: L1

1. Access service tools using SST. On a command line, type STRSST and press Enter.
2. Enter a security officer service tools user ID and password on the DST Sign-On
display.
3. Select option 7 (Work with system security).
4. Change the value for Allow system value security changes to 2.
5. Press Enter to save changes.
6. Press F3 3 times and press Enter to exit System Service Tools.

## 5.1 QSECOFR Profile Shall Be *DISABLED (Scored)

Level: L1

CHGUSRPRF USRPRF(QSECOFR) STATUS(*DISABLED)

## 5.2 QSECOFR Shall Not be Configured as a Group Profile (Scored)

Level: L1

Change any QSECOFR group members to another user created group with appropriate
privileges (special authorities) commensurate with your job roles and the Principle of
Least Privilege (PoLP).
• CHGUSRPRF USRPRF(\<XXXXXX\>) GRPPRF(\<XXXXXX\>)
