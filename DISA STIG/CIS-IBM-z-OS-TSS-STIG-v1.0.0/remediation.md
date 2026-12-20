# Remediation steps - CIS IBM z OS TSS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 TSS0-CE-000010 All IBM z/OS digital certificates in use must have a valid path to a trusted Certification Authority (CA). (Manual)

Level: CAT II

Remove or replace certificates where the issuer's distinguished name does not lead to a
DOD PKI Root Certification Authority; External Root Certification Authority (ECA); or an
approved External Partner PKI's Root Certification Authority.
The DOD Cyber Exchange website contains information as to which certificates may be
acceptable (https://public.cyber.mil/pki-pke/interoperability/ or https://cyber.mil/pki-
pke/interoperability/).

## 1.2 TSS0-CE-000020 Expired IBM z/OS digital certificates must not be used. (Manual)

Level: CAT II

If the certificate is a user or device certificate with a status of TRUST, follow procedures
to obtain a new certificate or re-key certificate. If it is an expired CA certificate remove it.

## 1.3 TSS0-CE-000030 IBM z/OS must have Certificate Name Filtering implemented with appropriate authorization and documentation. (Manual)

Level: CAT II

Ensure any certificate name filtering rules in use are documented and approved by the
ISSM.

## 1.4 TSS0-ES-000010 CA-TSS Security control ACIDs must be limited to the administrative authorities authorized and that require these privileges to perform their job duties. (Manual)

Level: CAT I

Review all security administrator ACIDs. Evaluate the impact of limiting the amount of
excessive administrative authorities. Develop a plan of action and implement the
changes.
The following are examples for other types (DCA, VCA, ZCA, LSCA) that require
administrative authorities: (note: these are examples and does not mean everyone
should have all of these levels).

```text
data set(ALL)ACC(ALL)
data set(XAUTH,OWN,REPORT,AUDIT,INFO)ACC(ALL)
OTRAN(ALL)ACC(ALL)
ACID(ALL)
ACID(INFO,MAINTAIN)
MISC1(INSTDATA,SUSPEND,TSSSIM,NOATS)
MISC2(TSO,TARGET)
MISC8(PWMAINT,REMASUSP)
MISC9(GENERIC)
FACILITY(BATCH, TSO, ROSCOE, CICS, xxxx)
```

Where "xxxx" is a facility the application security team grants access into for their
application users. This must not be STC, CA1, DFHSM, or other domain level
mastfac/facility. This is only for those "onlines" that users truly log in to for access to
their applications/data such as TSO, CICS regions, IDMS, ROSCOE, FTP, etc.
TSS ADMIN(acid)RESOURCE(REPORT,INFO,AUDIT) can be allowed and is required
to run TSSUTIL reports.
Note: "RESOURCE" can specify a more specific Resource Class, such as "OTRAN",
"data set", "IDMSGON", "PROGRAM" for non SCA/MSCA type of accounts. These
administrators will not have "RESOURCE" specified in administrative authority.
Note: "ALL" will display as "ALL" but also means approved for any single administrative
authority under that specific item.

## 1.5 TSS0-ES-000020 The number of CA-TSS ACIDs possessing the tape Bypass Label Processing (BLP) privilege must be limited. (Manual)

Level: CAT II

Review all ACIDs with the BLP attribute. Evaluate the impact of removing BLP access
from unauthorized personnel. Develop a plan of action and remove BLP access from
unauthorized ACIDs.

## 1.6 TSS0-ES-000030 CA-TSS MODE Control Option must be set to FAIL. (Manual)

Level: CAT I

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to set the MODE control option to (FAIL) and proceed with the change.

## 1.7 TSS0-ES-000040 The CA-TSS NPWRTHRESH Control Option must be properly set. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting as specified following and proceed
with the change.
NPWRTHRESH(02)

## 1.8 TSS0-ES-000050 The CA-TSS NPPTHRESH Control Option must be properly set. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting as specified following and proceed
with the change.
NPPTHRESH(02)

## 1.9 TSS0-ES-000060 The CA-TSS PTHRESH Control Option must be set to 2. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting as specified following and proceed
with the change.
PTHRESH(02)

## 1.10 TSS0-ES-000080 IBM z/OS must limit access for SMF collection files (i.e., SYS1.MANx) to appropriate users and/or batch jobs that perform SMF dump processing. (Manual)

Level: CAT II

Ensure that allocate/alter authority to SMF collection files is limited to only systems
programming staff and and/or batch jobs that perform SMF dump processing; access
can be granted to others as determined by ISSM.
Ensure that read access is limited to auditors. Access may be granted to others as
determined by the ISSM.
Ensure the accesses are being logged.
Ensure that all (i.e., failures and successes) WRITE or greater access are logged.
Ensure read access failures are logged.

## 1.11 TSS0-ES-000090 IBM z/OS SYS1.PARMLIB must be properly protected. (Manual)

Level: CAT I

Ensure the accesses are being logged.

## 1.12 TSS0-ES-000100 IBM z/OS for PKI-based authentication must use ICSF or the ESM to store keys. (Manual)

Level: CAT II

Define all Keys/Certificates to ICSF or the security database.
Remove all .kdb and .jks key files.

## 1.13 TSS0-ES-000120 The CA-TSS NEWPHRASE and PPSCHAR Control Options must be properly set. (Manual)

Level: CAT II

Note: Support of mixed case passwords can only be set when the security file has been
copied by TSSXTEND with the option NEWPWBLOCK.
Configure the NEWPHRASE Control Option values to the following requirements:
MA=1-32
MN=1-32
ID
MAX=100
MIN=15-100
MINDAYS=1
NR=0-1
SC=1-32
WARN=1-10
Configure the PPSCHAR Control Option to the allowable list defined in CA Top Secret
for z/OS User Guide.
Note: These characters will be specified at a minimum. "40" represents the blank
character. Characters can be identified by their character or hex equivalent.
Example:
TSS MODIFY
NEWPHRASE(MA=1,MN=1,ID,MAX=100,MIN=15,MINDAYS=1,NR=1,SC=1,WARN=10
)
TSS MODIFY PPSCHAR(c,c,c,c,...)
(Use the allowable list defined in CA Top Secret for z/OS Control Options Guide.)

## 1.14 TSS0-ES-000130 The CA-TSS NEWPW control options must be properly set. (Manual)

Level: CAT II

Note: Support of mixed case passwords can only be set when the security file has been
copied by TSSXTEND with the option NEWPWBLOCK.
Configure the NEWPW Control Option values conform to the following requirements:
NEWPW(MIN=8,WARN=10, MINDAYS=1, NR=0, ID, TS, SC, RS, FA, FN, MC, UC, LC)
NOTE: For the Option SC, the PASSCHAR control option should be set to the allowable
list defined in CA Top Secret for z/OS Control Options Guide.
NOTE: For the Option RS, at a minimum use the reserved word prefix list found in the
site security plan.

## 1.15 TSS0-ES-000140 IBM z/OS must use NIST FIPS-validated cryptography to protect passwords in the security database. (Manual)

Level: CAT I

Evaluate the impact associated with implementation of the control option.
Develop a plan of action to implement the control option as specified below:
Convert passwords/password phrases from Triple-DES encryption to 128-bit AES or
256-bit encryption by running TSSMAINT (with the AESENCRYPT option specified) and
then running TSSXTEND to copy the old security file to the new security file.
Please consult CA-TSS Installation guide for more information.

## 1.16 TSS0-ES-000150 The CA-TSS PWEXP Control Option must be set to 60. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the following control option setting as specified and proceed
with the change.
PWEXP(60)

## 1.17 TSS0-ES-000160 The CA-TSS PPEXP Control Option must be properly set. (Manual)

Level: CAT II

Configure the PPEXP Control Option value to conform to the following requirements.
PPEXP(60)
Example:
TSS MODIFY PPEXP(60)

## 1.18 TSS0-ES-000170 The CA-TSS PWHIST Control Option must be set to 10 or greater. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the following control option setting as specified and proceed
with the change.
PWHIST(10) or greater

## 1.19 TSS0-ES-000180 The CA-TSS PPHIST Control Option must be properly set. (Manual)

Level: CAT II

Configure the PPHIST Control Option value to conforms to the following requirements:
PPHIST(10-64)
Example:
TSS MODIFY PPHIST(10)

## 1.20 TSS0-ES-000200 CA-TSS access to SYS1.LINKLIB must be properly protected. (Manual)

Level: CAT II

Configure the ESM rules for SYS1.LINKLIB limit access to system programmers only
and all WRITE or greater access is logged.

## 1.21 TSS0-ES-000210 CA-TSS must limit Write or greater access to SYS1.SVCLIB to system programmers only. (Manual)

Level: CAT I

Configure WRITE or greater access to SYS1.SVCLIB to be limited to system
programmers only and all WRITE or greater access is logged and reviewed. Evaluate
the impact of correcting the deficiency. Develop a plan of action and implement the
changes for SYS1.SVCLIB. SYS1.SVCLIB contains SVCs and I/O appendages as
such: they are very powerful and will be strictly controlled to avoid compromising system
integrity.

## 1.22 TSS0-ES-000220 CA-TSS must limit Write or greater access to SYS1.IMAGELIB to system programmers only. (Manual)

Level: CAT I

Configure WRITE or greater access to SYS1.IMAGELIB to be limited to system
programmers only and all WRITE or greater access is logged.
Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect SYS1.IMAGELIB.
SYS1.IMAGELIB is automatically APF-authorized. This data set contains modules,
images, tables, and character sets which are essential to system print services.

## 1.23 TSS0-ES-000230 CA-TSS must limit Write or greater access to SYS1.LPALIB to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
SYS1.LPALIB.
Configure WRITE or greater access to SYS1.LPALIB to be limited to system
programmers only and all WRITE or greater access is logged.

## 1.24 TSS0-ES-000240 CA-TSS must limit WRITE or greater access to all APF-authorized libraries to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
APF Authorized Libraries.
Configure WRITE or greater access to all APF-authorized libraries to be limited to
system programmers only and all WRITE or greater access is logged.

## 1.25 TSS0-ES-000250 IBM z/OS libraries included in the system REXXLIB concatenation must be properly protected. (Manual)

Level: CAT I

Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes required to protect APF Authorized Libraries.
Configure ESM data set rules to limit WRITE or greater access to libraries included in
the system REXXLIB concatenation to system programmers only.
Configure ESM data set rules allow READ access to only appropriate Started Tasks
and Auditors.
Configure ESM data set rules to log WRITE or greater access (i.e., successes and
failures).

## 1.26 TSS0-ES-000260 CA-TSS must limit Write or greater access to all LPA libraries to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
LPA Libraries.
Configure the WRITE or greater access to all LPA libraries to be limited to system
programmers only and all WRITE or greater access is logged.

## 1.27 TSS0-ES-000270 CA-TSS must limit Write or greater access to SYS1.NUCLEUS to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
SYS1.NUCLEUS.
Configure the WRITE or greater access to SYS1.NUCLEUS to be limited to system
programmers only and all WRITE or greater access is logged.

## 1.28 TSS0-ES-000280 CA-TSS must limit Write or greater access to libraries that contain PPT modules to system programmers only. (Manual)

Level: CAT III

Configure the WRITE or greater access to libraries containing PPT modules to be
limited to system programmers only and all WRITE or greater access is logged.

## 1.29 TSS0-ES-000290 CA-TSS must limit WRITE or greater access to LINKLIST libraries to system programmers only. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect the LINKLIST libraries.
Configure the WRITE or greater access to LINKLIST libraries to be limited to system
programmers only and all WRITE or greater access is logged.

## 1.30 TSS0-ES-000300 CA-TSS security data sets and/or databases must be properly protected. (Manual)

Level: CAT I

Review access authorization to critical security database files. Evaluate the impact of
correcting the deficiency. Develop a plan of action and implement the changes required
to protect the ESM files.
Configure READ and/or greater access to all ESM files and/or databases are limited to
system programmers and/or security personnel, and/or batch jobs that perform ESM
maintenance. READ access can be given to auditors and DASD batch. All accesses to
ESM files and/or databases are logged.

## 1.31 TSS0-ES-000310 CA-TSS must limit access to the System Master Catalog to appropriate authorized users. (Manual)

Level: CAT I

Review access authorization to critical system files.
Evaluate the impact of correcting the deficiency.
Develop a plan of action and implement the changes as required to protect the
MASTER CATALOG.
Configure the ESM rules for system catalog to only allow access above "READ" to
systems programmers and those authorized by the ISSM/ISSO.
Configure ESM rules for the master catalog to allow access above "READ" to systems
programmers ONLY.
Configure ESM rules for the master catalog to allow any products or procedures system
programmer access for system-level maintenance that meet the following specific case:
• The batch job or procedure must be documented in the SITE Security Plan.
• Reside in a data set that is restricted to systems programmers' access only.
All greater than read access must be logged.

## 1.32 TSS0-ES-000320 CA-TSS allocate access to system user catalogs must be limited to system programmers only. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect USER CATALOGS.
Configure ESM rules for allocate access to USER CATALOGS, limited to system
programmers only, and all allocate access is logged.
Configure ESM rules for the USER CATALOGS to allow any products or procedures
system programmer access for system-level maintenance that meet the following
specific case:
• The batch job or procedure must be documented in the SITE Security Plan.
• Reside in a data set that is restricted to systems programmers' access only.
Note: If the USER CATALOGS contain SMS managed data sets, READ access is
sufficient to allow user operations. If the USER CATALOGS do not contain SMS
managed data sets, UPDATE access is required for user operation.

## 1.33 TSS0-ES-000330 CA-TSS must limit WRITE or greater access to all system-level product installation libraries to system programmers only. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect System-level product installation libraries.
Configure allocate access to all system-level product execution libraries to be limited to
system programmers only.

## 1.34 TSS0-ES-000340 CA-TSS must limit WRITE or greater access to the JES2 System data sets (e.g., Spool, Checkpoint, and Initialization parameters) to system programmers only. (Manual)

Level: CAT II

Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes as required to protect JES2 System data sets (spool,
checkpoint, and parmlib data sets).
Configure WRITE or greater access to JES2 System data sets (spool, checkpoint, and
parmlib data sets) to be limited to system programmers only.
Access other than this should be documented and approved by the ISSO. (Example: All
SYS1.HASP* data sets.)

## 1.35 TSS0-ES-000350 CA-TSS must limit Write or greater access to SYS1.UADS to system programmers only, and Read and Update access must be limited to system programmer personnel and/or security personnel. (Manual)

Level: CAT I

Evaluate the impact of correcting any deficiency. Develop a plan of action and
implement the changes as required to protect SYS1.UADS.
SYS1.UADS WRITE or Greater authority is limited to the systems programming staff.
Read and update access should be limited to the security staff.
READ access is limited to Auditors when included in the site security plan
Configure allocate access to SYS1.UADS to be limited to system programmers only,
read and update access to SYS1.UADS to be limited to system programmer personnel
and/or security personnel and all data set access is logged.

## 1.36 TSS0-ES-000360 CA-TSS must limit access to data sets used to back up and/or dump SMF collection files to appropriate users and/or batch jobs that perform SMF dump processing. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect data sets used to backup and/or dump SMF Collection Files.
Configure data set rules for the SMF dump/backup files to restrict WRITE or greater
access to authorized DISA and site personnel (e.g., systems programmers and batch
jobs that perform SMF processing).
Configure data set rules for the SMF dump/backup files to restrict UPDATE access to
others approved the ISSM.
Configure data set rules for the SMF dump/backup files to restrict READ access to
authorized auditors and others approved by the ISSM.
Ensure that all update and alter access authority to SMF history files will be logged
using the ESM's facilities.

## 1.37 TSS0-ES-000370 CA-TSS must limit access to SYSTEM DUMP data sets to system programmers only. (Manual)

Level: CAT II

Configure data set rules for access to SYSTEM DUMP data set(s) to be limited to
system programmers only, unless a letter justifying access is filed with the ISSO in the
site security plan.
Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes required to restrict access to these data sets.

## 1.38 TSS0-ES-000380 CA-TSS WRITE or Greater access to System backup files must be limited to system programmers and/or batch jobs that perform DASD backups. (Manual)

Level: CAT II

Obtain the high level indexes to backup data sets names define their access to be
restricted by the System's ESM to System Programmers and batch jobs that perform
the backups. Define READ Access to system backup data sets to be limited to auditors
and others approved by the ISSM.

## 1.39 TSS0-ES-000390 CA-TSS must limit access to SYS(x).TRACE to system programmers only. (Manual)

Level: CAT II

Configure the ESM access to SYS1.TRACE to be limited to system programmers or
started tasks that perform GTF processing.
Other user access can be granted as documented and approved by the ISSM.

## 1.40 TSS0-ES-000400 CA-TSS must limit access to System page data sets (i.e., PLPA, COMMON, and LOCALx) to system programmers only. (Manual)

Level: CAT II

Configure the ESM data set rules for system page data sets (PLPA, COMMON, and
LOCAL) to restrict access to only systems programming personnel.
Auditors may be allowed READ Access as approved by the ISSM.

## 1.41 TSS0-ES-000410 CA-TSS must limit WRITE or greater access to libraries containing EXIT modules to system programmers only. (Manual)

Level: CAT I

Using the ESM, protect the data sets associated with all product exits installed in the
z/OS environment. This reduces the potential of a hacker adding a routine to a library
and possibly creating an exposure. Confirm that all exits are tracked using a CMP.
Develop usermods to include the source/object code used to support the exits. Have
systems programming personnel review all z/OS and other product exits to confirm that
the exits are required and are correctly installed.
Configure ESM data set rules for all WRITE or greater access to libraries containing
z/OS and other system-level exits will be logged using the ACP's facilities. Only systems
programming personnel will be authorized to update the libraries containing z/OS and
other system level exits.

## 1.42 TSS0-ES-000420 CA-TSS must limit all system PROCLIB data sets to system programmers only and appropriate authorized users. (Manual)

Level: CAT I

Configure ESM data set rules to restrict all WRITE and/or greater access to all
PROCLIBs referenced in the Master JCL and JES2 or JES3 procedure for started tasks
(STCs) and TSO logons to systems programming personnel only.
Suggestion on how to update system to be compliant with this vulnerability:
NOTE: All examples are only examples and may not reflect your operating environment.
Obtain only the PROCLIB data sets that contain STC and TSO procedures. The data
sets to be reviewed are obtained using the following steps:
-All data sets contained in the MSTJCLxx member in the DD statement concatenation
for IEFPDSI and IEFJOBS.
-The data set in the PROCxx DD statement concatenation that are within the JES2
procedure or identified in the JES2 dynamic PROCLIB definitions. The specific PROCxx
DD statement that is used is obtained from the PROCLIB entry for the JOBCLASSes of
STC and TSU. The following are the data sets the process will obtain for analysis:
MSTJCL00
//MSTJCL00 JOB MSGLEVEL=(1,1),TIME=1440
//EXEC PGM=IEEMB860,DPRTY=(15,15)
//STCINRDR DD SYSOUT=(A,INTRDR)
//TSOINRDR DD SYSOUT=(A,INTRDR)
//IEFPDSI DD DSN=SYS3.PROCLIB,DISP=SHR \<\<===
//DD DSN=SYS2.PROCLIB,DISP=SHR \<\<===
//DD DSN=SYS1.PROCLIB,DISP=SHR \<\<===
//SYSUADS DD DSN=SYS1.UADS,DISP=SHR
//SYSLBC DD DSN=SYS1.BRODCAST,DISP=SHR
JES2
//JES2 PROC
//IEFPROC EXEC PGM=HASJES20,PARM=NOREQ,
//DPRTY=(15,15),TIME=1440,PERFORM=9
//ALTPARM DD DISP=SHR,
//DSN=SYS1.PARMLIB(JES2BKUP)
//HASPPARM DD DISP=SHR,
//DSN=SYS1.PARMLIB(JES2PARM)
//PROC00 DD DSN=SYS3.PROCLIB,DISP=SHR \<\<===
//DD DSN=SYS2.PROCLIB,DISP=SHR \<\<===
//DD DSN=SYS1.PROCLIB,DISP=SHR \<\<===
//PROC01 DD DSN=SYS4.USERPROC,DISP=SHR
//DD DSN=SYS3.PROCLIB,DISP=SHR
//DD DSN=SYS2.PROCLIB,DISP=SHR
//DD DSN=SYS1.PROCLIB,DISP=SHR
//IEFRDER DD SYSOUT=*
//HASPLIST DD DDNAME=IEFRDER
JES2 initialization parameter JOBCLASS PROCLIB entries
JOBCLASS() ACCT=NO, / ACCT # NOT REQUIRED (DEF.)/
...
PROCLIB=01, / DEFAULT TO //PROC01 DD (DEF.)/
...
JOBCLASS(STC) AUTH=ALL, / ALLOW ALL COMMANDS (DEF.)/
...
PROCLIB=00, / USE //PROC00 DD (DEF.)/
...
JOBCLASS(TSU) AUTH=ALL, / ALLOW ALL COMMANDS (DEF.)/
...
PROCLIB=00, / USE //PROC00 DD (DEF.)*/
...
PROCLIB data set that will be used in the access authorization process:
SYS3.PROCLIB
SYS2.PROCLIB
SYS1.PROCLIB
The following PROCLIB data set will NOT be used or evaluated:
SYS4.USERPROC
Recommendation for sites:
The following are recommendations for the sites to ensure only PROCLIB data sets that
contain the STC and TSO procedures are protected.
-Remove all application PROCLIB data sets from MSTJCLxx and JES2 procedures.
The customer will have all JCL changed to use the JCLLIB JCL statement to refer to the
application PROCLIB data sets.
Example:
//USERPROC JCLLIB ORDER=(SYS4.USERPROC)
-Remove all access to the application PROCLIB data sets and only authorize system
programming personnel WRITE and/or greater access to these data sets.
-Document the application PROCLIB data set access for the customers that require
WRITE and/or greater access. Use this documentation as justification for the
inappropriate access created by the scripts.
-Change MSTJCLxx and JES2 procedure to identify STC and TSO PROCLIB data sets
separate from application PROCLIB data sets. The following is a list of actions that can
be performed to accomplish this recommendation:
a. Ensure that MSTJCLxx contains only PROCLIB data sets that contain STC and TSO
procedures.
b. If an application PROCLIB data set is required for JES2, ensure that the JES2
procedure specifies more than one PROCxx DD statement concatenation or identified in
the JES2 dynamic PROCLIB definitions. Identify one PROCxx DD statement data set
concatenation that contains the STC and TSO PROCLIB data sets. Identify one or more
additional PROCxx DD statements that can contain any other PROCLIB data sets. The
concatenation of the additional PROCxx DD statements can contain the same data sets
that are identified in the PROCxx DD statement for STC and TSO. The following is an
example of the JES2 procedure:
//JES2 PROC
//IEFPROC EXEC PGM=HASJES20,PARM=NOREQ,
//DPRTY=(15,15),TIME=1440,PERFORM=9
//ALTPARM DD DISP=SHR,
//DSN=SYS1.PARMLIB(JES2BKUP)
//HASPPARM DD DISP=SHR,
//DSN=SYS1.PARMLIB(JES2PARM)
//PROC00 DD DSN=SYS3.PROCLIB,DISP=SHR
//DD DSN=SYS2.PROCLIB,DISP=SHR
//DD DSN=SYS1.PROCLIB,DISP=SHR
//PROC01 DD DSN=SYS4.USERPROC,DISP=SHR
//DD DSN=SYS3.PROCLIB,DISP=SHR
//DD DSN=SYS2.PROCLIB,DISP=SHR
//DD DSN=SYS1.PROCLIB,DISP=SHR
//IEFRDER DD SYSOUT=*
//HASPLIST DD DDNAME=IEFRDER
c. Ensure that the JES2 configuration file is changed to specify that the PROCLIB entry
for the STC and TSU JOBCLASSes point to the proper PROCxx entry within the JES2
procedure or JES2 dynamic PROCLIB definitions that contain the STC and/or TSO
procedures. All other JOBCLASSes can specify a PROCLIB entry that uses the same
PROCxx or any other PROCxx DD statement identified in the JES2 procedure or
identified in the JES2 dynamic PROCLIB definitions. The following is an example of the
JES2 initialization parameters:
JOBCLASS() ACCT=NO, / ACCT # NOT REQUIRED (DEF.)/
...
PROCLIB=01, / DEFAULT TO //PROC01 DD (DEF.)/
...
JOBCLASS(STC) AUTH=ALL, / ALLOW ALL COMMANDS (DEF.)/
...
PROCLIB=00, / USE //PROC00 DD (DEF.)/
...
JOBCLASS(TSU) AUTH=ALL, / ALLOW ALL COMMANDS (DEF.)/
...
PROCLIB=00, / USE //PROC00 DD (DEF.)*/
...
d. Ensure that only system programming personnel are authorized WRITE and/or
greater access to PROCLIB data sets that contain STC and TSO procedures.

## 1.43 TSS0-ES-000430 CA-TSS must protect memory and privileged program dumps in accordance with proper security requirements. (Manual)

Level: CAT II

Memory and privileged program dump resources are provided via resources in the
FACILITY resource class. Ensure that the following are properly specified in the ESM.
(Note: The resources and/or resource prefixes identified below are examples of a
possible installation. The actual resources and/or resource prefixes are determined
when the product is actually installed on a system through the product's installation
guide and can be site specific.)
Below is listed the access requirements for memory and privileged program dump
resources. Ensure the guidelines for the resource type, resources, and/or generic
equivalent are followed. When protecting the facilities for dumps lists via the FACILITY
resource class, ensure that the following items are in effect:

```text
IEAABD.
IEAABD.DMPAUTH.
IEAABD.DMPAKEY.
```

The RACF resource rules for the resources specify UACC(NONE) and NOWARNING.
Ensure that no access is given to IEAABD. resource.
Example

```text
RDEF FACILITY IEAABD.** UACC(NONE) OWNER(owner group) AUDIT(ALL(READ))
```

IEAABD.DMPAUTH. READ access is limited to authorized users that have a valid job
duties requirement for access. UPDATE access will be restricted to system
programming personnel and access will be logged.
Example:

```text
RDEF FACILITY IEAABD.DMPAUTH.** UACC(NONE) OWNER(owner group) AUDIT(ALL(UPDATE))
PERMIT IEAABD.DMPAUTH.** CLASS(FACILITY) ID(authusers) ACCESS(READ)
PERMIT IEAABD.DMPAUTH.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
```

IEAABD.DMPAKEY. access will be restricted to system programming personnel and
access will be logged.
Example:

```text
RDEF FACILITY IEAABD.DMPAKEY.** UACC(NONE) OWNER(owner group) AUDIT(ALL(READ))
PERMIT IEAABD.DMPAKEY.** CLASS(FACILITY) ID(syspsmpl) ACCESS(READ)
```

## 1.44 TSS0-ES-000440 IBM z/OS must protect dynamic lists in accordance with proper security requirements. (Manual)

Level: CAT I

Configure TSS to ensure that the Dynamic List resources are defined to the IBMFAC
resource class and protected. Only system programmers and a limited number of
authorized users and Approved authorized Started Tasks are able to issue these
commands. All access is logged.
The required CSV-prefixed Facility Class resources are listed below. These resources
or generic equivalents should be defined and permitted as required with only z/OS
systems programmers and logging enabled. Minimum required list of CSV-prefixed
resources:

```text
CSVAPF.
CSVAPF.MVS.SETPROG.FORMAT.DYNAMIC
CSVAPF.MVS.SETPROG.FORMAT.STATIC
CSVDYLPA.
CSVDYLPA.ADD.
CSVDYLPA.ADD.
CSVDYNEX.
CSVDYNEX.LIST
CSVDYNL.
CSVDYNL.UPDATE.LNKLST
CSVLLA.
```

If DEFPROT is specified in the IBMFAC RDT the following command examples are not
required. To prevent access to these resources, the CSV resources are protected using
the following commands.
The following commands are provided for example only:

```text
TSS ADDTO(deptacid) IBMFAC(CSV)
or
TSS ADDTO(deptacid) IBMFAC(CSVAPF)
TSS ADDTO(deptacid) IBMFAC(CSVDYLPA)
TSS ADDTO(deptacid) IBMFAC(CSVDYNEX)
TSS ADDTO(deptacid) IBMFAC(CSVDYNL)
TSS ADDTO(deptacid) IBMFAC(CSVDYLPA)
TSS ADDTO(deptacid) IBMFAC(CSVLLA)
```

Limit authority to those resources to z/OS systems programmers. Restrict to the
absolute minimum number of personnel with ACTION(AUDIT) and UPDATE access.
Sample commands are shown here to accomplish this:

```text
TSS PERMIT(syspsmpl) IBMFAC(CSVAPF.) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(syspsmpl) IBMFAC(CSVAPF.MVS.SETPROG) ACCESS(UPDATE) ACTION(AUDIT) TSS PERMIT(syspsmpl) IBMFAC(CSVAPF.MVS.SETPROG.FORMAT) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(syspsmpl) IBMFAC(CSVAPF.MVS.SETPROG.SETPROG.FORMAT.DYNAMIC) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(syspsmpl) IBMFAC(CSVAPF.MVS.SETPROG.SETPROG.FORMAT.STATIC) ACCESS(UPDATE) ACTION(AUDIT)
```

The CSVDYLPA.ADD resource will be permitted to BMC Mainview, CA 1, and CA
Common Services STC ACIDs with ACTION(AUDIT) and UPDATE access.
The CSVDYLPA resource will be permitted to BMC Mainview, CA 1, and CA Common
Services STC ACIDs with ACTION(AUDIT) and UPDATE access.
Sample commands are shown here to accomplish one set of resources:

```text
TSS PERMIT(syspsmpl) IBMFAC(CSVDYLPA.) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(BMC Mainview STC ACID) IBMFAC(CSVDYLPA.ADD.) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(CA 1 STC ACID) IBMFAC(CSVDYLPA.ADD.) ACCESS(UPDATE) ACTION(AUDIT) TSS PERMIT(CCS STC ACID) IBMFAC(CSVDYLPA.ADD.) ACCESS(UPDATE) ACTION(AUDIT) TSS PERMIT(CA 1 STC ACID) IBMFAC(CSVDYLPA.DELETE.) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(CCS STC ACID) IBMFAC(CSVDYLPA.DELETE.) ACCESS(UPDATE) ACTION(AUDIT)
```

The CSVDYNEX.LIST resource and/or generic equivalent will be defined with
ACTION(AUDIT) and UPDATE access restricted to system programming personnel.
The CSVDYNEX.LIST resource and/or generic equivalent will be defined with READ
access restricted to auditors.
Sample commands are shown here to accomplish this:

```text
TSS PERMIT(syspsmpl) IBMFAC(CSVDYNEX.) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(syspsmpl) IBMFAC(CSVDYNEX.LIST) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(smplsmpl) IBMFAC(CSVDYNEX.LIST) ACCESS(READ)
```

The CSVLLA resource will be permitted to CICS and CONTROL-O STC ACIDs with
ACTION(AUDIT) and UPDATE access.
Sample commands are shown here to accomplish one set of resources:

```text
TSS PERMIT(syspsmpl) IBMFAC(CSVLLA.) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(CICS STC ACIDs) IBMFAC(CSVLLA.) ACCESS(UPDATE) ACTION(AUDIT)
TSS PERMIT(CONTROL-O STC ACID) IBMFAC(CSVLLA.) ACCESS(UPDATE) ACTION(AUDIT)
```

## 1.45 TSS0-ES-000450 IBM z/OS system commands must be properly protected. (Manual)

Level: CAT II

Ensure access to the MVS resource of the OPERCMDS class is restricted to a limited
number of authorized users, and all access is logged. Ensure access to z/OS system
commands as defined in the table entitled MVS commands, RACF access authorities,
and resource names, in the IBM z/OS MVS System Commands manual is restricted to
the appropriate personnel (e.g., operations staff, systems programming personnel,
general users).
Ensure no access is granted at level MVS.**.
NOTE: Use the GROUP category specified in the table referenced above as a guideline
to determine appropriate personnel access to system commands.
NOTE: The (MVS.SEND) Command will not be a finding if used by all.
Example:

```text
TSS ADDTO(deptacid) OPERCMDS(MVS.)
TSS PERMIT(usracid) OPERCMDS(MVS.ACTIVATE) ACTION(AUDIT)
TSS PERMIT(usracid) OPERCMDS(MVS.CANCEL.JOB.) ACTION(AUDIT)
TSS PERMIT(usracid) OPERCMDS(MVS.CONTROL.) ACCESS(UPDATE)
ACTION(AUDIT)
TSS PERMIT(usracid) OPERCMDS(MVS.DISPLAY.) ACCESS(READ)
TSS PERMIT(usracid) OPERCMDS(MVS.MONITOR) ACCESS(READ)
TSS PERMIT(usracid) OPERCMDS(MVS.STOPMN) ACCESS(READ)
```

## 1.46 TSS0-ES-000460 IBM z/OS MCS consoles access authorization(s) for CONSOLE resource(s) must be properly protected. (Manual)

Level: CAT II

Ensure that all MCS consoles are defined to the SYSCONS resource class and READ
access is limited to operators, and system programmers, or authorized personnel.
Review the MCS console resources defined to z/OS and the ACP and ensure they
conform to those outlined below.
Each console defined in the CONSOLxx parmlib members is defined to TSS SYSCONS
resource class and/or the SYSCONS resource class has the DEFPROT attribute.
Example:
TSS REPLACE(RDT) RESCLASS(SYSCONS) ATTR(DEFPROT)
The ACID associated with each console has access to the corresponding resource
defined in the SYSCONS resource class.
Example:
TSS PERMIT(MMGMST) SYSCONS(MMGMST) ACCESS(READ)
Access authorization for SYSCONS resources restricts access to operations, the
Master SCA, and system programming personnel.

```text
TSS PERMIT(opersmpl) SYSCONS(MMGMST) ACCESS(READ)
TSS PERMIT(Master SCA) SYSCONS(MMGMST) ACCESS(READ)
TSS PERMIT(syspsmpl) SYSCONS(MMGMST) ACCESS(READ)
```

## 1.47 TSS0-ES-000470 CA-TSS must properly define users that have access to the CONSOLE resource in the TSOAUTH resource class. (Manual)

Level: CAT II

Evaluate the impact of correcting any deficiencies. Develop a plan of action and
implement the required changes.
At the discretion of the ISSO, users may be allowed to issue z/OS system commands
from a TSO session. With this in mind, ensure the following items are in effect for users
granted the TSO CONSOLE privilege:
-User ACIDs are restricted to the INFO level in the MCSAUTH attribute.
-User ACIDs are restricted to READ access to the MVS.MCSOPER.acid resource
defined in the OPERCMDS resource class.
-User ACIDs and/or profile ACIDs are restricted to the CONSOLE resource defined in
the TSOAUTH resource class.
For Example:

```text
TSS ADDTO (userid) MCSAUTH(INFO)
TSS PERMIT(userid) OPERCMDS(MVS.MCSOPER.userid)
ACCESS(READ) ACTION(AUDIT)
TSS PERMIT(oprprofileacid) TSOAUTH(CONSOLE)
ACCESS(READ) ACTION(AUDIT)
```

## 1.48 TSS0-ES-000480 IBM z/OS Operating system commands (MVS.) of the OPERCMDS resource class must be properly owned. (Manual)

Level: CAT II

z/OS system command controls are provided via resources in the OPERCMDS
resource class. Configure (MVS) of the OPERCMDS resource class to be properly
owned or at a minimum the OPERCMDS resource in the RDT specifies the DEFPROT
attribute. Name the actual owning ACID specified for deptacid in accordance with
installation recommendations.
When protecting the facilities for z/OS system commands via the OPERCMDS class,
use the following controls:
(1) Prevent access to the z/OS resources by default, and log all access. Create generic
and specific permissions with logging as required using the required controls for z/OS
System Commands listed in ACP00282.
For example:

```text
TSS ADDTO(deptacid) OPERCMDS(MVS.)
TSS PERMIT(usracid) OPERCMDS(MVS.ACTIVATE) ACTION(AUDIT)
TSS PERMIT(usracid) OPERCMDS(MVS.CANCEL.JOB.) ACTION(AUDIT)
TSS PERMIT(usracid) OPERCMDS(MVS.CONTROL.) ACCESS(UPDATE)
ACTION(AUDIT)
TSS PERMIT(usracid) OPERCMDS(MVS.DISPLAY.) ACCESS(READ)
TSS PERMIT(usracid) OPERCMDS(MVS.MONITOR) ACCESS(READ)
TSS PERMIT(usracid) OPERCMDS(MVS.STOPMN) ACCESS(READ)
```

## 1.49 TSS0-ES-000490 CA-TSS AUTH Control Option values specified must be set to (OVERRIDE,ALLOVER) or (MERGE,ALLOVER). (Manual)

Level: CAT II

Configure the AUTH control option is set to (OVERRIDE, ALLOVER) or (MERGE,
ALLOVER). With (OVERRIDE, ALLOVER), TSS separately searches first the user, then
profiles, and then the ALL record for its access authorization. With (MERGE,
ALLOVER), TSS merges and searches the user and all profiles, and then the ALL
record for its access authorization. Evaluate the impact associated with implementation
of the control option. Develop a plan of action to implement the control option setting to
AUTH(OVERRIDE, ALLOVER) or AUTH(MERGE, ALLOVER) and proceed with the
change.

## 1.50 TSS0-ES-000500 Access to the CA-TSS MODE resource class must be appropriate. (Manual)

Level: CAT I

Evaluate the impact associated with implementation of the removal of this access.
Develop a plan of action to ensure that the ACIDs use the default MODE settings and
proceed with the change.

## 1.51 TSS0-ES-000505 Data set masking characters must be properly defined to the CA-TSS security database. (Manual)

Level: CAT II

Configure all data set masking characters to be owned the MSCA.
Example TSS commands to protect masking characters:
TSS ADD(msca) DSN(*)
TSS ADD(msca) DSN(%)
TSS ADD(msca) DSN(+)

## 1.52 TSS0-ES-000510 CA-TSS Emergency ACIDs must be properly limited and must audit all resource access. (Manual)

Level: CAT I

Configure any emergency ACID to have only access to resources required to support
the specific functions of the owning department and that access to these resources is
audited. Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes.
TSS PER(acid) DSN(*****) ACCESS(ALL) ACTION(AUDIT)
Security Bypass Attributes NODSNCHK, NOVOLCHK, and NORESCHK will not be
given to the Emergency ACIDs.
All emergency ACID(s) are to be implemented with logging to provide an audit trail of
their activities.
All emergency ACID(s) are to be maintained in both the ACP and SYS1.UADS to
ensure they are available in the event that the ACP is not functional.
All emergency ACID(s) will have distinct, different passwords in SYS1.UADS and in the
ACP, and the site is to establish procedures to ensure that the passwords differ. The
password for any ID in SYS1.UADS is never to match the password for the same ID in
the ACP.
All emergency ACID(s) will have documented procedures to provide a mechanism for
the use of the IDs. Their release for use is to be logged, and the log is to be maintained
by the ISSO. When an emergency ACID is released for use, its password is to be reset
by the ISSO within 12 hours.
If no emergency userids are in use on the system, develop and document a procedure
to manage emergency access to the system.

## 1.53 TSS0-ES-000520 CA-TSS ACIDs must not have access to FAC(ALL). (Manual)

Level: CAT II

The ISSO will ensure that blanket access to all facilities; FACILITY(ALL), is never
granted.
Review all access to FACILITY(ALL). Evaluate the impact of correcting the deficiency.
Develop a plan of action and remove access to FAC(ALL).
Example:
TSS REM(acid) FAC(ALL)

## 1.54 TSS0-ES-000530 The CA-TSS ALL record must have appropriate access to Facility Matrix Tables. (Manual)

Level: CAT II

Review ALL record for FACILITY access. Evaluate the impact of correcting the
deficiency. Develop a plan of action and remove access.

## 1.55 TSS0-ES-000550 Data set masking characters allowing access to all data sets must be properly restricted in the CA-TSS security database. (Manual)

Level: CAT II

Review access authorization to the TSS mask character (*, *., and/or **) for data sets.
Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes required to restrict access to the data set mask permissions.
The installing Systems Programmer will identify and document the product data sets
and categorize them according to who will have WRITE and/or greater access and, if
required, that all WRITE and/or greater accesses are logged. The programmer will
identify if any additional groups have WRITE and/or greater access for specific data
sets, and once documented, will work with the ISSO to confirm that they are properly
restricted to the ACP (Access Control Program) active on the system.
(Note: The data sets and/or data set prefixes identified below are examples of a
possible installation. The actual data sets and/or prefixes are determined when the
product is actually installed on a system through the product's installation guide and can
be site specific.)
Auditors may require READ access to all data sets.
DASD administrators, Trusted Started Tasks, emergency users, and DASD batch users
that require READ and/or greater access to perform maintenance to all data sets.
If CA VTAPE is installed on the system, READ access can be given to the CA VTAPE
STCs and/or batch users.
All accesses authorizations will be logged. The exception is the logging requirement is
not required for Trusted Started Tasks.
The following commands are provided as a sample for implementing data set controls:

```text
TSS ADDTO(msca) DATASET(*.)
TSS PERMIT(smplsmpl) DATASET(*.) ACCESS(READ) ACTION(AUDIT)
TSS PERMIT(CA VTape STC) DATASET(*.) ACCESS(READ) ACTION(AUDIT)
TSS PERMIT(dasbsmpl) DATASET(*.) ACCESS(ALL) ACTION(AUDIT)
TSS PERMIT(dasdsmpl) DATASET(*.) ACCESS(ALL) ACTION(AUDIT)
TSS PERMIT(emersmpl) DATASET(*.) ACCESS(ALL) ACTION(AUDIT)
TSS PERMIT(tstcsmpl) DATASET(*.) ACCESS(ALL)
```

## 1.56 TSS0-ES-000560 IBM z/OS DASD Volume access greater than CREATE found in the CA-TSS database must be limited to authorized information technology personnel requiring access to perform their job duties. (Manual)

Level: CAT I

Ensure that DASD VOLUME access authorization greater than CREATE is not
permitted unless authorized by the ISSO.
Review all access to DASD VOLUMEs. Evaluate the impact of correcting the deficiency.
Develop a plan of action and implement the required changes.
*Noted Exception: Domain level DASD Administrators who are responsible for the
Domain level DASD/storage administration. Volume level access to those team
members who are directly responsible and perform Domain level DASD/Storage
administration may be granted access to all volumes via PRIVPGM controls.
Domain Level DASD/Storage administrators access should be granted
VOL(ALL)ACC(ALL)ACTION(AUDIT)PRIVPGM(list of privileged programs)

## 1.57 TSS0-ES-000570 IBM z/OS Sensitive Utility Controls must be properly defined and protected. (Manual)

Level: CAT II

Ensure that the following are properly specified in the ACP.
Note: The resources and/or resource prefixes identified below are examples of a
possible installation. The actual resource type, resources, and/or resource prefixes are
determined when the product is actually installed on a system through the product's
installation guide and can be site specific.
Ensure that all Sensitive Utility Controls resources and/or generic equivalent are
properly protected according to the requirements specified in Sensitive Utility Controls
table below. This table lists the resources, access requirements, and logging
requirements for Sensitive Utilities, ensures the following guidelines are followed:
Sensitive Utility Controls
Program Product Function
AHLGTF z/OS System Activity Tracing
HHLGTF
IHLGTF
ICPIOCP z/OS System Configuration
IOPIOCP
IXPIOCP
IYPIOCP
IZPIOCP
BLSROPTR z/OS Data Management
DEBE OS/DEBE Data Management
DITTO OS/DITTO Data Management
FDRZAPOP FDR Product Internal Modification
GIMSMP SMP/E Change Management Product
ICKDSF z/OS DASD Management
IDCSC01 z/OS IDCAMS Set Cache Module
IEHINITT z/OS Tape Management
IFASMFDP z/OS SMF Data Dump Utility
IND$FILE z/OS PC to Mainframe File Transfer
(Applicable only for classified systems)
CSQJU003 IBM WebSphereMQ
CSQJU004
CSQUCVX
CSQ1LOGP
CSQUTIL
WHOIS z/OS Share MOD to identify user name from USERID.
Restricted to data center personnel only.
The TSS resources as designated in the above table are owned and/or DEFPROT is
specified for the resource class.
The TSS resource access authorizations restrict access to the appropriate personnel as
designated in the above table.
The following commands are provided as a sample for implementing resource controls:
TSS ADD(dept-acid) PROGRAM(AHLGTF)
TSS PERMIT(stcgsmpl) PROGRAM(AHLGTF) ACTION(AUDIT)

## 1.58 TSS0-ES-000580 IBM z/OS Started tasks must be properly defined to CA-TSS. (Manual)

Level: CAT II

Review the STC record and all associated ACIDs. Ensure STCs and associated ACIDs
are defined to the STC record. Restrict access to required resources only. Evaluate the
impact of correcting the deficiency. Ensure TSS started task table record contains an
entry for each Started Proc that maps the proc to a unique userid, or STC ACIDs will be
unique per product and function if supported by vendor documentation. Develop a plan
of action and implement the changes as specified:
All STC ACIDs will have the STC facility. An STC also may be granted the
FAC(BATCH) if it requires the capability to submit batch jobs to the internal reader. It
should be noted, however, that this also will allow the STC itself to be executed as a
batch job.
TSS ADD(stc-acid) FACILITY(STC BATCH)
Each STC ACID will be defined with a password following the password requirement
guidelines. The only exception is that these passwords will be defined as non-expiring.
In addition, each STC will have its own unique password. Defining a password for
started tasks prevents a user from logging onto a system with the STC ACID.
TSS REP(stc-acid) PASSWORD(xxxxxxxx,0)
Ensure the OPTIONS control option specifies a value of 4 to disable password checking
for STCs. Otherwise operators will be forced to supply a password when STCs are
started.
All STC ACIDs will be sourced to the internal reader. This control will further protect the
unauthorized use of STC ACIDs.
TSS ADD(stc-acid) SOURCE(INTRDR)
Every STC will be defined to the STC table, associated with a specific procedure, and
granted minimum access.
TSS ADD(STC) PROCNAME(stc-proc) ACID(stc-acid)
Note: The STC ACIDs may have the NOSUSPEND attribute to exempt an STC ACID
from suspension for excessive violations. Review the STC record and all associated
ACIDs. Ensure STCs and associated ACIDs are defined to the STC record. Restrict
access to required resources only. Evaluate the impact of correcting the deficiency.
Ensure TSS started task table record contains an entry for each Started Proc that maps
the proc to a unique userid, or STC ACIDs will be unique per product and function if
supported by vendor documentation. Develop a plan of action and implement the
changes as specified:
All STC ACIDs will have the STC facility. An STC also may be granted the
FAC(BATCH) if it requires the capability to submit batch jobs to the internal reader. It
should be noted, however, that this also will allow the STC itself to be executed as a
batch job.
TSS ADD(stc-acid) FACILITY(STC BATCH)
Each STC ACID will be defined with a password following the password requirement
guidelines. The only exception is that these passwords will be defined as non-expiring.
In addition, each STC will have its own unique password. Defining a password for
started tasks prevents a user from logging onto a system with the STC ACID.
TSS REP(stc-acid) PASSWORD(xxxxxxxx,0)
Ensure the OPTIONS control option specifies a value of 4 to disable password checking
for STCs. Otherwise operators will be forced to supply a password when STCs are
started.
All STC ACIDs will be sourced to the internal reader. This control will further protect the
unauthorized use of STC ACIDs.
TSS ADD(stc-acid) SOURCE(INTRDR)
Every STC will be defined to the STC table, associated with a specific procedure, and
granted minimum access.
TSS ADD(STC) PROCNAME(stc-proc) ACID(stc-acid)
Note: The STC ACIDs may have the NOSUSPEND attribute to exempt an STC ACID
from suspension for excessive violations.

## 1.59 TSS0-ES-000590 The CA-TSS CANCEL Control Option must not be specified. (Manual)

Level: CAT II

Remove the CANCEL sub-option from the Control Options list.
TSS MODIFY(control_option [(suboption_list)])

## 1.60 TSS0-ES-000600 The CA-TSS HPBPW Control Option must be set to three days maximum. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the HPBPW control option setting to a maximum of 3 days.

## 1.61 TSS0-ES-000610 The CA-TSS INSTDATA Control Option must be set to 0. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to set the INSTDATA control option value to (0) and proceed with the
change.

## 1.62 TSS0-ES-000620 The CA-TSS OPTIONS Control Option must include option 4 at a minimum. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting as specified following and proceed
with the change.
The OPTIONS Control Option must contain at a minimum option number (4).
Example TSS PARMFILE Control Option entry:
OPTIONS(4,5,6,12,14)

## 1.63 TSS0-ES-000630 CA-TSS TEMPDS Control Option must be set to YES. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting to TEMPDS(YES), and proceed
with the change.

## 1.64 TSS0-ES-000640 The number of CA-TSS control ACIDs must be justified and properly assigned. (Manual)

Level: CAT II

Review all security administrator ACIDs. Evaluate the impact of correcting the
deficiency. Develop a plan of action and reduce the number of control ACIDs if not
justified. Use information below as guidance.
TYPE=CENTRAL, TYPE=MASTER or also known as "SCA" and "MSCA" level of
ACIDS will adhere to the following restrictions based upon documented role/function an
individual performs:
-Domain level Information System Security Officer (ISSO) - full administrative authorities
and access rights needed to perform required and documented
role/responsibilities/function.
-Assistance Domain Level Information System Security Officer or "backup" or ISSO (up
to same access as 1).
-DISA SRR Auditor, DoD IG Auditor, SAS70 Auditor - only "view" administrative
authorities must be granted and only for those roles/functions that have been formally
documented as DISA, DoD IG or SAS70 Auditors and approved by the DISA AO for
those position/functions/roles.
Exception: Until scoping is worked out and resolved, DISA OST team members may be
defined as TYPE=CENTRAL with limited authority such as ACID(INFO,MAINTAIN). All
OST Team member ACIDs will be changed to TYPE=LIMITED and scoped accordingly
to allow password resets upon verification of users, yet to limit and eliminate any
potential risk associated with resetting of MSCA or other SCA level accounts. NO other
exceptions will exist.

## 1.65 TSS0-ES-000650 The number of CA-TSS ACIDs with MISC9 authority must be justified. (Manual)

Level: CAT II

Review all ACIDs with the MISC9 attribute. Evaluate the impact of removing
MISC9(ALL) or MISC9(CONSOLE) access from ACIDs not required to assign the
CONSOLE attribute. It is suggested that MISC9(CONSOLE) assignment privileges be
limited to the MSCA. Develop a plan of action and implement the changes.

## 1.66 TSS0-ES-000660 The CA-TSS LUUPDONCE Control Option value specified must be set to NO. (Manual)

Level: CAT II

Configure LUUPDONCE control option is set to (NO). Evaluate the impact associated
with implementation of the control option. Develop a plan of action to set the control
option setting to NO and proceed with the change.

## 1.67 TSS0-ES-000670 The CA-TSS Automatic Data Set Protection (ADSP) Control Option must be set to NO. (Manual)

Level: CAT II

Configure the ADSP control option is set to (NO) indicating that the RACF bit in the
DSCB will not be set. Evaluate the impact associated with implementation of the control
option. Develop a plan of action to implement the control option setting to ADSP(NO)
and proceed with the change.

## 1.68 TSS0-ES-000680 CA-TSS RECOVER Control Option must be set to ON. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the following control option setting as specified and proceed
with the change.
RECOVER(ON)

## 1.69 TSS0-ES-000690 IBM z/OS must properly configure CONSOLxx members. (Manual)

Level: CAT II

Configure the "DEFAULT" statement to specify "LOGON(REQUIRED)" so that all
operators are required to log on prior to entering z/OS system commands. At the
discretion of the ISSO, "LOGON(AUTO)" may be used. If "LOGON(AUTO)" is used
assure that the console userids are defined with minimal access. See ACP00292.
Configure each "CONSOLE" statement to specify an explicit console NAME. And that
"AUTH(INFO)" is specified, this also including extended MCS consoles.
"AUTH(MASTER)" may be specified for systems console.
Note: The site should be able to determine the system consoles. However, it is
imperative that the site adhere to the "DEFAULT" statement requirement.

## 1.70 TSS0-ES-000700 IBM z/OS must properly protect MCS console userid(s). (Manual)

Level: CAT II

Review the MCS console resources defined to z/OS and the ACP, and ensure they
conform to those outlined below.
Each console defined in the currently active CONSOLxx parmlib member in
EXAM.RPT(PARMLIB) is associated with a valid TSS ACID.
Each console ACID has no special privileges and/or attributes (e.g., BYPASSING,
CONSOLE, etc.).
Each console ACID has no accesses to interactive on-line facilities (e.g., TSO, CICS,
etc.; excluding VTAM SMCS consoles).
Each console can have the Facility of CONSOLE.
Each console ACID will be restricted from accessing all data sets and resources except
MVS.MCSOPER.consolename in the OPERCMDS resource class and consolename in
the CONSOLE resource class.
NOTE: If LOGON(AUTO) is specified in the currently active CONSOLxx parmlib
member, additional access may be required. Permissions for the console ACIDs and/or
console profile may be given with access READ to MVS.CONTROL, MVS.DISPLAY,
MVS.MONITOR, and MVS.STOPMN OPERCMDS resource.
Example: (These are only examples, not requirements.)

```text
TSS CREATE(consnoautolog) TYPE(PROFILE)
NAME('MCS consoles with no autolog')
DEPT('SYS1')
TSS CREATE(consautolog) TYPE(PROFILE) -
NAME('MCS consoles with autolog') -
DEPT('SYS1')
TSS CREATE(consname) NAME('MCS console name') -
FACILITY(CONSOLE) PASSWORD(password,0) -
PROFILE(consgroup)
TSS PER(consautolog) OPERCMDS(MVS.CONTROL) ACCESS(READ)
TSS PER(consautolog) OPERCMDS(MVS.DISPLAY) ACCESS(READ)
TSS PER(consautolog) OPERCMDS(MVS.MONITOR) ACCESS(READ)
TSS PER(consautolog) OPERCMDS(MVS.STOPMN) ACCESS(READ)
TSS PER(consname) SYSCONS(consname) ACCESS(READ)
```

## 1.71 TSS0-ES-000710 The CA-TSS CPFRCVUND Control Option value specified must be set to NO. (Manual)

Level: CAT II

Configure the CPFRCVUND control option value to (NO).
Evaluate the impact associated with implementation of the control option.
Develop a plan of action to set the control option setting to "NO" and proceed with the
change.

## 1.72 TSS0-ES-000720 The CA-TSS CPFTARGET Control Option value specified must be set to LOCAL. (Manual)

Level: CAT II

Configure the CPFTARGET Control Option value specified set to LOCAL.

## 1.73 TSS0-ES-000730 CA-TSS User ACIDs and Control ACIDs must have the NAME field completed. (Manual)

Level: CAT III

Review all ACID definitions and ensure the NAME field is completed. Evaluate the
impact of correcting the deficiency. Develop a plan of action and implement.

## 1.74 TSS0-ES-000740 The CA-TSS PASSWORD(NOPW) option must not be specified for any ACID type. (Manual)

Level: CAT I

Review definition of all ACID types (including USER, DCA, VCA, ZCA, LSCA, SCA, and
MSCA) except for structure ACIDS such as: DEPARTMENT, DIVISION, ZONE,
GROUP, and PROFILE to ensure that all ACIDs specify a password.
The following command is an example of how this can be corrected.
TSS REPLACE(user_ACID) PASSWORD(Text4Pwd,60

## 1.75 TSS0-ES-000750 Interactive ACIDs defined to CA-TSS must have the required fields completed. (Manual)

Level: CAT III

Review all interactive ACID definitions to ensure required information is provided.
Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes as required according to the following:
FIELD DESCRIPTION VALUE
FACILITY Validated facilities to use BATCH, TSO, NCPASS, or other interactive Facility
PASSWORD logon password must have a value
INSTDATA Installation data optional
PROFILE Profile(s) optional
TSOLPROC Default TSO logon PROC optional for TSO users
TSOLACCT Default TSO logon account may be required
for a fee for service.

## 1.76 TSS0-ES-000770 CA-TSS Batch ACID(s) submitted through RJE and NJE must be sourced. (Manual)

Level: CAT II

Ensure that all static batch ACIDs (ACIDs whose passwords never change) originating
from a physical reader, RJE, or NJE are sourced to those readers such as (INTRDR,
N12.IR, etc.) with the appropriate source Syntax. Example: TSS ADD(batch-acid)
SOURCE(device)
Develop a plan of action and implement the changes as specified.

## 1.77 TSS0-ES-000780 IBM z/OS DASD management ACIDs must be properly defined to CA-TSS. (Manual)

Level: CAT II

Define all batch ACIDs to the BATCH facility.

## 1.78 TSS0-ES-000790 CA-TSS user accounts must uniquely identify system users. (Manual)

Level: CAT II

Identify user accounts defined to the ESM that are being shared among multiple users.
This may require interviews with appropriate system-level support personnel. Remove
the shared user accounts from the ESM.

## 1.79 TSS0-ES-000800 CA-TSS security administrator must develop a process to suspend userids found inactive for more than 35 days. (Manual)

Level: CAT II

Develop a procedure to check all userids for inactivity of more than "35" days. If found,
the information system security officer (ISSO) must suspend an account, but not delete
it until it is verified by the local ISSO that the user no longer requires access. If
verification is not received within "60" days, the account may be deleted.

## 1.80 TSS0-ES-000810 The CA-TSS INACTIVE Control Option must be properly set. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to set the INACTIVE Control Option to a value of "0" days and proceed
with the change.
The INACTIVE Control Option value is set properly with the command:
TSS MODIFY INACTIVE(0)

## 1.81 TSS0-ES-000820 The CA-TSS AUTOERASE Control Option must be set to ALL for all systems. (Manual)

Level: CAT II

Configure the AUTOERASE control option is set to (ALL) for all systems to erase all
residual information on DASD. Evaluate the impact associated with implementation of
the control option. Develop a plan of action to set the AUTOERASE control option to
(ALL) for all systems and implement.

## 1.82 TSS0-ES-000830 CA-TSS DOWN Control Option values must be properly specified. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting as specified below and proceed
with the change.
Setting if ONLY systems personnel are defined in SYS1.UADS: DOWN(BW,SB,TN,OW)
Setting if any non-systems personnel are defined in SYS1.UADS:
DOWN(BW,SB,TW,OW)

## 1.83 TSS0-ES-000840 The CA-TSS Facility Control Option must specify the sub option of MODE=FAIL. (Manual)

Level: CAT I

Evaluate the impact associated with implementation of the Facility Control Option
MODE sub-option. Develop a plan of action to implement the Facility Control Option
MODE sub-option setting to "MODE=FAIL" and proceed with the change.

## 1.84 TSS0-ES-000850 CA-TSS ACID creation must use the EXP option. (Manual)

Level: CAT II

Ensure procedures to create New Acids include the "EXP" option.
Example:

```text
TSS CREATE(USER02) NAME('ANDY POE')
TYPE(USER)
DEPARTMENT(PAYDEPT)
PASSWORD(INITIAL,60,EXP)
FACILITY(TSO)
```

## 1.85 TSS0-ES-000860 The CA-TSS SUBACID Control Option must be set to U,8. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting to "SUBACID(U,8)", and proceed
with the change.

## 1.86 TSS0-ES-000870 CA-TSS must use propagation control to eliminate ACID inheritance. (Manual)

Level: CAT II

Ensure an associated ACID exists for all batch jobs and propagation control is being
used. Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes as required.
The following Example shows the CONTROL-M STC ACID being owned to the
PROPCNTL resource class:
TSS ADD(deptacid) PROPCNTL(control-m-acid)

## 1.87 TSS0-ES-000880 IBM z/OS scheduled production batch ACIDs must specify the CA-TSS BATCH Facility, and the Batch Job Scheduler must be authorized to the Scheduled production CA-TSS batch ACID. (Manual)

Level: CAT II

Ensure associated ACIDs exist for all batch jobs and documentation justifying access to
system resources is maintained and filed with the ISSO. Evaluate the impact of
correcting the deficiency. Develop a plan of action and implement the required changes.

## 1.88 TSS0-ES-000890 CA-TSS ADMINBY Control Option must be set to ADMINBY. (Manual)

Level: CAT II

Ensure ADMINBY control option is set to "ADMINBY" to record who when and where
information in the ACID security record for administrative changes.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting "ADMINBY" and proceed with the
change.

## 1.89 TSS0-ES-000900 CA-TSS LOG Control Option must be set to (SMF,INIT, SEC9, MSG). (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting as specified below and proceed
with the change.
LOG(SMF,INIT, SEC9, MSG)

## 1.90 TSS0-ES-000910 CA-TSS MSCA ACID password changes must be documented in the change log. (Manual)

Level: CAT II

Ensure that the MSCA password changes are documented with comments in the TSS
Recovery file. The TSS Recovery file will be of sufficient size to ensure that the change
is documented.

## 1.91 TSS0-ES-000920 The IBM z/OS IEASYMUP resource must be protected in accordance with proper security requirements. (Manual)

Level: CAT II

Ensure that the System level symbolic resources are defined to the FACILITY resource
class and protected. UPDATE access to the System level symbolic resources are
limited to System Programmers, DASD Administrators, and/or Tape Library personnel.
All access is logged. Ensure the guidelines for the resources and/or generic equivalent
are followed.
Limit access to the IEASYMUP resources to above personnel with UPDATE and/or
greater access.
The following commands are provided as a sample for implementing resource controls:

```text
TSS ADD(ADMIN) IBMFAC(IEASYMUP)
TSS PERMIT(<dasdsmpl>) IBMFAC(IEASYMUP) ACC(U) ACTION(AUDIT)
TSS PERMIT(<syspsmpl>) IBMFAC(IEASYMUP) ACC(U) ACTION(AUDIT)
TSS PERMIT(<tapesmpl>) IBMFAC(IEASYMUP) ACC(U) ACTION(AUDIT)
```

## 1.92 TSS0-ES-000930 CA-TSS Default ACID must be properly defined. (Manual)

Level: CAT II

Ensure the default STC ACID is defined in accordance with the following restrictions.
Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes as specified.
All STCs not defined to TSS will fail upon initiation. The following command may be
used to associate all undefined STCs with a default action of FAIL:
TSS ADD(STC) PROCNAME(DEFAULT) ACID(FAIL)
If a valid requirement exists to establish a default STC, the following restrictions also
apply:
a. The ISSO will maintain the written request, justification, and authorization.
b. The STC's ACID will have no other facilities permitted to it.
c. The STC's ACID will have a permission of DSN(*****) ACCESS(NONE).
TSS PERMIT(stc-acid) DSN(*****) ACCESS(NONE)
d. The STC's ACID will not have any permission to the resources available to TSS.
e. The STC's ACID will be sourced to the internal reader:
ADD(stc-acid) SOURCE(INTRDR)
f. An entry will be made in the STC table identifying the default ACID name as follows
("stc-acid" site defined):
TSS ADD(STC) PROCNAME(DEFAULT) ACID(stc-acid)

## 1.93 TSS0-ES-000940 The CA-TSS BYPASS attribute must be limited to trusted STCs only. (Manual)

Level: CAT I

Review the STC record for ACIDs with the BYPASS attribute. Ensure only those trusted
STCs that are listed in the IBM z/OS MVS Initialization and Tuning Reference, have
been granted this authority. Evaluate the impact of correcting the deficiency. Develop a
plan of action and implement the changes.
Trusted STCs:
While the actual list may vary based on local site requirements and software
configuration, the started tasks listed in the IBM z/OS MVS Initialization and Tuning
Reference is an approved list of started tasks that may be considered trusted started
procedures.
Guidelines for reference:
Assign the TRUSTED attribute when one of the following conditions applies:
-The started procedure or address space creates or accesses a wide variety of
unpredictably named data sets within your installation.
-Insufficient authority to an accessed resource might risk an unsuccessful IPL or other
system problem.
-Avoid assigning TRUSTED to a z/OS started procedure or address space unless it is
listed here or you are instructed to do so by the product documentation.
Additionally external security managers are candidates for trusted attribute. Any other
started tasks not; listed or not covered by the guidelines are a finding unless approval
by the Authorizing Official AO.

## 1.94 TSS0-ES-000950 CA-TSS MSCA ACID must perform security administration only. (Manual)

Level: CAT II

The ISSO will review the MSCA and ensure access granted is limited to those
resources necessary to support the security administration function. Evaluate the impact
of correcting the deficiency and develop a plan of action to implement the changes.
Below is an example of allowed setup for MSCA account and authorities. "MSCA" as
the Accessorid is merely an example here, which is site determined. List is not all
inclusive. The primary SCA for the domain will be listed within the "NAME" field since
they are responsible for the MSCA ACID.
ACCESSORID = MSCA NAME = "primary SCA"
TYPE = MASTER
FACILITY = BATCH
PROFILES = SECURID
ATTRIBUTES = AUDIT,CONSOLE,NOATS
data set = %. *.
data set = ***** +.
VOLUMES = *(G)
XA data set = SYS3.TSS.BACKUP
ACCESS = UPDATE
ACTION = AUDIT
----------- ADMINISTRATION AUTHORITIES
RESOURCE = ALL
ACCESS = ALL
ACID = ALL
FACILITIES = ALL
LIST DATA = ALL,PROFILES,PASSWORD,SESSKEY
MISC1 = ALL
MISC2 = ALL
MISC4 = ALL
MISC8 = ALL
MISC9 = ALL
NOTE 1: Update access to the backup security database is required by the MSCA
account anytime the ISSO needs to run/submit the TSS Utility called TSSFAR. MSCA
account may from time to time be required to have additional access for the period of
project such as Extending the Security Database.
NOTE 2: MSCA account must be used for such items as: TSSFAR, EXTENDING
Security Database, creating SCA/LSCA accounts, working with LSCA accounts
(scoping, admin rights, etc). Most often the ISSO staff will utilize their normal SCA
account. The MSCA account will not be anyone's primary security administrative
account.
NOTE 3: MSCA account must be limited in access, to least privileged access of
resources required to function.
NOTE 4: If running Quest NC-Pass, validate in ZNCP0020 that the MSCA ACID has the
FACILITY of NCPASS and SECURID resource in the ABSTRACT resource class.

## 1.95 TSS0-ES-000960 CA-TSS ACIDs granted the CONSOLE attribute must be justified. (Manual)

Level: CAT I

Review all ACIDs with the CONSOLE attribute. Ensure access is limited to authorized
SCA security administrators only. Evaluate the impact of correcting the deficiency.
Develop a plan of action and implement the changes. Ensure documentation providing
justification for access is maintained and filed with the ISSO.

## 1.96 TSS0-ES-000970 CA-TSS ACIDs defined as security administrators must have the NOATS attribute. (Manual)

Level: CAT II

Review all security administrator ACIDs. Ensure the "NOATS" attribute has been
assigned. Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes.
NOTE: The NOATS attribute may be added to an ACID or an ACID's PROFILE.
The following command may be issued to determine if the NOATS attribute is defined to
an ACID or an ACID's PROFILE:
tss list() data(basic,profile)

## 1.97 TSS0-ES-000990 CA-TSS VTHRESH Control Option values specified must be set to (10,NOT,CAN). (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option setting to "VTHRESH(10,NOT,CAN)", and
proceed with the change.

## 1.98 TSS0-FT-000010 IBM z/OS FTP.DATA configuration statements must have a proper banner statement with the Standard Mandatory DOD Notice and Consent Banner. (Manual)

Level: CAT II

Ensure the BANNER statement in the FTP Data configuration file specifies an HFS file
or z/OS data set that contains a logon banner. The below banner is mandatory and
deviations are not permitted except as authorized in writing by the DOD chief
information officer. The thrust of this new policy is to make it clear that there is no
expectation of privacy when using DOD information systems and all use of DOD
information systems is subject to searching, auditing, inspecting, seizing, and
monitoring, even if some personal use of a system is permitted:
STANDARD MANDATORY DOD NOTICE AND CONSENT BANNER
You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the
following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG
authorized purpose.

## 1.99 TSS0-FT-000020 IBM z/OS SMF recording options for the FTP server must be configured to write SMF records for all eligible events. (Manual)

Level: CAT II

Configure SMF options to conform to the specifications in the FTPDATA Configuration
Statements below or that they are commented out.
SMF TYPE119
SMFJES TYPE119
SMFSQL TYPE119
SMFAPPE [Not coded or commented out]
SMFDEL [Not coded or commented out]
SMFEXIT [Not coded or commented out]
SMFLOGN [Not coded or commented out]
SMFREN [Not coded or commented out]
SMFRETR [Not coded or commented out]
SMFSTOR [Not coded or commented out]
The FTP Server can provide audit data in the form of SMF records. SMF record type
119, the TCP/IP Statistics record, can be written with the following subtypes:
70 - Append
70 - Delete and Multiple Delete
72 - Invalid Logon Attempt
70 - Rename
70 - Get (Retrieve) and Multiple Get
70 - Put (Store and Store Unique) and Multiple Put
SMF data produced by the FTP Server provides transaction information for both
successful and unsuccessful FTP commands. This data may provide valuable
information for security audit activities. Type 119 records use a more standard format
and provide more information.

## 1.100 TSS0-FT-000030 CA-TSS permission bits and user audit bits for HFS objects that are part of the FTP server component must be properly configured. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
configure the UNIX permission bits and user audit bits on the HFS directories and files
for the FTP Server to conform to the specifications in the table below:

```text
FTP Server HFS Object Security Settings
File Permission Bits User Audit Bits
/usr/sbin/ftpd 1740 fff
/usr/sbin/ftpdns 1755 fff
/usr/sbin/tftpd 0644 faf
/etc/ftp.data 0744 faf
/etc/ftp.banner 0744 faf
```

The /usr/sbin/ftpd and /usr/sbin/ftpdns objects are symbolic links to
/usr/lpp/tcpip/sbin/ftpd and /usr/lpp/tcpip/sbin/ftpdns respectively. The permission and
user audit bits on the targets of the symbolic links must have the required settings.
The TFTP Server does not perform any user identification or authentication, allowing
any client to connect to the TFTP Server. Due to this lack of security, the TFTP Server
will not be used. The TFTP Client is not secured from use.
The /etc/ftp.data file may not be the configuration file the server uses. It is necessary to
check the SYSFTPD DD statement in the FTP started task JCL to determine the actual
file.
The /etc/ftp.banner file may not be the banner file the server uses. It is necessary to
check the BANNER statement in the FTP Data configuration file to determine the actual
file.
The following represents a hierarchy for permission bits from least restrictive to most
restrictive:
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r--
1 --x
0 --- (most restrictive)
The possible audit bits settings are as follows:
f log for failed access attempts
a log for failed and successful access
• no auditing
Some of the files listed above (e.g., /etc/ftp.data) are not used in every configuration.
While the absence of a file is generally not a security issue, the existence of a file that
has not been properly secured can often be an issue. Therefore, all files that do exist
should have the specified permission and audit bit settings.
The following commands can be used (from a user account with an effective UID(0)) to
update the permission bits and audit bits:

```text
chmod 1740 /usr/lpp/tcpip/sbin/ftpd
chaudit rwx=f /usr/lpp/tcpip/sbin/ftpd
chmod 1755 /usr/lpp/tcpip/sbin/ftpdns
chaudit rwx=f /usr/lpp/tcpip/sbin/ftpdns
chmod 0744 /etc/ftp.data
chaudit w=sf,rx+f /etc/ftp.data
chmod 0744 /etc/ftp.banner
chaudit w=sf,rx+f /etc/ftp.banner
```

## 1.101 TSS0-FT-000040 IBM z/OS data sets for the FTP server must be properly protected. (Manual)

Level: CAT II

Review the data set access authorizations defined to the ACP for the FTP.DATA and
FTP.BANNER files. Configure these data sets to be protected as follows:

## 1.102 TSS0-FT-000050 IBM z/OS FTP Control cards must be properly stored in a secure PDS file. (Manual)

Level: CAT II

Make sure that the FTP control Cards for each FTP are stored in a secure PDS and that
they are not placed in the JCL libraries or in the in-stream JCL for each FTP.

## 1.103 TSS0-FT-000060 IBM z/OS user exits for the FTP server must not be used without proper approval and documentation. (Manual)

Level: CAT II

Review the configuration statements in the FTP.DATA file. Review the FTP daemon
STEPLIB, system Linklist, and Link Pack Area libraries. If FTP Server exits are enabled
or present, and have not been approved by the site ISSM and not securely written and
implemented by the site systems programmer, they should not be installed. Verify that
none of the following exits are installed unless they have met the requirements listed
above:
FTCHKCMD
FTCHKIP
FTCHKJES
FTCHKPWD
FTPOSTPR
FTPSMFEX

## 1.104 TSS0-FT-000070 The IBM z/OS FTP server daemon must be defined with proper security parameters. (Manual)

Level: CAT II

Configure FTP daemon with the following items:
-The FTP daemon is started from a JCL procedure library defined to JES2.
NOTE: The JCL member is typically named FTPD.
-The FTP daemon ACID is FTPD.
-The FTPD ACID has the STC facility.
-The FTPD ACID has the following z/OS UNIX attributes:
UID(0), HOME directory '/', shell program /bin/sh.
For example:

```text
TSS CREATE(FTPD) TYPE(USER) NAME(FTPD)
DEPT(existing-dept) FACILITY(STC) PASSWORD(password,0)
TSS ADD(FTPD) DFLTGRP(STCTCPX) GROUP(STCTCPX)
TSS ADD(FTPD) SOURCE(INTRDR)
TSS ADD(FTPD) UID(0) HOME(/) OMVSPGM(/bin/sh)
TSS ADD(FTPD) MASTFAC(TCP)
TSS ADD(STC) PROCNAME(FTPD) ACID(FTPD)
TSS PERMIT(FTPD) IBMFAC(BPX.DAEMON) ACCESS(READ)
TSS PERMIT(FTPD) IBMFAC(BPX.POE) ACCESS(READ)
TSS PERMIT(FTPD) SERVAUTH(EZB.STACKACCESS.)ACCESS(READ)
```

## 1.105 TSS0-FT-000080 IBM z/OS FTP.DATA configuration for the FTP server must have the INACTIVE statement properly set. (Manual)

Level: CAT II

Code the FTPD configuration file to include the INACTIVE statement with a value
between "1" and "600".

## 1.106 TSS0-FT-000090 IBM z/OS startup parameters for the FTP server must have the INACTIVE statement properly set. (Manual)

Level: CAT II

Review the FTP daemon's started task JCL. Ensure that the ANONYMOUS and
INACTIVE startup parameters are not specified and configuration file names are
specified on the appropriate DD statements.
The FTP daemon program can accept parameters in the JCL procedure that is used to
start the daemon. The ANONYMOUS and ANONYMOUS= keywords are designed to
allow anonymous FTP connections. The INACTIVE keyword is designed to set the
timeout value for inactive connections. Control of these options is recommended
through the configuration file statements rather than the startup parameters.
The systems programmer responsible for supporting ICS will ensure that the startup
parameters for the FTP daemon does not include the ANONYMOUS, ANONYMOUS=,
or INACTIVE keywords.
During initialization the FTP daemon searches multiple locations for the TCPIP.DATA
and FTP.DATA files according to fixed sequences. In the daemon's started task JCL,
Data Definition (DD) statements will be used to specify the locations of the files. The
SYSTCPD DD statement identifies the TCPIP.DATA file and the SYSFTPD DD
statement identifies the FTP.DATA file.
The systems programmer responsible for supporting ICS will ensure that the FTP
daemon's started task JCL specifies the SYSTCPD and SYSFTPD DD statements for
configuration files.

## 1.107 TSS0-FT-000100 IBM z/OS FTP.DATA configuration statements for the FTP server must specify the Standard Mandatory DoD Notice and Consent Banner statement. (Manual)

Level: CAT II

Code the FTPD configuration file to include the BANNER statement that points to the
Standard Mandatory DoD Notice and Consent Banner statement.

## 1.108 TSS0-FT-000120 The IBM z/OS TFTP server program must be properly protected. (Manual)

Level: CAT II

Evaluate the impact of implementing the following change. Develop a plan of action and
implement the change as required. Ensure that the EZATD program and its alias
TFTPD are defined to CA-TSS and no access to the program resources TFTPD and
EZATD is permitted. The following commands provide a sample of how to protect the
TFTP server program by assigning ownership and no permissions: TSS ADD(ADMIN)
PROGRAM(TFTPD,EZATD)

## 1.109 TSS0-FT-000130 IBM z/OS FTP.DATA configuration statements for the FTP Server must be specified in accordance with requirements. (Manual)

Level: CAT II

Configure the FTP configuration to include the UMASK statement with a value of "077".
If the FTP Server requires a UMASK value less restrictive than "077", requirements
should be justified and documented with the ISSO.

## 1.110 TSS0-IC-000010 IBM Integrated Crypto Service Facility (ICSF) Configuration parameters must be correctly specified. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control options. Develop a
plan of action to implement the control options for CSFPRMxx as specified below:
REASONCODES(ICSF)
COMPAT(NO)
SSM(NO)
SSM can be dynamically set by defining the CSF.SSM.ENABLE SAF profile within the
XFACILIT resource
Class. This profile must limited to authorized personnel.

```text
CHECKAUTH(YES)
FIPSMODE(YES,FAIL(YES))
AUDITKEYLIFECKDS (TOKEN(YES),LABEL(YES)).
AUDITKEYLIFEPKDS (TOKEN(YES),LABEL(YES)).
AUDITKEYLIFETKDS (TOKENOBJ(YES),SESSIONOBJ(YES)).
AUDITKEYUSGCKDS (TOKEN(YES),LABEL(YES),INTERVAL(n)).
AUDITKEYUSGPKDS (TOKEN(YES),LABEL(YES),INTERVAL(n)).
AUDITPKCS11USG (TOKENOBJ(YES),SESSIONOBJ(YES),NOKEY(YES),INTERVAL(n)).
```

DEFAULTWRAP -This parameter can be determined by the site. ENHANCED wrapping
specifies the new X9.24 compliant CBC wrapping is used.
If DEFAULTWRAP is not specified, the default wrapping
method will be ORIGINAL for both internal and external tokens. Starting with ICSF
FMID HCR77C0, the value for this option can be updated without restarting ICSF by
using either the SETICSF command or the ICSF Multi-Purpose service. This access
must be restricted to appropriate personnel.
Note: Other options may be site defined.

## 1.111 TSS0-IC-000020 IBM Integrated Crypto Service Facility (ICSF) install data sets are not properly protected. (Manual)

Level: CAT II

Ensure that update and allocate access to IBM Integrated Crypto Service Facility (ICSF)
install data sets is limited to System Programmers only, and all update and allocate
access is logged. Read access can be given to Auditors and any other users that have
a valid requirement to utilize these data sets.
The installing Systems Programmer will identify and document the product data sets
and categorize them according to who will have update and alter access and if required
that all update and allocate access is logged. He will identify if any additional groups
have update access for specific data sets, and once documented he will work with the
IAO to see that they are properly restricted to the ACP (Access Control Program) active
on the system.
Data sets to be protected will be:
SYS1.CSF
The following commands are provided as a sample for implementing data set controls:

```text
TSS PERMIT(syspaudt) DSN(SYS1.CSF.) ACCESS(R)
TSS PERMIT(tstcaudt) DSN(SYS1.CSF.) ACCESS(R)
TSS PERMIT(icsfusrs) DSN(SYS1.CSF.) ACCESS(R)
TSS PERMIT(syspaudt) DSN(SYS1.CSF.) ACCESS(ALL) ACTION(AUDIT)
TSS PERMIT(tstcaudt) DSN(SYS1.CSF.) ACCESS(ALL) ACTION(AUDIT)
```

## 1.112 TSS0-IC-000030 IBM Integrated Crypto Service Facility (ICSF) STC data sets must be properly protected. (Manual)

Level: CAT II

The ISSO will ensure that WRITE and/or greater access to IBM Integrated Crypto
Service Facility (ICSF) STC and/or batch data sets are limited to system programmers
and ICSF STC and/or batch jobs only. READ access can be given to auditors at the
ISSO's discretion.
The installing systems programmer will identify and document the product data sets and
categorize them according to who will have what type of access and if required which
type of access is logged. The installing systems programmer will identify any additional
groups requiring access to specific data sets, and once documented the installing
systems programmer will work with the ISSO to see that they are properly restricted to
the ACP (Access Control Program) active on the system.
(Note: The data sets and/or data set prefixes identified below are examples of a
possible installation. The actual data sets and/or prefixes are determined when the
product is actually installed on a system through the product's installation guide and can
be site specific.)
The data sets to be protected are identified in the data set referenced in the CSFPARM
DD statement of the ICSF started task(s) and/or batch job(s); the entries for CKDSN
and PKDSN specify the data sets.
Note: Currently on most CSD systems, the CKDSN specifies SYS3.CSF.CKDS and
PKDSN specifies SYS3.CSF.PKDS.
The following commands are provided as a sample for implementing data set controls:

```text
TSS PERMIT(audtaudt) DSN(SYS3.CDS.) ACCESS(R)
TSS PERMIT(syspaudt) DSN(SYS3.CDS.) ACCESS(R)
TSS PERMIT(tstcaudt) DSN(SYS3.CDS.) ACCESS(R)
TSS PERMIT(icsfstc) DSN(SYS3.CDS.) ACCESS(R)
TSS PERMIT(syspaudt) DSN(SYS3.CDS.) ACCESS(ALL)
TSS PERMIT(tstcaudt) DSN(SYS3.CDS.) ACCESS(ALL)
TSS PERMIT(icsfstc) DSN(SYS3.CDS.) ACCESS(ALL)
```

## 1.113 TSS0-IC-000040 IBM Integrated Crypto Service Facility (ICSF) Started Task name is not properly identified / defined to the system ACP. (Manual)

Level: CAT II

The Systems Programmer and IAO will ensure that the started task for IBM Integrated
Crypto Service Facility (ICSF) Started Task(s) is properly Identified / defined to the
System ACP.
If the product requires a Started Task, verify that it is properly defined to the System
ACP with the proper attributes.
Most installation manuals will indicate how the Started Task is identified and any
additional attributes that must be specified. Define the started task userid CSFSTART
for IBM Integrated Crypto Service Facility (ICSF).
Example:

```text
TSS CRE(CSFSTART) DEPT(Dept) NAME('ICSF STC') -
        FAC(STC) PASSWORD(password,0) -
        SOURCE(INTRDR)
```

## 1.114 TSS0-IC-000050 IBM Integrated Crypto Service Facility (ICSF) Started task(s) must be properly defined to the Started Task Table ACID for Top Secret. (Manual)

Level: CAT II

The IBM Integrated Crypto Service Facility (ICSF) system programmer and the IAO will
ensure that a product's started task(s) is (are) properly identified and/or defined to the
System ACP.
A unique ACID must be assigned for the IBM Integrated Crypto Service Facility (ICSF)
started task(s) thru a corresponding STC table entry.
The following sample set of commands is shown here as a guideline:

```text
TSS ADD(STC) PROCNAME(CSFSTART) ACID(CSFSTART)
```

## 1.115 TSS0-IC-000060 ICSF resource class(es) must be properly owned in accordance with security requirements. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The TSS Command WHOOWNS should identify any missing resource classes.
The ADDTO (RDT) can be used to define resources to the Resource Descriptor Table.
Ex. TSS ADDTO(RDT) RESCLAS(CRYPTOZ) ACLS6(READ)
Use the ADDTO command function to assign CRYPTOZ appropriate resource
ownership.

## 1.116 TSS0-IC-000070 ICSF resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure ICSF access for resources in accordance with Site Security Plan.

## 1.117 TSS0-JS-000010 IBM z/OS JES2.** resource must be properly protected in the CA-TSS database. (Manual)

Level: CAT II

The JES2. resource must be owned in the OPERCMDS class.
NOTE: JES2 is typically the name of the JES2 subsystem. Refer to the SUBSYS report
and locate the entry with the description of PRIMARY JOB ENTRY SUBSYSTEM. The
SUBSYSTEM NAME of this entry is the name of the JES2 subsystem.
Extended MCS support allows the installation to control the use of JES2 system
commands through the ACP. These commands are subject to various types of potential
abuse. For this reason, it is necessary to place restrictions on the JES2 system
commands that can be entered by particular operators. To control access to JES2
system commands, the following recommendations will be applied when implementing
security:
For Example:
The following command may be used to establish default protection for JES2 system
commands defined to the OPERCMDS resource class:
TSS ADDTO(deptacid) OPERCMDS(JES2.)

## 1.118 TSS0-JS-000020 IBM z/OS RJE workstations and NJE nodes must be controlled in accordance with STIG requirements. (Manual)

Level: CAT II

Ensure associated USERIDs exist for all RJE/NJE sources and review the
authorizations for these remote facilities. Develop a plan of action and implement the
changes as required by the OS/390 STIG.

## 1.119 TSS0-JS-000030 IBM z/OS JES2 input sources must be controlled in accordance with the proper security requirements. (Manual)

Level: CAT II

Review the following resources in the JESINPUT resource class:
INTRDR (internal reader for batch jobs)
nodename (NJE node)
OFFn.* (spool offload receiver)
Rnnnn (RJE workstation)
RDRnn (local card reader)
STCINRDR (internal reader for started tasks)
TSUINRDR (internal reader for TSO logons)
Note: If any of the following are not defined within the JES2 parameters, the resource in
the JESINPUT resource class does not have to be defined.
Note 1: Nodename is the NAME parameter in the NODE statement. Review the JES2
parameters for NJE node definitions by searching for "NODE(" in the report.
Note 2: OFFn, where n is the number of the offload receiver. Review the JES2
parameters for spool offload receiver definitions by searching for "OFF(" in the report.
Note 3: Rnnnn, where nnnn is the number of the remote workstation. Review the JES2
parameters for RJE node definitions by searching for "RMT(" in the report.
Note 4: RDRnn, where nn is the number of the reader. Review the JES2 parameters for
reader definitions by searching for "RDR(" in the report.
Ensure all of the defined resources above are owned by generic and/or fully qualified
entries in the JESINPUT resource class.
For Example:
The following commands may be used to establish default protection for resources
defined to the JESINPUT resource class:
TSS ADDTO(deptacid) JESINPUT(OFFn.)
Grant read access to authorized users for each of the resources defined to the
JESINPUT resource class.
The following is an example of granting operators with a profile ACID of jesopracid
permission to restore jobs into any SPOOL off load processor after obtaining permission
from the ISSO:
TSS PERMIT(jesopracid) JESINPUT(OFF*.) ACCESS(READ) ACTION(AUDIT)
The resource definition should be generic if all of the resources of the same type have
identical access controls (e.g., if all off load receivers are equivalent).

## 1.120 TSS0-JS-000040 IBM z/OS JES2 input sources must be properly controlled. (Manual)

Level: CAT II

Configure access authorization for resources defined to the JESINPUT resource class
to be restricted to the appropriate personnel.
Grant read access to authorized users for each of the following input sources:
INTRDR
nodename
OFFn.*
OFFn.JR
OFFn.SR
Rnnnn.RDm
RDRnn
STCINRDR
TSUINRDR and/or TSOINRDR
The resource definition will be generic if all of the resources of the same type have
identical access controls (e.g., if all off load receivers are equivalent). The default
access will be NONE except for sources that are permitted to submit jobs for all users.
Those resources may be defined as either NONE or READ.

## 1.121 TSS0-JS-000050 IBM z/OS JES2 output devices must be controlled in accordance with the proper security requirements. (Manual)

Level: CAT II

Ensure the following items are in effect:
-The JES2. resource is owned in the WRITER resource class.
For Example:
The following command may be used to establish default protection for resources
defined to the WRITER resource class:
TSS ADDTO(deptacid) WRITER(JES2.)
-The ownership of all WRITER resources is appropriate.
Grant read access to authorized users for each of the following WRITER resource class
output destinations:
JES2.LOCAL.devicename
JES2.LOCAL.OFF*.JT
JES2.LOCAL.OFF*.ST
JES2.LOCAL.PRT*
JES2.LOCAL.PUN*
JES2.NJE.nodename
JES2.RJE.devicename
The following is an example of granting operators with a profile ACID of jesopracid
permission to off load SYSOUT data sets into any SPOOL off load processor after
obtaining permission from the ISSO:
TSS PERMIT(jesopracid) WRITER(JES2.LOCAL.OFF*.ST) -
ACCESS(READ) ACTION(AUDIT)
The resource definition should be generic if all of the resources of the same type have
identical access controls (e.g., if all off load transmitters are equivalent).

## 1.122 TSS0-JS-000060 IBM z/OS JES2 output devices must be properly controlled for classified systems. (Manual)

Level: CAT II

Configure access authorization for resources defined to the WRITER resource class to
be restricted to the operators and system programmers on a classified system only.
Define resources in the ACP's respective WRITER class for each of the following output
destinations:

```text
JES2.LOCAL.devicename
JES2.LOCAL.OFFn.*
JES2.LOCAL.OFFn.JT
JES2.LOCAL.OFFn.ST
JES2.LOCAL.PRTn
JES2.LOCAL.PUNn
JES2.NJE.nodename
JES2.RJE.devicename
```

The resource definition will be generic if all of the resources of the same type have
identical access controls (e.g., if all off load transmitters are equivalent). If all users are
permitted to route output to a specific destination, the resource controlling it may be
defined with a default access of either NONE or READ. Otherwise it will be defined with
a default access of NONE.

## 1.123 TSS0-JS-000070 IBM z/OS JESSPOOL resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Review the JES2 parameters to determine the localnodeid by searching for OWNNODE
in the NJEDEF statement, and then searching for NODE(nnnn) (where nnnn is the
value specified by OWNNODE). The NAME parameter value specified on this NODE
statement is the localnodeid.
The following command may be used to establish default protection for resources
defined to the JESSPOOL resource class:
TSS ADDTO(deptacid) JESSPOOL(localnodeid.)
Due to the protection established with the previous command, the following command
should be issued to ensure users are able to access their own spool data:
TSS PERMIT(ALL) JESSPOOL(localnodeid.%) ACCESS(ALL)

## 1.124 TSS0-JS-000080 IBM z/OS JESNEWS resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure access authorization to the JES2.UPDATE.JESNEWS resource in the
OPERCMDS class to restrict CONTROL access to the appropriate personnel (i.e.,
users responsible for maintaining the JES News data set) and ensure all access is
logged.
NOTE: JES2 is typically the name of the JES2 subsystem. Refer to the SUBSYS report
and locate the entry with the description of PRIMARY JOB ENTRY SUBSYSTEM. The
SUBSYSTEM NAME of this entry is the name of the JES2 subsystem.
For example:
The following command example may be used to allow all valid TOP SECRET users
read access to the JES News data set:

```text
TSS PERMIT(ALL) JESSPOOL(localnodeid.jesid.$JESNEWS.*.*.JESNEWS) -ACCESS(READ)
```

The following is a sample command to allow production control personnel with a profile
ACID of prodacid to update the JES News data set:

```text
TSS PERMIT(prodacid) OPERCMDS(JES2.UPDATE.JESNEWS) -
ACCESS(CONTROL) ACTION(AUDIT)
```

## 1.125 TSS0-JS-000090 IBM z/OS JESTRACE and/or SYSLOG resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure the access authorization for resources defined to the JESTRACE and
SYSLOG resources in the JESSPOOL resource class to be restricted to the appropriate
personnel.
Review the following resources defined to the JESSPOOL resource class:

```text
localnodeid.JES2.$TRCLOG.taskid.*.JESTRACE localnodeid.+MASTER+.SYSLOG.jobid.*.SYSLOG or localnodeid.+BYPASS+.SYSLOG.jobid.*.SYSLOG
```

NOTE: These resource profiles may be more generic as long as they pertain directly to
the JESTRACE and SYSLOG data sets. For example:

```text
localnodeid.JES2.$TRCLOG.
localnodeid.+MASTER+.SYSLOG. or
localnodeid.+BYPASS+.SYSLOG.
```

NOTE: Review the JES2 parameters to determine the localnodeid by searching for
OWNNODE in the NJEDEF statement, and then searching for NODE(nnnn) (where
nnnn is the value specified by OWNNODE). The NAME parameter value specified on
this NODE statement is the localnodeid. Another method is to issue the JES2 command
$D NODE,NAME,OWNNODE=YES to obtain the NAME of the OWNNODE.
Ensure that access authorization for the resources mentioned above is restricted to the
following:
-ACID(s) associated with external writer(s) can have complete access.
NOTE: An external writer is a STC that removes data sets from the JES spool. In this
case, it is responsible for archiving the JESTRACE and SYSLOG data sets. The STC
default name is XWTR and the external writer program is called IASXWR00.
-Systems personnel and security administrators responsible for diagnosing JES2 and
z/OS problems can have complete access.
-Application Development and Application Support personnel responsible for diagnosing
application problems can have READ access to the SYSLOG resource.
For Example:

```text
TSS ADD(dept-acid) JESSPOOL(localnodeid)
TSS PERMIT(<syspsmpl>) JESSPOOL(localnodeid.JES2.$TRCLOG.) ACCESS(ALL)
TSS PERMIT(<secasmpl>) JESSPOOL(localnodeid.JES2.$TRCLOG.) ACCESS(ALL)
TSS PERMIT(<syspsmpl>) JESSPOOL(localnodeid.+MASTER+.SYSLOG.) ACCESS(ALL) TSS PERMIT(<secasmpl>) JESSPOOL(localnodeid.+MASTER+.SYSLOG.) ACCESS(ALL) TSS PERMIT(<appdsmpl>) JESSPOOL(localnodeid.+MASTER+.SYSLOG.) ACCESS(READ) TSS PERMIT(<appssmpl>) JESSPOOL(localnodeid.+MASTER+.SYSLOG.) ACCESS(READ) or
TSS PERMIT(<syspsmpl>) JESSPOOL(localnodeid.+BYPASS+.SYSLOG.) ACCESS(ALL) TSS PERMIT(<secasmpl>) JESSPOOL(localnodeid.+BYPASS+.SYSLOG.) ACCESS(ALL) TSS PERMIT(<appdsmpl>) JESSPOOL(localnodeid.+BYPASS+.SYSLOG.) ACCESS(READ) TSS PERMIT(<appssmpl>) JESSPOOL(localnodeid.+BYPASS+.SYSLOG.) ACCESS(READ)
```

## 1.126 TSS0-JS-000100 IBM z/OS JES2 spool resources must be controlled in accordance with security requirements. (Manual)

Level: CAT II

Configure the following items to be in effect for JESSPOOL resources. The JESSPOOL
may have more restrictive security at the direction of the ISSO.
The JESSPOOL resources may be fully qualified, be specified as generic, or be
specified with masking as indicated below:
localnodeid.userid.jobname.jobid.dsnumber.name
localnodeid - The name of the node on which the SYSIN or SYSOUT data set currently
resides.
userid - The userid associated with the job. This is the userid used for validation
purposes when the job runs.
jobname - The name that appears in the name field of the JOB statement.
jobid - The job number JES2 assigned to the job.
dsnumber - The unique data set number JES2 assigned to the spool data set. A D is the
first character of this qualifier.
name - The name of the data set specified in the DSN= parameter of the DD statement.
If the JCL did not specify DSN= on the DD statement that creates the spool data set,
JES2 uses a question mark (?).
All users must have access to their own JESSPOOL resources. Permission can be
granted by resource permission JESSPOOL(localnodeid.%.) ACCESS(ALL). This
permission can be given to profiles, individual user, and/or the ALL record. Access to
this resource does not require logging.
Example:

```text
TSS ADDTO(deptacid) JESSPOOL(localnode.)
TSS PERMIT(ALL) JESSPOOL(localnode.%.) ACCESS(ALL)
```

The localnodeid. resource will be restricted to only system programmers, operators, and
automated operations personnel, with access of ALL. All access will be logged.
(localnodeid. resource includes all generic and/or masked permissions, example:
localnodeid.**, localnodeid.*, etc.)
Example:

```text
TSS PERMIT(syspsmpl) JESSPOOL(localnodeid.) ACCESS(ALL) ACTION(AUDIT)
```

The JESSPOOL localnodeid.userid.jobname.jobid.dsnumber.name, whether generic
and/or masked, can be made available to users, when approved by the ISSO. Access
will be identified at the minimum access for the user to accomplish the users function.
All access will be logged. An example is team members within a team, providing the
capability to view, help, and/or debug other team member jobs/processes. If frequent
situations occur where users working on a common project require selective access to
each other's jobs, then the installation may delegate to the individual users the authority
to grant access, but only with the approval of the ISSO.
Example:

```text
TSS PERMIT(Project1-profile) JESSPOOL(localnodeid.UMO) ACCESS(ALL)
```

If IBM's SDSF product is installed on the system, resources defined to the JESSPOOL
resource class control functions related to jobs, output groups, and SYSIN/SYSOUT
data sets on various SDSF panels.
CSSMTP will not be granted to the JESSPOOL resource of the high level "node." or
"localnodeid.". CSSMTP can have access to the specific approved JESSPOOL
resources, minimally qualified to the "node.userid." and all access will be logged. This
will ensure system records who (userid) sent traffic to CSSMTP, when and what
job/process.
Spooling products users (CA-SPOOL, CA View, etc.) will be restricted to
localnodeid.userid.jobname.jobid.dsnumber.name, whether generic and/or masked
when approved by the ISSO. Logging of access is not required.
The ISSO will review JESSPOOL resource rules. If a rule has been determined not to
have been used within the last two years, the rule will be removed.

## 1.127 TSS0-JS-000110 IBM z/OS JES2 system commands must be protected in accordance with security requirements. (Manual)

Level: CAT II

Extended MCS support allows the installation to control the use of JES2 system
commands through the ESM. These commands are subject to various types of potential
abuse. For this reason, it is necessary to place restrictions on the JES2 system
commands that can be entered by particular operators.
Some commands are particularly dangerous and should only be used when less drastic
options have been exhausted. Misuse of these commands can create a situation in
which the only recovery is an IPL.
To control access to JES2 system commands, apply the following:
Define the JES2.** resource in the OPERCMDS class with an access of NONE and all
access is logged.
Define the JES2 system commands as specified in the IBM z/OS JES2 Commands to
be restricted to the appropriate personnel (e.g., operations staff, systems programming
personnel, general users), as determined in the documented site security plan.
Define the JES2 system commands with proper logging as determined in the
documented site security plan.
Note: Display commands and others as deemed by the site IAW site security plan may
be allowed for all users with no logging.
Build a command file based on the referenced JES2 Command Table. A sample of the
commands in the command file is provided here:
The following is a sample command to allow operators with a profile ACID of opracid to
use the $DS command:
TSS PERMIT(opracid) OPRCMDS(JES2.DISPLAY.STC) ACCESS(READ)
The following is a sample command to allow operators with a profile ACID of opracid to
use the $DM command:
TSS PERMIT(opracid) OPERCMDS(JES2.SEND.MESSAGE) -
ACCESS(READ) ACTION(AUDIT)
The following is a sample command to allow operators with a profile ACID of opracid to
use the $B command:
TSS PERMIT(opracid) OPERCMDS(JES2.BACKSP.DEV) -
ACCESS(UPDATE) ACTION(AUDIT)
The following is a sample command to allow operators with a profile ACID of opracid to
use the $ZI command:
TSS PERMIT(opracid) OPERCMDS(JES2.HALT.INITIATOR) -
ACCESS(CONTROL) ACTION(AUDIT)
The following is a sample command to allow operators with a profile ACID of opracid to
use the $ZSPOOL command:
TSS PERMIT(opracid) OPERCMDS(JES2.HALT.SPOOL) -
ACCESS(CONTROL) ACTION(AUDIT)

## 1.128 TSS0-JS-000120 IBM z/OS Surrogate users must be controlled in accordance with proper security requirements. (Manual)

Level: CAT II

For each ACID identified in the XA ACID entries, ensure the following items are in effect
regarding ACID permissions:
-ACID permission (XA ACID) is logged (ACTION = AUDIT), at the discretion of the
ISSM/ISSO scheduling tasks may be exempted from logging.
-ACID permission (XA ACID) is logged (ACTION = AUDIT), for Privileged users (MSCA,
SCA, DCA, VCA, ZCA).
-Access authorization is restricted to scheduling tools, started tasks, or other system
applications required for running production jobs.
Other users may have minimal access required for running production jobs with
documentation properly approved and filed with the site security official (ISSM or
equivalent).
Consider the following recommendations when implementing security for Cross-
Authorized ACIDs:
Keep ACID cross authorization of ACIDs outside of those granted to the scheduling
software to a minimum number of individuals.
The simplest configuration is to have no ACID Cross Authorization except for the
appropriate Scheduling task/software for production scheduling purposes as
documented.
Temporary Cross Authorization of the production batch ACID to the scheduling tasks
may be allowed for a period for testing by the appropriate specific production Support
Team members. Authorization, eligibility, and test period is determined by site policy.
Access authorization is restricted to the minimum number of personnel required for
running production jobs. However, ACID Cross Authorization usage must not become
the default for all jobs submitted by individual userids (i.e., system programmer will use
their assigned individual userids for software installation, duties, whereas a Cross-
Authorized ACID would normally be utilized for scheduled batch production only and as
such must normally be limited to the scheduling task such as CONTROLM) and not
granted as a normal daily basis to individual users.
Grant access to the user ACID for each cross-authorized ACID required:
For Example:
TSS PERMIT(ACID) ACID(Cross-Authorized ACID) ACTION(AUDIT)
For production ACIDs being used by CONTROLM:
TSS PER(CONTROLM)ACID(production user ACID)

## 1.129 TSS0-OS-000010 Duplicated IBM z/OS sensitive utilities and/or programs must not exist in APF libraries. (Manual)

Level: CAT II

Review and ensure that duplicate sensitive utility(ies) and/or program(s) do not exist in
APF-authorized libraries. Identify all versions of the sensitive utilities contained in APF-
authorized libraries listed in the above check. In cases where duplicates exist, ensure
no exposure has been created and written justification has been filed with the ISSO.
Comparisons among all the APF libraries will be done to ensure that an exposure is not
created by the existence of identically named modules. Address any sensitive utility
concerns so that the function can be restricted as required.

## 1.130 TSS0-OS-000020 IBM z/OS required SMF data record types must be collected. (Manual)

Level: CAT II

Ensure that SMF recording options are consistent with those outlined below.
IBM SMF Records to be collected at a minimum:
0 (00) - IPL
6 (06) - External Writer/ JES Output Writer/ Print Services Facility (PSF)
7 (07) - [SMF] Data Lost
14 (0E) - INPUT or RDBACK Data Set Activity
15 (0F) - OUTPUT, UPDAT, INOUT, or OUTIN Data Set Activity
17 (11) - Scratch Data Set Status
18 (12) - Rename Non-VSAM Data Set Status
24 (18) - JES2 Spool Offload
25 (19) - JES3 Device Allocation
26 (1A) - JES Job Purge
30 (1E) - Common Address Space Work
32 (20) - TSO/E User Work Accounting
41 (29) - DIV Objects and VLF Statistics
42 (2A) - DFSMS statistics and configuration
43 (2B) - JES Start
45 (2D) - JES Withdrawal/Stop
47 (2F) - JES SIGNON/Start Line (BSC)/LOGON
48 (30) - JES SIGNOFF/Stop Line (BSC)/LOGOFF
49 (31) - JES Integrity
52 (34) - JES2 LOGON/Start Line (SNA)
53 (35) - JES2 LOGOFF/Stop Line (SNA)
54 (36) - JES2 Integrity (SNA)
55 (37) - JES2 Network SIGNON
56 (38) - JES2 Network Integrity
57 (39) - JES2 Network SYSOUT Transmission
58 (3A) - JES2 Network SIGNOFF
60 (3C) - VSAM Volume Data Set Updated
61 (3D) - Integrated Catalog Facility Define Activity
62 (3E) - VSAM Component or Cluster Opened
64 (40) - VSAM Component or Cluster Status
65 (41) - Integrated Catalog Facility Delete Activity
66 (42) - Integrated Catalog Facility Alter Activity
80 (50) - RACF/TOP SECRET Processing
81 (51) - RACF Initialization
82 (52) - ICSF Statistics
83 (53) - RACF Audit Record For Data Sets
90 (5A) - System Status
92 (5C) except subtypes 10, 11 - OpenMVS File System Activity
102 (66) - DATABASE 2 Performance
103 (67) - IBM HTTP Server
110 (6E) - CICS/ESA Statistics
118 (76) - TCP/IP Statistics
119 (77) - TCP/IP Statistics
199 (C7) - TSOMON
230 (E6) - ACF2 or as specified in ACFFDR (vendor-supplied default is 230)
231 (E7) - TSS logs security events under this record type

## 1.131 TSS0-OS-000030 IBM z/OS Session manager must properly configure wait time limits. (Manual)

Level: CAT II

Configure the session manager in use to initiate a session lock after a 15-minute period
of inactivity for all connection types.

## 1.132 TSS0-OS-000040 The IBM z/OS BPX.SMF resource must be properly configured. (Manual)

Level: CAT II

Configure Facility resource class for BPX.SMF as follows:
BPX.SMF.119.94 - READ allowed for users running the ssh, sftp, or scp client
commands.
BPX.SMF.119.96 - READ allowed for users running the scp or sftp-server server
commands.
BPX.SMF.119.97 - READ allowed for users running the scp or sftp client commands.
The following profile grants the permitted users the authority to write or test for any SMF
record being recorded. Access should be permitted as follows:
BPX.SMF - READ access only when documented and justified in Site Security Plan.
Documentation should include a reason why a more specific profile is not acceptable.

## 1.133 TSS0-OS-000050 IBM z/OS must specify SMF data options to ensure appropriate activation. (Manual)

Level: CAT II

Ensure that collection options for SMF Data are consistent with options specified below.
Review all SMF recording specifications found in SMFPRMxx members. Ensure that
SMF recording options used are consistent with those outlined below.
The settings for several parameters are critical to the collection process:
ACTIVE Activates the collection of SMF data.
MAXDORM(mmss) Specifies the amount of real time that SMF allows data to remain in
an SMF buffer before it is written to a recording data set. Use the MAXDORM
parameter to minimize the amount of data lost because of system failure. This value is
site determined and should be carefully configured.
SID Specifies the system ID to be recorded in all SMF records.
SYS(DETAIL) Controls the level of detail recorded.
SYS(INTERVAL) Ensures the periodic recording of data for long running jobs.
SYS Specifies the types and sub types of SMF records that are to be collected.
SYS(TYPE) indicates that the supplied list is inclusive (i.e., specifies the record types to
be collected). Record types not listed are not collected. SYS(NOTYPE) indicates that
the supplied list is exclusive (i.e., specifies those record types not to be collected).
Record types not listed are not collected. The site may use either form of this parameter
to specify SMF record type collection. However, at a minimum all record types are
listed.

## 1.134 TSS0-OS-000060 IBM z/OS BUFUSEWARN in the SMFPRMxx must be properly set. (Manual)

Level: CAT II

Configure the BUFUSEWARN statement in SMFPRMxx to "75" (75%) or less.

## 1.135 TSS0-OS-000070 IBM z/OS PASSWORD data set and OS passwords must not be used. (Manual)

Level: CAT II

System programmers will ensure that the old OS Password Protection is not used and
any data protected by the old OS Password technology is removed and protection is
replaced by the ACP.
Review the contents of the PASSWORD data set. Ensure that any protections it
provides are provided by the ACP and delete the PASSWORD data set.
Access to data sets on z/OS systems can be protected using the OS password
capability of MVS. This capability has been available in MVS for many years, and its
use is commonly found in data centers. Since the advent of ACPs, the use of OS
passwords for file protection has diminished, and is commonly considered archaic and
of little use. The use of z/OS passwords is not supported by all the ACPs.

## 1.136 TSS0-OS-000080 The CA-TSS database must be on a separate physical volume from its backup and recovery data sets. (Manual)

Level: CAT II

Configure the placement of ESM files are on a separate volume from its backup and
recovery data sets to provide backup and recovery in the event of physical damage to a
volume.
Identify the ESM database(s), backup database(s), and recovery data set(s). Develop a
plan to keep these data sets on different physical volumes. Implement the movement of
these critical ESM files.
File location is an often overlooked factor in system integrity. It is important to ensure
that the effects of hardware failures on system integrity and availability are minimized.
Avoid collocation of files such as primary and alternate databases. For example, the
loss of the physical volume containing the ESM database should not also cause the loss
of the ESM backup database as a result of their collocation. Files that will be
segregated from each other on separate physical volumes include, but are not limited
to, the ESM database and its alternate or backup file.

## 1.137 TSS0-OS-000090 The CA-TSS database must be backed up on a scheduled basis. (Manual)

Level: CAT II

Configure the TSS PARMLIB BACKUP parameter to include BACKUP statement with a
valid time. Additionally, configure the BACKUP parameter in the TSS Parmfile to include
BACKUP statement with a valid time for nightly backups.

## 1.138 TSS0-OS-000100 The IBM z/OS Policy Agent must be configured to deny-all, allow-by-exception firewall policy for allowing connections to other systems. (Manual)

Level: CAT II

Develop a policy application and policy agent to employ a deny-all, allow-by-exception
firewall policy for allowing connections to other systems.

## 1.139 TSS0-OS-000110 IBM z/OS must not have Inaccessible APF libraries defined. (Manual)

Level: CAT II

Review the entire list of APF authorized libraries and remove those that are no longer
valid designations.

## 1.140 TSS0-OS-000120 IBM z/OS inapplicable PPT entries must be invalidated. (Manual)

Level: CAT II

Review the PPT and define all entries associated with nonexistent or inapplicable
modules as invalidated. Nullify the invalid IEFSDPPT entry by ensuring that there is a
corresponding SCHED entry, which confers no special attributes.
Use the following recommendations and techniques to provide protection for the PPT:
Review the IEFSDPPT module and all programs that IBM has, by default, placed in the
PPT to validate their applicability to the execution system. Refer to the IBM z/OS MVS
Initialization and Tuning Reference documentation for the version and release of z/OS
installed at the individual site for the actual contents of the default IEFSDPPT.
Modules for products not in use on the system will have their special privileges explicitly
revoked. Do this by placing a PPT entry for each module in the
SYS1.PARMLIB(SCHEDxx) member, specifying no special privileges. The PPT entry
for each overridden program will be in the following format, accepting the default
(unprivileged) values for the sub parameters:
PPT PGMNAME()
Assemble documentation regarding these PPT entries, and the ISSO will keep it on file.
Include the following in the documentation:
-The product and release for which the PPT entry was made
-The last date this entry was reviewed to authenticate status
-The reason the module's privileges are being revoked

## 1.141 TSS0-OS-000130 IBM z/OS LNKAUTH=APFTAB must be specified in the IEASYSxx member(s) in the currently active parmlib data set(s). (Manual)

Level: CAT II

Configure LNKAUTH=APFTAB in the IEASYS00 member of PARMLIB.

## 1.142 TSS0-OS-000140 IBM z/OS sensitive and critical system data sets must not exist on shared DASD. (Manual)

Level: CAT II

Configure all identified volumes of shared DASD to be valid within the following.
HMC
VM
z/OS
If the shared volume(s) are valid and systems having access to these shared volume(s)
are valid, map disk/VTOC list to obtain data sets on the shared volume(s). From this list
obtain a list of sensitive and critical system data sets that are found on the shared
volume(s). Ensure that the data sets are justified to be shared on the system and to
reside on the shared volume(s).
The ISSO will review all access requirements to validate that sensitive and critical
system data sets are protected from unauthorized access across all systems that have
access to the shared volume(s). Protecting the data set(s) whether the data set(s) are
used or not used on the systems that have the shared volume(s) available to them.

## 1.143 TSS0-OS-000150 The IBM z/OS Policy Agent must contain a policy that manages excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Develop Policy application and Policy agent to manage excess capacity.

## 1.144 TSS0-OS-000170 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are created. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
created.

## 1.145 TSS0-OS-000180 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are modified. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
modified.

## 1.146 TSS0-OS-000190 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are deleted. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
deleted.

## 1.147 TSS0-OS-000200 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are removed. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
removed.

## 1.148 TSS0-OS-000210 Unsupported IBM z/OS system software must not be installed and/or active on the system. (Manual)

Level: CAT I

For all products that meet the following criteria:
• Uses authorized and restricted z/OS interfaces by utilizing Authorized Program
Facility (APF) authorized modules or libraries.
• Requires access to system data sets or sensitive information or requires special
or privileged authority to run.
The ISSO will ensure that unsupported system software for the products in the above
category is removed or upgraded prior to a vendor dropping support.
Authorized software that is NO longer supported is a CAT I vulnerability. The customer
and site will be given six months to mitigate the risk, develop a supported solution, or
obtain a formal letter approving such risk/software.

## 1.149 TSS0-OS-000220 IBM z/OS must not allow nonexistent or inaccessible Link Pack Area (LPA) libraries. (Manual)

Level: CAT II

Review all entries contained in the LPA members for the actual existence of each
library. Develop a plan of action to correct deficiencies.
The system Link Pack Area (LPA) is the component of MVS that maintains core
operating system functions resident in main storage. A security concern exists when
libraries from which LPA modules are obtained require APF authorization.
Control over residence in the LPA is specified within the operating system in the
following members of the data set SYS1.PARMLIB:
• LPALSTxx specifies the names of libraries to be concatenated to SYS1.LPALIB
when the LPA is generated at IPL in an MVS/XA or MVS/ESA system. (The xx is
the suffix designated by the LPA parameter in the IEASYSxx member of
SYS1.PARMLIB or overridden by the computer operator at system initial program
load [IPL].)
• IEAFIXxx specifies the names of modules from SYS1.SVCLIB, the LPALSTxx
concatenation, and the LNKLSTxx concatenation that are to be temporarily fixed
in central storage in the Fixed LPA (FLPA) for the duration of an IPL. (The xx is
the suffix designated by the FIX parameter in the IEASYSxx member of
SYS1.PARMLIB or overridden by the computer operator at IPL.)
• IEALPAxx specifies the names of modules that will be loaded from the following:
? SYS1.SVCLIB
? The LPALSTxx concatenation
? The LNKLSTxx concatenation as a temporary extension to the existing Pageable
LPA (PLPA) in the Modified LPA (MLPA) for the duration of an IPL. (The xx is the suffix
designated by the MLPA parameter in the IEASYSxx member of SYS1.PARMLIB or
overridden by the computer operator at IPL.)
Use the following recommendations and techniques to control the exposures created by
the LPA facility:
-The LPALSTxx, IEAFIXxx, and IEALPAxx members will contain only required libraries.
On a semiannual basis, Software Support should review the volume serial numbers and
verify them in accordance with the system catalog. Software Support will remove all
non-existent libraries. The ISSO should modify and/or delete the rules associated with
these libraries.

## 1.150 TSS0-OS-000225 IBM z/OS must not allow nonexistent or inaccessible LINKLIST libraries. (Manual)

Level: CAT II

Review all entries contained in the LINKLIST for the actual existence of each library.
Develop a plan of action to correct deficiencies.
The Linklist is a default set of libraries that MVS searches for a specified program. This
facility is used so that a user does not have to know the library names in which utility
types of programs are stored. Control over membership in the Linklist is specified within
the operating system. The data set SYS1.PARMLIB(LNKLSTxx) is used to specify the
library names. (The xx is the suffix designated by the LNK parameter in the IEASYSxx
member of SYS1.PARMLIB, or overridden by the computer operator at IPL.)
Use the following recommendations and techniques to control the exposures created by
the LINKLIST facility:
441-1Avoid inclusion of sensitive libraries in the LNKLSTxx member unless absolutely
required.
-The LNKLSTxx and PROGxx (LNKLST entries) members will contain only required
libraries. On a semiannual basis, Software Support should review the volume serial
numbers, and should verify them in accordance with the system catalog. Software
Support will remove all nonexistent libraries. The ISSO should modify and/or delete the
rules associated with these libraries.

## 1.151 TSS0-OS-000230 CA-TSS must be installed and properly configured. (Manual)

Level: CAT I

Ensure that CA-TSS is active on the system.

## 1.152 TSS0-OS-000240 IBM z/OS SMF collection files (system MANx data sets or LOGSTREAM DASD) must have storage capacity to store at least one weeks worth of audit data. (Manual)

Level: CAT II

The system Link Pack Area (LPA) is the component of MVS that maintains core
operating system functions resident in main storage. A security concern exists when
libraries from which LPA modules are obtained require APF authorization.

## 1.153 TSS0-OS-000250 IBM z/OS System Administrators must develop an automated process to collect and retain SMF data. (Manual)

Level: CAT II

Ensure that an automated process is in place to collect SMF data.
Review SMF data collection and retention processes. Develop processes that are
automatically started to dump SMF collection files immediately upon their becoming full.
To ensure that all SMF data is collected in a timely manner, and to reduce the risk of
data loss, ensure that automated mechanisms are in place to collect and retain all SMF
data produced on the system. Dump the SMF files (MANx) in systems based on the
following guidelines:
-Dump each SMF file as it fills up during the normal course of daily processing.
-Dump all remaining SMF data at the end of each processing day.
Establish a process using Audit logging.

## 1.154 TSS0-OS-000270 The IBM z/OS SNTP daemon (SNTPD) must be active. (Manual)

Level: CAT II

Obtain a copy of this sample procedure from SEZAINST and store it in one of your
PROCLIB concatenation data sets.
Perform the following step to start SNTPD as a procedure:
Invoke the procedure using the system operator start command. The following sample,
SEZAINST(SNTPD), shows how to start SNTPD as a procedure:

```text
//*
//* Sample procedure for the Simple Network Time Protocol (SNTP)
//*
//* z/OS Communications Server Version 1 Release 13
//* SMP/E Distribution Name: SEZAINST(EZASNPRO)
//*
//* Copyright: Licensed Materials - Property of IBM
//* 5650-ZOS
//* Copyright IBM Corp. 2002, 2015
//*
//* Status: CSV2R2
//*
//SNTPD EXEC PGM=SNTPD,REGION=4096K,TIME=NOLIMIT,
// PARM='/ -d'
//SYSPRINT DD SYSOUT=*,DCB=(RECFM=F,LRECL=132,BLKSIZE=132)
//SYSIN DD DUMMY
//SYSERR DD SYSOUT=*
//SYSOUT DD SYSOUT=*,DCB=(RECFM=F,LRECL=132,BLKSIZE=132)
//CEEDUMP DD SYSOUT=*
//SYSABEND DD SYSOUT=*
```

## 1.155 TSS0-OS-000280 IBM z/OS SNTP daemon (SNTPD) permission bits must be properly configured. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
configure the UNIX permission bits and user audit bits on the SNTPD to conform to the
specifications below:
/usr/sbin/sntpd 1740 faf

## 1.156 TSS0-OS-000290 IBM z/OS PARMLIB CLOCKxx must have the Accuracy PARM coded properly. (Manual)

Level: CAT II

Define the CLOCKxx statement to include the ACCURACY parm set to "1000".

## 1.157 TSS0-OS-000300 The IBM z/OS Policy Agent must contain a policy that protects against or limits the effects of denial-of-service (DoS) attacks by ensuring IBM z/OS is implementing rate-limiting measures on impacted network interfaces. (Manual)

Level: CAT II

Develop "Policy Agent" statements to protect against or limit the effects of denial-of-
service (DoS) attacks by ensuring the operating system is implementing rate-limiting
measures on impacted network interfaces.

## 1.158 TSS0-OS-000320 The IBM z/OS systems requiring data at rest protection must properly employ IBM DS8880 or equivalent hardware solutions for full disk encryption. (Manual)

Level: CAT I

Employ IBM's DS8880 hardware or equivalent hardware solutions to ensure full disk
encryption.

## 1.159 TSS0-OS-000350 IBM z/OS must configure system wait times to protect resource availability based on site priorities. (Manual)

Level: CAT II

Configure the SMFPRMxx JWT to "15" minutes for classified systems.
The JWT parameter can be greater than "15" minutes if the system is processing
unclassified information and the following items are reviewed.
-If a session is not terminated, but instead is locked out after "15" minutes of inactivity, a
process must be in place that requires user identification and authentication before the
session is unlocked. Session lock-out will be implemented through system controls or
terminal screen protections.
-A system's default time for terminal lock-out or session termination may be lengthened
to "30" minutes at the discretion of the ISSM or ISSO. The ISSM and/or ISSO will
maintain the documentation for each system with a time-out adjusted beyond the 15-
minute recommendation to explain the basis for this decision.
-The ISSM and/or ISSO may set selected userids to have a time-out of up to "60"
minutes in order to complete critical reports or transactions without timing out. Each
exception must meet the following criteria:
-The time-out exception cannot exceed "60" minutes.
-A letter of justification fully documenting the user requirement(s) must be submitted and
approved by the site ISSM or ISSO. In addition, this letter must identify an alternate
means of access control for the terminal(s) involved (e.g., a room that is locked at all
times, a room with a cipher lock to limit access, a password protected screen saver set
to 30 minutes or less, etc.).
-The requirement must be revalidated on an annual basis.
Configure any TWT and or SWT to be equal or less than the JWT.

## 1.160 TSS0-OS-000360 IBM z/OS must employ a session manager to conceal, via the session lock, information previously visible on the display with a publicly viewable image. (Manual)

Level: CAT II

Configure the session manager to conceal, via the session lock, information previously
visible on the display with a publicly viewable image.

## 1.161 TSS0-OS-000380 IBM z/OS must employ a session manager to manage retaining a users session lock until that user reestablishes access using established identification and authentication procedures. (Manual)

Level: CAT II

LPA (PLPA) in the Modified LPA (MLPA) for the duration of an IPL. (The xx is the suffix
designated by the MLPA parameter in the IEASYSxx member of SYS1.PARMLIB or
overridden by the computer operator at IPL.)

## 1.162 TSS0-OS-000390 IBM z/OS system administrator (SA) must develop a procedure to remove or disable temporary user accounts after 72 hours. (Manual)

Level: CAT II

Develop a procedure to remove or disable emergency user accounts after the crisis is
resolved or 72 hours.

## 1.163 TSS0-OS-000400 IBM z/OS system administrator (SA) must develop a procedure to remove or disable emergency accounts after the crisis is resolved or 72 hours. (Manual)

Level: CAT II

Develop a procedure to remove or disable emergency user accounts after the crisis is
resolved or 72 hours.

## 1.164 TSS0-OS-000410 IBM z/OS system administrator (SA) must develop a procedure to notify SAs and information system security officers (ISSOs) of account enabling actions. (Manual)

Level: CAT II

Develop a documented procedure to notify SAs and ISSOs of account enabling actions.

## 1.165 TSS0-OS-000420 IBM z/OS system administrator must develop a procedure to notify designated personnel if baseline configurations are changed in an unauthorized manner. (Manual)

Level: CAT II

Develop a procedure to notify designated personnel if baseline configurations are
changed in an unauthorized manner.

## 1.166 TSS0-OS-000450 IBM z/OS system administrator must develop a procedure to remove all software components after updated versions have been installed. (Manual)

Level: CAT II

Develop a procedure to remove all software components after updated versions have
been installed.

## 1.167 TSS0-OS-000460 IBM z/OS system administrator must develop a procedure to shut down the information system, restart the information system, and/or notify the system administrator when anomalies in the operation of any security functions are discovered. (Manual)

Level: CAT II

Develop a procedure to shut down the information system, restart the information
system, and/or notify the system administrator when anomalies occur.

## 1.168 TSS0-OS-000470 IBM z/OS system administrator must develop a procedure to offload SMF files to a different system or media than the system being audited. (Manual)

Level: CAT II

Develop a procedure to offload SMF files to a different system or media than the system
being audited.

## 1.169 TSS0-OS-000480 IBM z/OS must employ a session manager for users to directly initiate a session lock for all connection types. (Manual)

Level: CAT II

Configure the session manager to allow users to directly initiate a session lock for all
connection types.

## 1.170 TSS0-SH-000020 The SSH daemon must be configured to use a FIPS 140-2 compliant cryptographic algorithm. (Manual)

Level: CAT I

Edit the SSH daemon configuration and remove any ciphers not starting with "aes". If
necessary, add a "Ciphers" line using FIPS 140-2 compliant algorithms.
Configure for message authentication to MACs "hmac-sha1" or greater.
Edit the z/OS-specific sshd server systemwide configuration file configuration as
follows:
FIPSMODE=YES
CiphersSource=ICSF
MACsSource=ICSF

## 1.171 TSS0-SH-000030 IBM z/OS SSH daemon must be configured to only use the SSHv2 protocol. (Manual)

Level: CAT I

Edit the sshd_config file and set the "Protocol" setting to "2".

## 1.172 TSS0-SL-000010 IBM z/OS permission bits and user audit bits for HFS objects that are part of the Syslog daemon component must be configured properly. (Manual)

Level: CAT II

Configure the UNIX permission bits and user audit bits on the HFS directories and files
for the Syslog daemon to conform to the specifications in the SYSLOG Daemon HFS
Object Security Settings table below.
Log files should have security that prevents anyone except the syslogd process and
authorized maintenance jobs from writing to or deleting them.
A maintenance process to periodically clear the log files is essential. Logging stops if
the target file system becomes full.
SYSLOG Daemon HFS Object Security Settings
File Permission Bits User Audit Bits
/usr/sbin/syslogd 1740 fff
[Configuration File]
/etc/syslog.conf 0744 faf
[Output log file defined in the configuration file]
0744 fff
The following represents a hierarchy for permission bits from least restrictive to most
restrictive:
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r--
1 --x
0 --- (most restrictive)
The possible audit bits settings are as follows:
f log for failed access attempts
a log for failed and successful access
• no auditing
NOTES:
The /usr/sbin/syslogd object is a symbolic link to /usr/lpp/tcpip/sbin/syslogd. The
permission and user audit bits on the target of the symbolic link must have the required
settings.
The /etc/syslog.conf file may not be the configuration file the daemon uses. It is
necessary to check the script or JCL used to start the daemon to determine the actual
configuration file. For example, in /etc/rc:
_BPX_JOBNAME='SYSLOGD' /usr/sbin/syslogd -f /etc/syslog.conf
For example, in the SYSLOGD started task JCL:

```text
//SYSLOGD EXEC PGM=SYSLOGD,REGION=30M,TIME=NOLIMIT
// PARM='POSIX(ON) ALL31(ON)/ -f /etc/syslogd.conf'
//SYSLOGD EXEC PGM=SYSLOGD,REGION=30M,TIME=NOLIMIT
// PARM='POSIX(ON) ALL31(ON) /-f //''SYS1.TCPPARMS(SYSLOG)'''
```

The following commands can be used (from a user account with an effective UID(0)) to
update the permission bits and audit bits:

```text
chmod 1740 /usr/lpp/tcpip/sbin/syslogd
chaudit rwx=f /usr/lpp/tcpip/sbin/syslogd
chmod 0744 /etc/syslog.conf
chaudit w=sf,rx+f /etc/syslog.conf
chmod 0744 /log_dir/log_file
chaudit rwx=f /log_dir/log_file
```

## 1.173 TSS0-SL-000020 The IBM z/OS Syslog daemon must not be started at z/OS initialization. (Manual)

Level: CAT II

Review the files used to initialize tasks during system IPL (e.g., /etc/rc, SYS1.PARMLIB,
any job scheduler definitions) configure the Syslog daemon to start automatically during
z/OS system initialization.
It is important that syslogd be started during the initialization phase of the z/OS system
to ensure that significant messages are not lost. As with other z/OS UNIX daemons,
there is more than one way to start SYSLOGD. It can be started as a process in the
/etc/rc file or as a z/OS started task.

## 1.174 TSS0-SL-000030 The IBM z/OS Syslog daemon must be properly defined and secured. (Manual)

Level: CAT II

Configure so that the Syslog daemon runs under its own user account. Specifically, it
does not share the account defined for the z/OS UNIX kernel.
The Syslog daemon userid is SYSLOGD.
The SYSLOGD userid has the STC facility.
The SYSLOGD userid has UID(0), HOME('/'), and PROGRAM('/bin/sh') specified in the
OMVS segment.
To set up and use as an MVS Started Proc, the following sample commands are
provided:

```text
TSS CREATE(SYSLOGD) TYPE(USER) NAME(SYSLOGD) -
DEPT(existing-dept) FACILITY(STC) -
PASSWORD(password,0)
TSS ADD(SYSLOGD) DFLTGRP(stctcpx) GROUP(stctcpx)
TSS ADD(SYSLOGD) SOURCE(INTRDR)
TSS ADD(SYSLOGD) UID(0) HOME(/) OMVSPGM(/bin/sh)
```

The SYSLOGD started proc is assigned the SYSLOGD userid is in the Started Task
Table.
TSS ADD(STC) PROCNAME(SYSLOGD) ACID(SYSLOGD)
If /etc/rc is used to start the Syslog daemon, ensure that the _BPX_JOBNAME and BPX
USERID environment variables are assigned a value of SYSLOGD.

## 1.175 TSS0-SM-000010 IBM z/OS DFSMS resources must be protected in accordance with the proper security requirements. (Manual)

Level: CAT II

Ensure that the following are properly specified in the ESM.
Note: The resources and/or resource prefixes identified below are examples of a
possible installation. The actual resource type, resources, and/or resource prefixes are
determined when the product is actually installed on a system through the product's
installation guide and can be site specific.
Below is listed the access requirements for SMS Resources. Ensure the guidelines for
the resources and/or generic equivalent are followed.
The TSS resources are owned and/or DEFPROT is specified for the resource class.
Configure resource STGADMIN.IGG.CATALOG.SECURITY.CHANGE with no access.
Note: The resource STGADMIN.IGG.CATALOG.SECURITY.CHANGE can be defined
with read access for migration purposes. If it is, a detailed migration plan must be
documented and filed with the ISSM that determines a definite migration period. All
access must be logged. At the completion of migration this resource must be configured
with access = NONE.
Configure STGADMIN.IGG.CATALOG.SECURITY.BOTH to have READ access for all.
TSS ADD(ADMIN) IBMFAC(STGADMIN)
or
TSS REPLACE(RDT) RESCLASS(IBMFAC) ATTR(DEFPROT)
The STGADMIN.DPDSRN.olddsname is restricted to System Programmers and all
access is logged.
Example:

```text
TSS PERMIT(syspsmpl) IBMFAC(STGADMIN.DPDSRN.olddsname) -
ACCESS(READ) ACTION(AUDIT)
```

The STGADMIN.IGD.ACTIVATE.CONFIGURATION is restricted to system
programmers and all access is logged.
Example:

```text
TSS PERMIT(syspsmpl) IBMFAC(STGADMIN.IGD.ACTIVATE.CONFIGURATION) -ACCESS(READ) ACTION(AUDIT)
```

The STGADMIN.IGG.DEFDEL.UALIAS is restricted to system programmers and
security personnel and all access is logged.
Example:

```text
TSS PERMIT(secasmpl) IBMFAC(STGADMIN.IGG.DEFDEL.UALIAS) -
ACCESS(READ) ACTION(AUDIT)
TSS PERMIT(secdsmpl) IBMFAC(STGADMIN.IGG.DEFDEL.UALIAS) -
ACCESS(READ) ACTION(AUDIT)
TSS PERMIT(syspsmpl) IBMFAC(STGADMIN.IGG.DEFDEL.UALIAS) -
ACCESS(READ) ACTION(AUDIT)
```

The following resources and prefixes may be available to the end user.
Example:

```text
STGADMIN.ADR.COPY.CNCURRNT
STGADMIN.ADR.COPY.FLASHCPY
STGADMIN.ADR.COPY.TOLERATE.ENQF
STGADMIN.ADR.DUMP.CNCURRNT
STGADMIN.ADR.DUMP.TOLERATE.ENQF
STGADMIN.ADR.RESTORE.TOLERATE.ENQF
STGADMIN.ARC.ENDUSER.
STGADMIN.IGG.ALTER.SMS
```

Example:

```text
TSS PERMIT(endusers) IBMFAC(STGADMIN.ADR.COPY.CNCURRNT.) -
ACCESS(READ)
```

The following resource is restricted to Application Production Support Team members,
Automated Operations, DASD managers, and system programmers.
STGADMIN.IDC.DCOLLECT
Example:

```text
TSS PERMIT(appssmpl) IBMFAC(STGADMIN.IDC.DCOLLECT) ACCESS(READ)
TSS PERMIT(autosmpl) IBMFAC(STGADMIN.IDC.DCOLLECT) ACCESS(READ)
TSS PERMIT(dasbsmpl) IBMFAC(STGADMIN.IDC.DCOLLECT) ACCESS(READ)
TSS PERMIT(dasdsmpl) IBMFAC(STGADMIN.IDC.DCOLLECT) ACCESS(READ)
TSS PERMIT(syspsmpl) IBMFAC(STGADMIN.IDC.DCOLLECT) ACCESS(READ)
```

The following resources are restricted to Application Production Support Team
members, DASD managers, and system programmers.
Example:

```text
STGADMIN.ARC.CANCEL
STGADMIN.ARC.LIST
STGADMIN.ARC.QUERY
STGADMIN.ARC.REPORT
STGADMIN.DMO.CONFIG
STGADMIN.IFG.READVTOC
STGADMIN.IGG.DELGDG.FORCE
```

Example:

```text
TSS PERMIT(appssmpl) IBMFAC(STGADMIN.ARC.CANCEL) ACCESS(READ)
TSS PERMIT(dasbsmpl) IBMFAC(STGADMIN.ARC.CANCEL) ACCESS(READ)
TSS PERMIT(dasdsmpl) IBMFAC(STGADMIN.ARC.CANCEL) ACCESS(READ)
TSS PERMIT(syspsmpl) IBMFAC(STGADMIN.ARC.CANCEL) ACCESS(READ)
```

The following resource prefixes, at a minimum, are restricted to DASD managers and
system programmers.

```text
STGADMIN.ADR
STGADMIN.ANT
STGADMIN.ARC
STGADMIN.DMO
STGADMIN.ICK
STGADMIN.IDC
STGADMIN.IFG
STGADMIN.IGG
STGADMIN.IGWSHCDS
```

Example:

```text
TSS PERMIT(dasbsmpl) IBMFAC(STGADMIN.ADR) ACCESS(READ)
TSS PERMIT(dasdsmpl) IBMFAC(STGADMIN.ADR) ACCESS(READ)
TSS PERMIT(syspsmpl) IBMFAC(STGADMIN.ADR) ACCESS(READ)
```

The following Storage Administrator functions prefix is restricted to DASD managers
and system programmers and all access is logged.
STGADMIN.ADR.STGADMIN.
Example:

```text
TSS PERMIT(dasbsmpl) IBMFAC(STGADMIN.ADR.STGADMIN.) ACCESS(READ) -ACTION(AUDIT)
TSS PERMIT(dasdsmpl) IBMFAC(STGADMIN.ADR.STGADMIN.) ACCESS(READ) -ACTION(AUDIT)
TSS PERMIT(syspsmpl) IBMFAC(STGADMIN.ADR.STGADMIN.) ACCESS(READ) -ACTION(AUDIT)
```

## 1.176 TSS0-SM-000020 IBM z/OS DFSMS Program Resources must be properly defined and protected. (Manual)

Level: CAT II

Configure the following to be properly specified in the ACP.
Note: The resource type, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource type, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.
Reference the SMS Program Resources as provided by the following libraries:
v SYS1.DGTLLIB for DFSMSdfp/ISMF
v SYS1.DGTLLIB for DFSMSdss/ISMF
v SYS1.DFQLLIB for DFSMShsm
If the installation moves these modules to another load library the installation-defined
load library must be used in the program protection.
The TSS resources as designated in the above are owned and/or DEFPROT is
specified for the resource class.
The TSS resource access authorizations restrict access to the appropriate personnel as
designated in the above.
The following commands are provided as a sample for implementing resource controls:
Example:

```text
TSS ADD(dept-acid) PROGRAM(ACBFUTO2)
TSS PERMIT(smplsmpl) PROGRAM(ACBFUTO2)
TSS PERMIT(dasdsmpl) PROGRAM(ACBFUTO2)
TSS PERMIT(secasmpl) PROGRAM(ACBFUTO2)
TSS PERMIT(syspsmpl) PROGRAM(ACBFUTO2)
TSS PERMIT(tstcsmpl) PROGRAM(ACBFUTO2)
```

## 1.177 TSS0-SM-000030 IBM z/OS DFSMS control data sets must be protected in accordance with security requirements. (Manual)

Level: CAT II

Review the logical parmlib data sets, example: SYS1.PARMLIB(IGDSMSxx), to identify
the fully qualified file names for the following SMS data sets:
Source Control Data Set (SCDS)
Active Control Data Set (ACDS)
Communications Data Set (COMMDS)
Automatic Class Selection Routine Source Data Sets (ACS)
ACDS Backup
COMMDS Backup
Assign ownership of the data sets, replacing user-id with a user, department, or division
that administer access to the SMS control data sets, and data name with the prefix of
the SMS control data sets:
TSS ADD(user-id) DSN(data name)
Ensure the TSS data set rules for the SCDS, ACDS, COMMDS, and ACS data sets
restrict UPDATE and ALL access to only z/OS systems programming personnel.
Note: At the discretion of the ISSM, DASD administrators are allowed UPDATE access
to the control data sets.
Permit access to those personnel who manage the SMS environment, replacing user-id
with the userid of the user or a Group profile:
TSS PERMIT(user-id) DSN(data name) ACC(UPDATE) ACTION(AUDIT)
Permit access to those personnel that perform maintenance on these data sets:
TSS PERMIT(user-id) DSN(data name) ACC(ALL) ACTION(AUDIT)

## 1.178 TSS0-SM-000040 IBM z/OS using DFSMS must properly specify SYS(x).PARMLIB(IGDSMSxx), SMS parameter settings. (Manual)

Level: CAT II

Configure the DFSMS-related PDS members and statements specified in the system
parmlib concatenation as outlined below:
Parameter Key
SMS
ACDS(ACDS data set name)
COMMDS(COMMDS data set name)

## 1.179 TSS0-SM-000050 IBM z/OS DFSMS control data sets must reside on separate storage volumes. (Manual)

Level: CAT II

Allocate the primary and backup SMS Control data sets on separate volumes.
Source Control Data Set (SCDS) contains an SMS configuration, which defines a
storage management policy.
Active Control Data Set (ACDS) contains a copy of the most recently activated
configuration. All systems in an SMS complex use this configuration to manage storage.
Communications Data Set (COMMDS) contains the name of the ACDS containing the
currently active storage management policy, the current utilization statistics for each
system managed volume, and other system information.
The ACDS data set will reside on a different volume than the COMMDS data set.
Allocate backup copies of the ADCS and COMMDS data sets on a different shared
volume from the primary ACDS and COMMDS data sets.

## 1.180 TSS0-SS-000010 IBM z/OS SMF recording options for the SSH daemon must be configured to write SMF records for all eligible events. (Manual)

Level: CAT II

Configure the SERVERSMF statement in the SSH Daemon configuration file to
TYPE119_U83.

## 1.181 TSS0-SS-000040 The IBM z/OS SSH daemon must be configured with the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Configure the banner statement to a file that contains the Department of Defense (DoD)
logon banner.
Ensure that the contents of the file specified on the banner statement contain a logon
banner.
The below banner is mandatory and deviations are not permitted except as authorized
in writing by the DoD Chief Information Officer.
STANDARD MANDATORY DOD NOTICE AND CONSENT BANNER
You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the
following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG
authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect
USG interests--not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details.

## 1.182 TSS0-TC-000010 IBM z/OS PROFILE.TCPIP configuration statements for the TCP/IP stack must be properly coded. (Manual)

Level: CAT II

Ensure the following items are in effect for the configuration statements specified in the
TCP/IP Profile configuration file:
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
-The SMFPARMS statement is not coded or commented out.
-The DELETE statement is not coded or commented out for production systems.
-The SMFCONFIG statement is coded with (at least) the FTPCLIENT and
TN3270CLIENT operands.
-The TCPCONFIG and UDPCONFIG statements are coded with (at least) the
RESTRICTLOWPORTS operand.
NOTE: If the INCLUDE statement is coded, the data set specified will be checked for
access authorization compliance in STIG ID ITCP0070.
BASE TCP/IP PROFILE.TCPIP CONFIGURATION STATEMENTS
FUNCTIONS
INCLUDE- Specifies the name of an MVS data set that contains additional
PROFILE.TCPIP statements to be used
• Alters the configuration specified by previous statements
SMFPARMS- Specifies SMF logging options for some TCP applications; replaced by
SMFCONFIG
• Controls collection of audit data
DELETE- Specifies some previous statements, including PORT and PORTRANGE, that
are to be deleted
• Alters the configuration specified by previous statements
SMFCONFIG- Specifies SMF logging options for Telnet, FTP, TCP, API, and stack
activity
• Controls collection of audit data
TCPCONFIG- Specifies various settings for the TCP protocol layer of TCP/IP
• Controls port access
TCPCONFIG coded with TTLS - Specifies that the AT-TLS function is activated for the
TCP/IP stack. The AT-TLS function provides invocation of System SSL in the TCP
transport layer of the stack.
Note: If AT-TLS is enabled, you must activate the SERVAUTH class, define the
INITSTACK resource profile, and permit users to it.
NOTE: If the INCLUDE statement is coded, the data set specified will be checked for
access authorization compliance.

## 1.183 TSS0-TC-000020 IBM z/OS permission bits and user audit bits for HFS objects that are part of the Base TCP/IP component must be configured properly. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
configure the UNIX permission bits and user audit bits on the HFS directories and files
for the FTP Server to conform to the specifications in the table below:
BASE TCP/IP HFS Object Security Settings
File Permission Bits User Audit Bits
/etc/hosts 0744 faf
/etc/protocol 0744 faf
/etc/resolv.conf 0744 faf
/etc/services 0740 faf
/usr/lpp/tcpip/sbin 0755 faf
/usr/lpp/tcpip/bin 0755 faf
Some of the files listed above (e.g., /etc/resolv.conf) are not used in every configuration.
While the absence of a file is generally not a security issue, the existence of a file that
has not been properly secured can often be an issue. Therefore, all directories and files
that do exist will have the specified permission and audit bit settings.
The following represents a hierarchy for permission bits from least restrictive to most
restrictive:
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r--
1 --x
0 --- (most restrictive)
The possible audit bits settings are as follows:
f log for failed access attempts
a log for failed and successful access
• no auditing
The following commands can be used (from a user account with an effective UID(0)) to
update the permission bits and audit bits:

```text
chmod 0744 /etc/hosts
chaudit w=sf,rx+f /etc/hosts
chmod 0744 /etc/protocol
chaudit w=sf,rx+f /etc/protocol
chmod 0744 /etc/resolv.conf
chaudit w=sf,rx+f /etc/resolv.conf
chmod 0740 /etc/services
chaudit w=sf,rx+f /etc/services
chmod 0755 /usr/lpp/tcpip/bin
chaudit w=sf,rx+f /usr/lpp/tcpip/bin
chmod 0755 /usr/lpp/tcpip/sbin
chaudit w=sf,rx+f /usr/lpp/tcpip/sbin
```

## 1.184 TSS0-TC-000030 IBM z/OS TCP/IP resources must be properly protected. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for TCP/IP resources.
Note: The resource class, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource class, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.
-Ensure that the EZA, EZB, and IST resources of the SERVAUTH resource class are
properly owned and/or DEFPROT is specified in the SERVAUTH resource class.
-No access is given to the EZA, EZB, and IST resources of the SERVAUTH resource
class.
-If the product CSSMTP is on the system, no access is given to EZB.CSSMTP of the
SERVAUTH resource class. EZB.CSSMTP.sysname.writername.JESnode will be
specified and made available to the CSSMTP started task and authenticated users that
require access to use CSSMTP for e-mail services.
-Only authenticated users that require access are permitted access to the second level
of the resources in the SERVAUTH resource class. Examples are the network
(NETACCESS), port (PORTACCESS), stack (STACKACCESS), and FTP resources in
the SERVAUTH resource class.
-The EZB.STACKACCESS. resource access authorizations restrict access to those
started tasks with valid requirements and users with valid FTP access requirements.
-The EZB.FTP...ACCESS.HFS) resource access authorizations restrict access to FTP
users with specific written documentation showing a valid requirement exists to access
OMVS files and Directories.
The EZB.INITSTACK.sysname.tcpname resource access authorizations restrict access
to TCP/IP stack before policies have been installed to users authorized by the system
security plan.
The following commands are provided as a sample for implementing resource controls:

```text
TSS ADD(ADMIN) SERVAUTH(EZB)
or
TSS REPLACE(RDT) RESCLASS(SERVAUTH) ATTR(DEFPROT)
TSS PER(authusers) SERVAUTH(EZB.CSSMTP.sysname.writername.JESnode) ACCESS(READ)
TSS PER(authusers) SERVAUTH(EZB.FTP.) ACCESS(READ)
TSS PER(ftpprofile)SERVAUTH(EZB.FTP.sysname.ftpstc.ACCESS.HFS)ACC(READ)
TSS PER(authusers) SERVAUTH(EZB.NETACCESS.) ACCESS(READ)
TSS PER(authusers) SERVAUTH(EZB.PORTACCESS.) ACCESS(READ)
TSS PER(authusers) SERVAUTH(EZB.STACKACCESS.) ACCESS(READ)
TSS PER(authusers) SERVAUTH(EZB.INITSTACK.) ACCESS(READ)
TSS PER(ftpprofile)SERVAUTH(EZB.STACKACCESS.sysname.TCPIP)ACC(READ)
```

## 1.185 TSS0-TC-000040 IBM z/OS data sets for the Base TCP/IP component must be properly protected. (Manual)

Level: CAT II

Review the data set access authorizations defined to the ACP for the Base TCP/IP
component. Configure these data sets to be protected in accordance with the following
rules:
WRITE and ALLOCATE access to product data sets is restricted to systems
programming personnel (i.e., SMP/E distribution data sets with the prefix
SYS1.TCPIP.AEZA and target data sets with the prefix SYS1.TCPIP. SEZA).
WRITE and ALLOCATE access to the data set(s) containing the Data and Profile
configuration files is restricted to systems programming personnel.
Note: If any INCLUDE statements are specified in the Profile configuration file, the
named MVS data sets have the same access authorization requirements.
WRITE and ALLOCATE access to the data set(s) containing the Data and Profile
configuration files is logged.
Note: If any INCLUDE statements are specified in the Profile configuration file, the
named MVS data sets have the same logging requirements.
WRITE and ALLOCATE access to the data set(s) containing the configuration files
shared by TCP/IP applications is restricted to systems programming personnel.
Note: For systems running the TSS ACP replace the WRITE and ALLOCATE with
WRITE, UPDATE, CREATE, CONTROL, SCRATCH, and ALL.

## 1.186 TSS0-TC-000050 IBM z/OS Configuration files for the TCP/IP stack must be properly specified. (Manual)

Level: CAT II

Review the TCP/IP started task JCL to ensure the configuration file names are specified
on the appropriate DD statements and parameter option.
During initialization, the TCP/IP stack uses fixed search sequences to locate the
PROFILE.TCPIP and TCPIP.DATA files. However, uncertainty is reduced and security
auditing is enhanced by explicitly specifying the locations of the files. In the TCP/IP
started task's JCL, Data Definition (DD) statements can be used to specify the locations
of the files. The PROFILE DD statement identifies the PROFILE.TCPIP file and the
SYSTCPD DD statement identifies the TCPIP.DATA file.
The location of the TCPIP.DATA file can also be specified by coding the
RESOLVER_CONFIG environment variable as a parameter of the ENVAR option in the
TCP/IP started task's JCL. In fact, the value of this variable is checked before the
SYSTCPD DD statement by some processes. However, not all processes (e.g., TN3270
Telnet Server) will access the variable to get the file location. Therefore, specifying the
file location explicitly, both on a DD statement and through the RESOLVER_CONFIG
environment variable, reduces ambiguity.
Note:
If GLOBALTCPIPDATA is specified, any TCPIP.DATA statements contained in the
specified file or data set take precedence over any TCPIP.DATA statements found
using the appropriate environment's (native MVS or z/OS UNIX) search order.
If GLOBALTCPIPDATA is not specified, the appropriate environment's (Native MVS or
z/OS UNIX) search order is used to locate TCPIP.DATA.
The systems programmer responsible for supporting ICS will ensure that the TCP/IP
started task's JCL specifies the PROFILE and SYSTCPD DD statements for the
PROFILE.TCPIP and TCPIP.DATA configuration files and TCP/IP started task's JCL
includes the RESOLVER_CONFIG variable, set to the name of the file specified on the
SYSTCPD DD statement.

## 1.187 TSS0-TC-000060 IBM z/OS started tasks for the Base TCP/IP component must be defined in accordance with security requirements. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for the ACID(s) assigned to the TCP/IP address space(s):
1. Named TCPIP or, in the case of multiple instances, prefixed with TCPIP
2. Has the STC facility
3. z/OS UNIX attributes: UID(0), HOME directory '/', shell program /bin/sh
Ensure the following items are in effect for the ACID assigned to the EZAZSSI started
task:
1. Named EZAZSSI
2. Has the STC facility
For example:
The following commands can be used to create the user accounts and assign the
privileges that are required for the TCP/IP address space and the EZAZSSI started
task:

```text
TSS CREATE(TCPIP) TYPE(USER) NAME(TCPIP)
DEPT(existing-dept) FACILITY(STC) PASSWORD(password,0)
TSS ADD(TCPIP) DFLTGRP(STCTCPX) GROUP(STCTCPX)
TSS ADD(TCPIP) SOURCE(INTRDR)
TSS ADD(TCPIP) UID(0) HOME(/) OMVSPGM(/bin/sh)
TSS ADD(TCPIP) MASTFAC(TCP)
TSS ADD(STC) PROCNAME(TCPIP) ACID(TCPIP)
TSS PERMIT(TCPIP) IBMFAC(BPX.DAEMON) ACCESS(READ)
TSS CREATE(EZAZSSI) TYPE(USER) NAME(EZAZSSI)
DEPT(existing-dept) FACILITY(STC) PASSWORD(password,0)
TSS ADD(EZAZSSI) DFLTGRP(STCTCPX) GROUP(STCTCPX)
TSS ADD(EZAZSSI) SOURCE(INTRDR)
TSS ADD(EZAZSSI) UID(non-zero) HOME(/) OMVSPGM(/bin/sh)
TSS ADD(EZAZSSI) MASTFAC(TCP)
TSS ADD(STC) PROCNAME(EZAZSSI) ACID(EZAZSSI)
```

## 1.188 TSS0-TC-000070 IBM z//OS must be configured to restrict all TCP/IP ports to ports, protocols, and/or services as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Configure TCP/IP PROFILE port definitions to adhere to ports, protocols, and/or
services, as defined in the Ports, Protocols, and Services Management (PPSM)
Category Assurance List (CAL) and vulnerability assessments.

## 1.189 TSS0-TC-000080 The IBM z/OS TCPIP.DATA configuration statement must contain the DOMAINORIGIN or DOMAIN specified for each TCP/IP defined. (Manual)

Level: CAT II

Configure the TCPIP.DATA file to include the DOMAINORIGIN/DOMAIN (The DOMAIN
statement is functionally equivalent to the DOMAINORIGIN Statement).
Note:
If GLOBALTCPIPDATA is specified, any TCPIP.DATA statements contained in the
specified file or data set take precedence over any TCPIP.DATA statements found
using the appropriate environment's (native MVS or z/OS UNIX) search order.
If GLOBALTCPIPDATA is not specified, the appropriate environment's (Native MVS or
z/OS UNIX) search order is used to locate TCPIP.DATA.

## 1.190 TSS0-TC-000100 IBM z/OS TCP/IP AT-TLS policy must be properly configured in Policy Agent. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for TCP/IP resources.
Develop AT-TLS policy. Install in the policy agent.
Ensure the statements specify a FIPS 140-2 compliant value of the following values.
ECDHE_ECDSA_AES_128_CBC_SHA256
ECDHE_ECDSA_AES_256_CBC_SHA384
ECDHE_RSA_AES_128_CBC_SHA256
ECDHE_RSA_AES_256_CBC_SHA384
TLS_RSA_WITH_3DES_EDE_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA256
TLS_RSA_WITH_AES_256_CBC_SHA
TLS_RSA_WITH_AES_256_CBC_SHA256

## 1.191 TSS0-TN-000010 IBM z/OS TN3270 Telnet server configuration statement MSG10 text must have the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Review all USS tables referenced in BEGINVTAM USSTCP statements in the
PROFILE.TCPIP file. Ensure the MSG10 text specifies a logon banner in accordance
with DISA requirements. See MGG10 below:
STANDARD MANDATORY DOD NOTICE AND CONSENT BANNER
You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the
following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG
authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect
USG interests--not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details.
DOD requires that a logon warning banner be displayed. Within the TN3270 Telnet
Server, the banner can be implemented through the USS table that is specified on a
BEGINVTAM USSTCP statement. The text associated with message ID 10 (i.e.,
MSG10) in the USS table is sent to clients that are subject to USSTCP processing.

## 1.192 TSS0-TN-000020 IBM z/OS SMF recording options for the TN3270 Telnet server must be properly specified. (Manual)

Level: CAT II

Code TN3270 configuration file to the requirements specified below.
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
-The TELNETPARMS SMFINIT statement is coded with the TYPE119 operand within
each TELNETPARMS statement block.
-The TELNETPARMS SMFTERM statement is coded with the TYPE119 operand within
each TELNETPARMS statement block.
NOTE: Effective in z/OS release 1.2, the SMFINIT and SMFTERM statement can
appear in both TELNETGLOBAL and TELNETPARM statement blocks.

## 1.193 TSS0-TN-000030 IBM z/OS SSL encryption options for the TN3270 Telnet server must be specified properly for each statement that defines a SECUREPORT or within the TELNETGLOBALS. (Manual)

Level: CAT II

Configure the SECUREPORT and TELNETPARMS ENCRYPTION statements and/or
the TELNETGLOBALS statement in the PROFILE.TCPIP file to conform to the
requirements specified below.
The TELNETGLOBALS block may specify an ENCRYPTION statement that specifies
one or more of the below cipher specifications.
Each TELNETPARMS block that specifies the SECUREPORT statement, an
ENCRYPTION statement is coded with one or more of the below cipher specifications.
And the TELNETGLOBALS block does or does not specify an ENCRYPTION
statement.
To prevent the use of non FIPS 140-2 encryption, the TELNETGLOBALS block and/or
each TELNETPARMS block that specifies an ENCRYPTION statement will specify one
or more of the following cipher specifications:
Cipher Specifications
SSL_3DES_SHA
SSL_AES_256_SHA
SSL_AES_128_SHA
Note: Always check for the minimum allowed in FIPS 140-2.

## 1.194 TSS0-TN-000040 IBM z/OS VTAM session setup controls for the TN3270 Telnet server must be properly specified. (Manual)

Level: CAT II

Review the BEGINVTAM configuration statements in the PROFILE.TCPIP file. Ensure
they conform to the specifications below.
NOTE: If the INCLUDE statement is coded in the TN3270 Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
Within each BEGINVTAM statement block, one BEGINVTAM USSTCP statement is
coded that specifies only the table name operand. No client identifier, such as host
name or IP address, is specified so the statement applies to all connections not
otherwise controlled.
The USS table specified on each "back stop" USSTCP statement mentioned above is
coded to allow access only to session manager applications and NC PASS applications.
Within each BEGINVTAM statement block, additional BEGINVTAM USSTCP
statements that specify a USS table that allows access to other applications may be
coded only if the statements include a client identifier operand that references only
secure terminals.
Any BEGINVTAM DEFAULTAPPL statement that does not specify a client identifier, or
specifies any type of client identifier that would apply to unsecured terminals, specifies a
session manager application or an NC PASS application as the application name.

## 1.195 TSS0-TN-000050 IBM z/OS PROFILE.TCPIP configuration for the TN3270 Telnet server must have the INACTIVE statement properly specified. (Manual)

Level: CAT II

Configure the configuration statements in the PROFILE.Tn3270 to conform to the
specifications below:
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
The TELNETPARMS INACTIVE statement is coded either within the
TELNETGLOBALS or within each TELNETPARMS statement block and specifies a
value between "1" and "900".

## 1.196 TSS0-TS-000010 IBM Z/OS TSOAUTH resources must be restricted to authorized users. (Manual)

Level: CAT II

Configure the TSOAUTH resource class to control sensitive TSO/E commands.
Note: The resource type, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource type, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.
Below is listed the access requirements for TSOAUTH resources. Ensure the guidelines
for the resources and/or generic equivalent are followed.
-The ACCT authorization is restricted to security personnel.
-The CONSOLE authorization is restricted to authorized systems personnel (e.g.,
systems programming personnel, operations staff, etc.) and READ access may be
given to all user when SDSF in install at the ISSOs discretion.
-The MOUNT authorization is restricted to DASD batch users only.
-The OPER authorization is restricted to authorized systems personnel (e.g., systems
programming personnel, operations staff, etc.).
-The PARMLIB authorization is restricted to only z/OS systems programming personnel
and READ access may be given to audit users.
-The TESTAUTH authorization is restricted to only z/OS systems programming
personnel.

## 1.197 TSS0-TS-000020 CA-TSS LOGONIDs must not be defined to SYS1.UADS for non-emergency use. (Manual)

Level: CAT I

Configure the SYS1.UADS entries to ensure LOGONIDs defined include only those
users required to support specific functions related to system recovery. Evaluate the
impact of accomplishing the change.

## 1.198 TSS0-US-000010 IBM z/OS UNIX HFS MapName file security parameters must be properly specified. (Manual)

Level: CAT II

Review the settings in /etc/auto.master and /etc/mapname for z/OS UNIX security
parameters and configure the values to conform to the specifications below.
The /etc/auto.master HFS file (and the use of Automount) is optional.
The setuid parameter and the security parameter have a significant security impact. For
this reason these parameters must be explicitly specified and not be allowed to default.
Each MapName file will specify the "setuid NO" and "security YES" statements for each
automounted directory.
If there is a deviation from the required values, documentation must exist for the
deviation.
"Security NO" disables security checking for file access. "Security NO" is only allowed
on test and development domains.
"Setuid YES" allows a user to run under a different UID/GID identity. Justification
documentation is required to validate the use of "setuid YES".

## 1.199 TSS0-US-000020 IBM z/OS NOBUFFS in SMFPRMxx must be properly set (default is MSG). (Manual)

Level: CAT II

Configure NOBUFFS to "HALT" unless availability is an overriding concern then
NOBUFFS can be set to MSG.

## 1.200 TSS0-US-000030 IBM z/OS BPX resource(s) must be protected in accordance with security requirements. (Manual)

Level: CAT II

Because they convey especially powerful privileges, the settings for BPX.DAEMON,
BPX.SAFFASTPATH, BPX.SERVER, and BPX.SUPERUSER require special attention.
Review the following items for the IBMFAC resource class:
-The TSS owner defined for the BPX resource.
-There are no TSS rules that allow access to the BPX resource.
-There are no TSS rules for BPX.SAFFASTPATH defined.
The TSS rules for each of the BPX resources listed in General Facility Class BPX
Resources Table, in the z/OS UNIX System Services Planning, Establishing UNIX
security restrict access to appropriate system tasks or systems programming personnel.
Access can be permitted only to users with a requirement for the resource that is
documented to the ISSO. Access to BPX.DAEMON must be restricted to the z/OS UNIX
kernel userid, z/OS UNIX daemons (e.g., inetd, syslogd, ftpd), and other system
software daemons (e.g., web servers). When BPX.SAFFASTPATH is defined, calls to
the ACP are not performed for file accesses and there is no audit trail of access failures.
This configuration is unacceptable. Therefore BPX.SAFFASTPATH must not be used
on any system.
For Example:
The following commands can be used to provide the required protection:
TSS ADD(ADMIN) IBMFAC(BPX.)
TSS PERMIT(ALL) IBMFAC(BPX.SAFFASTPATH) ACCESS(NONE)
NOTE:
The PERMIT command for BPX.SAFFASTPATH must be executed on TOP SECRET
systems. If access to BPX.SAFFSTPATH were allowed, z/OS UNIX would perform
permission bit checking internally instead of calling the ACP. On TOP SECRET systems
this would bypass any audit trail of violations. In addition, the z/OS UNIX kernel userid
(OMVS is the example in this section) must not have the TOP SECRET NORESCHK
privilege. Having that privilege would allow access to BPX.SAFFASTPATH even though
the access restriction was in place.

## 1.201 TSS0-US-000040 IBM z/OS UNIX resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Ensure that BPX. SRV.userid resources are properly protected and access is restricted
to appropriate system tasks or systems programming personnel.
SURROGAT class BPX resources are used in conjunction with server applications that
are performing tasks on behalf of client users that may not supply an authenticator to
the server. This can be the case when clients are otherwise validated or when the
requested service is performed from userids representing groups.
Ensure there is a TSS owner defined for the (BPX.) SURROGAT class resource.
For Example:
TSS ADD(dept) SURROGAT(BPX.)
Ensure the TSS rules for all BPX.SRV.user SURROGAT resources restrict access to
system software processes (e.g., web servers) that act as servers under z/OS UNIX
and to users whose access and approval are identified in the Site Security Plan.
For Example:
TSS PERMIT() SURROGAT(BPX.SRV.)
ACCESS(READ)

## 1.202 TSS0-US-000050 IBM z/OS UNIX SUPERUSER resources must be protected in accordance with guidelines. (Manual)

Level: CAT I

Ensure that all SUPERUSER resources for the UNIXPRIV resource class are restricted
to appropriate system tasks and/or system programming personnel.
Review the following items for the UNIXPRIV resource class:
-The TSS owner defined for the SUPERUSER resource.
-There are no TSS rules that allow access to the SUPERUSER resource.
-There is no TSS rule for CHOWN.UNRESTRICTED defined.
-The TSS rules for each of the SUPERUSER resources listed in the z/OS UNIX System
Services Planning, Establishing UNIX security, restrict access to appropriate system
tasks or systems programming personnel.

## 1.203 TSS0-US-000060 IBM z/OS UNIX MVS data sets or HFS objects must be properly protected. (Manual)

Level: CAT II

Review the access authorizations defined in the ACP for the MVS data sets that contain
operating system components and for the MVS data sets that contain HFS file systems
and ensure that they conform to the specifications below.
Review the UNIX permission bits on the HFS directories and files and ensure that they
conform to the specifications below:
Define ESM data set rules for the data sets referenced in the ROOT and the MOUNT
statements in BPXPRMxx to restrict update access to the z/OS UNIX kernel (i.e., OMVS
or OMVSKERN).
Define ESM data set rules for the data sets referenced in the ROOT and the MOUNT
statements in BPXPRMxx to restrict WRITE or greater access to systems programming
personnel.

## 1.204 TSS0-US-000070 IBM z/OS UNIX MVS data sets with z/OS UNIX components must be properly protected. (Manual)

Level: CAT II

Define ESM data set rules for each of the data sets listed in the table below; restrict
WRITE or greater access to systems programming personnel.
MVS DATA SETS WITH z/OS UNIX COMPONENTS
DATA SET NAME/MASK MAINTENANCE TYPE FUNCTION
SYS1.ABPX* Distribution IBM z/OS UNIX ISPF panels, messages, tables, clists
SYS1.AFOM* Distribution IBM z/OS UNIX Application Services
SYS1.BPA.ABPA* Distribution IBM z/OS UNIX Connection Scaling Process Mgr.
SYS1.CMX.ACMX* Distribution IBM z/OS UNIX Connection Scaling Connection Mgr.
SYS1.SBPX* Target IBM z/OS UNIX ISPF panels, messages, tables, clists
SYS1.SFOM* Target IBM z/OS UNIX Application Services
SYS1.CMX.SCMX* Target IBM z/OS UNIX Connection Scaling Connection Mgr.
The data sets designated as distribution data sets should have all access restricted to
systems programming personnel. TSO/E users who also use z/OS UNIX should have
read access to the SYS1.SBPX* data sets. Read access for all users to the remaining
target data sets is at the site's discretion. All other access must be restricted to systems
programming personnel.

## 1.205 TSS0-US-000080 IBM z/OS UNIX MVS data sets used as step libraries in /etc/steplib must be properly protected. (Manual)

Level: CAT II

Configure the WRITE or greater access to libraries residing in the /etc/steplib to be
limited to system programmers only.

## 1.206 TSS0-US-000090 IBM z/OS UNIX HFS permission bits and audit bits for each directory must be properly protected. (Manual)

Level: CAT II

Configure the UNIX permission bits and user audit bits on each of the HFS directories in
the table SYSTEM DIRECTORY SECURITY SETTINGS below to be equal or more
restrictive.
The following represents a hierarchy for permission bits from least restrictive to most
restrictive:
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r--
1 --x
0 --- (most restrictive)
The possible audit bits settings are as follows:
f log for failed access attempts
a log for failed and successful access
• no auditing

```text
 SYSTEM DIRECTORY SECURITY SETTINGS
DIRECTORY PERMISSION BITS USER AUDIT BITS FUNCTION
/ [root] 755 faf Root level of all file systems. Holds critical mount points. /bin 1755 fff Shell scripts and executables for basic functions
/dev 1755 fff Character-special files used when logging into the OMVS shell and during C language program compilation.
 Files are created during system IPL and on a per-demand basis.
/etc 1755 faf Configuration programs and files (usually with locally customized data) used by z/OS UNIX and other product initialization processes /lib 1755 fff System libraries including dynamic link libraries and files for static linking
/samples 1755 fff Sample configuration and other files
/tmp 1777 fff Temporary data used by daemons, servers, and users. Note: /tmp must have the sticky bit on to restrict file renames and deletions.
/u 1755 fff Mount point for user home directories and optionally for third-party software and other local site files
/usr 1755 fff Shell scripts, executables, help (man) files and other data. Contains sub-directories (e.g., lpp) and mount points used by program products that may be in separate file systems.
/var 1775 fff Dynamic data used internally by products and by elements and features of z/OS UNIX.
```

The following commands are a sample of the commands to be used (from a user
account with an effective UID(0)) to update the permission bits and audit bits:

```text
chmod 0755 /
chaudit w=sf,rx+f /
chmod 0755 /bin
chaudit rwx=f /bin
```

## 1.207 TSS0-US-000100 IBM z/OS UNIX system file security settings must be properly protected or specified. (Manual)

Level: CAT II

Define the UNIX permission bits and user audit bits on the HFS files as listed in the
table below.

```text
SYSTEM FILE SECURITY SETTINGS
FILE PERMISSION BITS USER AUDIT BITS FUNCTION
/bin/sh 1755 faf z/OS UNIX shell
 Note: /bin/sh has the sticky bit on to improve performance.
/dev/console 740 fff The system console file receives messages that may require System Administrator (SA) attention.
/dev/null 666 fff A null file; data written to it is discarded. /etc/auto.master
any mapname files 740 faf Configuration files for automount facility /etc/inetd.conf 740 faf Configuration file for network services /etc/init.options 740 faf Kernel initialization options file for z/OS UNIX environment
/etc/log 744 fff Kernel initialization output file
/etc/profile 755 faf Environment setup script executed for each user
/etc/rc 744 faf Kernel initialization script for z/OS UNIX environment /etc/steplib 740 faf List of MVS data sets valid for set user ID and set group ID executables
/etc/table name 740 faf List of z/OS userids and group names with corresponding alias names
/usr/lib/cron/at.allow
/usr/lib/cron/at.deny 700 faf Configuration files for the at and batch commands
/usr/lib/cron/cron.allow
/usr/lib/cron/cron.deny 700 faf Configuration files for the crontab command
```

There are a number of files that must be secured to protect system functions in z/OS
UNIX. Where not otherwise specified, these files must receive a permission setting of
744 or 774. The 774 setting may be used at the site's discretion to help to reduce the
need for assignment of superuser privileges. The table identifies permission bit and
audit bit settings that are required for these specific files. More restrictive permission
settings may be used at the site's discretion or as specific environments dictate.
The following represents a hierarchy for permission bits from least restrictive to most
restrictive:
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r--
1 --x
0 --- (most restrictive)
The possible audit bits settings are as follows:
f log for failed access attempts
a log for failed and successful access
• no auditing
The following commands are a sample of the commands to be used (from a user
account with an effective UID(0)) to update the permission bits and audit bits:

```text
chmod 1755 /bin/sh
chaudit w=sf,rx+f /bin/sh
chmod 0740 /dev/console
chaudit rwx=f /dev/console
```

## 1.208 TSS0-US-000110 IBM z/OS UNIX MVS HFS directory(s) with OTHER write permission bit set must be properly defined. (Manual)

Level: CAT II

Configure directory permissions as follows
There are no directories that have the other write permission bit set on without the sticky
bit set on.
NOTE: In the symbolic permission bit display, the sticky bit is indicated as a "t" or "T" in
the execute portion of the other permissions. For example, a display of the permissions
of a directory with the sticky bit on could be "drwxrwxrwt".
All directories that have the other write permission bit set on do not contain any files
with the setuid bit set on.
NOTE: In the symbolic permission bit display, the setuid bit is indicated as an "s" or "S"
in the execute portion of the owner permissions. For example, a display of the
permissions of a file with the setuid bit on could be "-rwsrwxrwx".
All directories that have the other write permission bit set on do not contain any files
with the setgid bit set on.
NOTE: In the symbolic permission bit display, the setgid bit is indicated as an "s" or "S"
in the execute portion of the group permissions. For example, a display of the
permissions of a file with the setgid bit on could be "-rwxrwsrwx".

## 1.209 TSS0-US-000120 The CA-TSS HFSSEC resource class must be defined with DEFPROT. (Manual)

Level: CAT I

Ensure that the HFSSEC resource class has the attribute DEFPROT.
For Example:
TSS REPLACE(RDT) RESCLASS(HFSSEC) ATTR(DEFPROT)

## 1.210 TSS0-US-000130 IBM z/OS UNIX OMVS parameters in PARMLIB must be properly specified. (Manual)

Level: CAT II

Configure the settings in PARMLIB and /etc for z/OS UNIX security parameters with
values that conform to the specifications below:
The parameter is specified as OMVS=xx or OMVS=(xx,xx,...) in the IEASYSxx member.
Note: If the OMVS statement is not specified, OMVS=DEFAULT is used. In minimum
mode there is no access to permanent file systems or to the shell, and IBM's
Communication Server TCP/IP will not run.

## 1.211 TSS0-US-000140 IBM z/OS UNIX BPXPRMxx security parameters in PARMLIB must be properly specified. (Manual)

Level: CAT II

Define the settings in PARMLIB member BPXPRMxx for z/OS UNIX security
parameters values to conform to the specifications below:
Parameter Keyword Value
SUPERUSER BPXROOT
TTYGROUP TTY
STEPLIBLIST /etc/steplib
USERIDALIASTABLE Will not be specified.
ROOT SETUID will be specified
MOUNT NOSETUIDSETUID (for Vendor-provided files)SECURITY
STARTUP_PROC OMVS

## 1.212 TSS0-US-000150 IBM z/OS UNIX security parameters in etc/profile must be properly specified. (Manual)

Level: CAT II

Configure the etc/profile to specify the UMASK command is executed with a value of
077 and the LOGNAME variable is marked read-only for the /etc/profile file, exceptions
are documented with the ISSO.

## 1.213 TSS0-US-000160 IBM z/OS UNIX security parameters in /etc/rc must be properly specified. (Manual)

Level: CAT II

Review the settings in the /etc/rc. The /etc/rcfile is the system initialization shell script.
When z/OS UNIX kernel services start, /etc/rc is executed to set file permissions and
ownership for dynamic system files and to perform other system startup functions such
as starting daemons. There can be many commands in /etc/rc. There are two specific
guidelines that must be followed:
Verify that The CHMOD or CHAUDIT command does not result in less restrictive
security than what is specified in the table in the z/OS UNIX System Services Planning,
Establishing UNIX security under the SYSTEM DIRECTORY SECURITY SETTINGS.
Immediately prior to each command that starts a daemon, the _BPX_JOBNAME
variable must be set to match the daemon's name (e.g., inetd, syslogd). The use of
_BPX_USERID is at the site's discretion, but is recommended.

## 1.214 TSS0-US-000170 IBM z/OS Default profiles must not be defined in TSS OMVS UNIX security parameters for classified systems. (Manual)

Level: CAT II

Ensure that Use of the OMVS default UIDs will not be allowed on any classified system.
Set Control Option UNIQUSER off.

## 1.215 TSS0-US-000180 IBM z/OS UNIX security parameters for restricted network service(s) in /etc/inetd.conf must be properly specified. (Manual)

Level: CAT II

Review the settings in The /etc/inetd.conf file determine if every entry in the file
represents a service that is actually in use. Services that are not in use must be
disabled to reduce potential security exposures.
The following services must be disabled in /etc/inetd.conf unless justified and
documented with the ISSO:
RESTRICTED NETWORK SERVICES
Service Port
Chargen 19
Daytime 13
Discard 9
Echo 7
Exec 512
finger 79
shell 514
time 37
login 513
smtp 25
timed 525
nameserver 42
systat 11
uucp 540
netstat 15
talk 517
qotd 17
tftp 69
/etc/inetd.conf
The /etc/inetd.conf file is used by the INETD daemon. It specifies how INETD is to
handle service requests on network sockets. Specifically, there is one entry in inetd.conf
for each service. Each service entry specifies several parameters. The login_name
parameter is of special interest. It specifies the userid under which the forked daemon is
to execute. This userid is defined to the ACP and it may require a UID(0) (i.e.,
superuser authority) value.

## 1.216 TSS0-US-000190 IBM z/OS attributes of z/OS UNIX user accounts must have a unique GID in the range of 1-99. (Manual)

Level: CAT II

Define the OMVSGRP group and/or the STCOMVS group to the security database with
a unique GID in the range of 1-99.
OMVSGRP is the name suggested by IBM for all the required userids. STCOMVS is the
standard name used at some sites for the userids that are associated with z/OS UNIX
started tasks and daemons. These groups can be combined at the site's discretion.

## 1.217 TSS0-US-000200 The IBM z/OS user account for the UNIX kernel (OMVS) must be properly defined to the security database. (Manual)

Level: CAT II

Define OMVS userid to the ESM as specified below:
-No access to interactive on-line facilities (e.g., TSO, CICS, etc.)
-Default group specified as OMVSGRP or STCOMVS
-UID(0)
-HOME directory specified as "/"
-Shell program specified as "/bin/sh"

## 1.218 TSS0-US-000210 The IBM z/OS user account for the z/OS UNIX SUPERUSER userid must be properly defined. (Manual)

Level: CAT II

Define the user ID identified in the BPXPRM00 SUPERUSER parameter as specified
below:
• No access to interactive on-line facilities (e.g., TSO, CICS, etc.)
• Default group specified as OMVSGRP or STCOMVS
• UID(0)
• HOME directory specified as "/"
• Shell program specified as "/bin/sh"

## 1.219 TSS0-US-000220 The IBM z/OS user account for the UNIX (RMFGAT) must be properly defined. (Manual)

Level: CAT II

Define RMFGAT user account is defined as specified below:
-Default group specified as OMVSGRP or STCOMVS
-A unique, non-zero UID
-HOME directory specified as "/"
-Shell program specified as "/bin/sh"

## 1.220 TSS0-US-000230 IBM z/OS UID(0) must be properly assigned. (Manual)

Level: CAT I

Ensure that UID(0) is defined/assigned as specified below:
UID(0) is assigned only to system tasks such as the z/OS UNIX kernel (i.e., OMVS),
z/OS UNIX daemons (e.g., inetd, syslogd, ftpd), and other system software daemons.
UID(0) is assigned to security administrators who create or maintain user account
definitions; and to systems programming accounts dedicated to maintenance (e.g.,
SMP/E) of HFS-based components.
NOTE: The assignment of UID(0) confers full time superuser privileges, this is not
appropriate for personal user accounts. Access to the BPX.SUPERUSER resource is
used to allow personal user accounts to gain short-term access to superuser privileges.

## 1.221 TSS0-US-000240 IBM z/OS UNIX user accounts must be properly defined. (Manual)

Level: CAT II

Configure each user account to be defined as specified below:
NOTE: This only applies to users of z/OS UNIX (i.e., users with an OMVS profile
defined).
-A unique UID number (except for UID(0) users).
-A unique HOME directory (UID(0), other system task accounts, and tasks approved by
the ISSM are excluded from this rule).
-Shell program specified as "/bin/sh", "/bin/tcsh", "/bin/echo", or "/bin/false".
NOTE: The shell program must have one of the specified values. The HOME directory
must have a value (i.e., not be allowed to default; this does not include tasks that are
excluded from above).

## 1.222 TSS0-US-000250 IBM z/OS attributes of UNIX user accounts used for account modeling must be defined in accordance with security requirements. (Manual)

Level: CAT II

Use of the OMVS default UID will not be allowed on any classified system.
Define the user identifier (ACID) used to model OMVS user account with a non-writable
home directory, such as "" root, and a non-executable, but existing, binary file,
"/bin/false" or "/bin/echo."

## 1.223 TSS0-UT-000010 The IBM z/OS UNIX Telnet server etc/banner file must have the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Configure the /etc/otelnet/banner file and ensure the text specifies a logon banner in
accordance with DISA requirements.
Alternately, the /etc/banner file may be used in accordance with DISA requirements.

## 1.224 TSS0-UT-000020 The IBM z/OS startup user account for the z/OS UNIX Telnet server must be properly defined. (Manual)

Level: CAT II

The user account used at the startup of "otelnetd" is specified in the "inetd"
configuration file. This account is used to perform the identification and authentication of
the user requesting the session. Because the account is only used until user
authentication is completed, there is no need for a unique account for this function. The
z/OS UNIX kernel account can be used.

## 1.225 TSS0-UT-000030 IBM z/OS HFS objects for the z/OS UNIX Telnet server must be properly protected. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
will review the UNIX permission bits and user audit bits on the HFS directories and files
for the z/OS UNIX Telnet Server. Ensure they conform to the specifications below:
z/OS UNIX TELNET Server HFS Object Security Settings
File Permission Bits User Audit Bits
/usr/sbin/otelnetd 1740 fff
/etc/banner 0744 faf
NOTE: The /usr/sbin/otelnetd object is a symbolic link to /usr/lpp/tcpip/sbin/otelnetd. The
permission and user audit bits on the target of the symbolic link must have the required
settings.
The following represents a hierarchy for permission bits from least restrictive to most
restrictive:
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r--
1 --x
0 --- (most restrictive)
The possible audit bits settings are as follows:
f log for failed access attempts
a log for failed and successful access
• no auditing
The following commands can be used (from a user account with an effective UID(0)) to
update the permission bits and audit bits:

```text
chmod 1740 /usr/lpp/tcpip/sbin/otelnetd
chaudit rwx=f /usr/lpp/tcpip/sbin/otelnetd
chmod 0744 /etc/banner
chaudit w=sf,rx+f /etc/banner
```

## 1.226 TSS0-UT-000040 The IBM z/OS UNIX Telnet server Startup parameters must be properly specified. (Manual)

Level: CAT II

Configure the startup parameters in the inetd.conf file for otelnetd to conform to the
specifications below.
The otelnetd startup command includes the options -D login and -c 900, where:
-D login indicates that messages should be written to the syslogd facility for login and
logout activity.
-c 900 indicates that the Telnet session should be terminated after "15" minutes of
inactivity.
NOTE: "900" is the maximum value; any value between "1" and "900" is acceptable.

## 1.227 TSS0-UT-000050 The IBM z/OS UNIX Telnet server warning banner must be properly specified. (Manual)

Level: CAT II

The otelnetd startup command should not include the option "-h", where:
-h indicates that the logon banner should not be displayed.

## 1.228 TSS0-VT-000010 IBM z/OS System data sets used to support the VTAM network must be properly secured. (Manual)

Level: CAT II

Configure TSS data set rules for all VTAM system data sets restrict access to only
network systems programming staff.
Auditors may have READ access as documented by and approved by the ISSM.
These data sets include libraries containing VTAM load modules and exit routines, and
VTAM start options and definition statements.
The following sample TSS commands show proper permissions for VTAM data sets
(replace "profile" with the profile name of the network systems programming staff
authorities):

```text
TSS PERMIT(profile) DSN(SYS1.VTAM.) ACC(ALL)
TSS PERMIT(profile) DSN('SYS1.VTAMLIB.) ACC(ALL)
TSS PERMIT(profile) DSN(SYS1.VTAM.SISTCLIB.) ACC(ALL)
TSS PERMIT(profile) DSN(SYS3.VTAM.) ACC(ALL)
TSS PERMIT(profile) DSN(SYS3.VTAMLIB.) ACC(ALL)
```

## 1.229 TSS0-VT-000020 IBM z/OS VTAM USSTAB definitions must not be used for unsecured terminals. (Manual)

Level: CAT II

Configure USSTAB definitions to be only used for secure terminals.
Only terminals that are locally attached to the host or connected to the host via secure
leased lines located in a secured area. Only authorized personnel may enter the area
where secure terminals are located.
USSTAB or LOGAPPL definitions are used to control logon from secure terminals.
These terminals can log on directly to any VTAM application (e.g., TSO, CICS, etc.) of
their choice and bypass Session Manager services. Secure terminals are usually locally
attached to the host or connected to the host via a private LAN without access to an
external network. Only authorized personnel may enter the area where secure terminals
are located.

## 1.230 TSS0-ZO-000010 zOSMF resource class(es) must be properly owned in accordance with security requirements. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The TSS Command WHOOWNS should identify any missing resource classes.
The ADDTO (RDT) can be used to define resources to the Resource Descriptor Table.
Ex. TSS ADDTO(RDT) RESCLAS(EJBROLE) ACLS6(READ)
Use the ADDTO command function to assign appropriate resource ownership.

## 1.231 TSS0-ZO-000020 zOSMF resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure ICSF access for resources in accordance with Site Security Plan.
