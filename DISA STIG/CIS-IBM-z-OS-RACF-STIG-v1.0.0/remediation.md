# Remediation steps - CIS IBM z OS RACF STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 RACF-CE-000010 Certificate Name Filtering must be implemented with appropriate authorization and documentation. (Manual)

Level: CAT II

Ensure any certificate name filtering rules in use are documented and approved by the
ISSM.

## 1.2 RACF-CE-000020 Expired digital certificates must not be used. (Manual)

Level: CAT II

If the certificate is a user or device certificate with a status of TRUST, follow procedures
to obtain a new certificate or re-key certificate. If it is an expired CA certificate remove it.

## 1.3 RACF-CE-000030 All digital certificates in use must have a valid path to a trusted certification authority (CA). (Manual)

Level: CAT II

Remove and/or replace certificates with a status of TRUST whose issuer's distinguished
name does not lead to a DOD PKI Root Certification Authority, External Root
Certification Authority (ECA), or an approved External Partner PKI's Root Certification
Authority.
Reference the DOD Cyber Exchange website for complete information as to which
certificates may be acceptable (https://public.cyber.mil/pki-pke/interoperability/ or
https://cyber.mil/pki-pke/interoperability/).

## 1.4 RACF-ES-000010 IBM RACF must limit Write or greater access to SYS1.NUCLEUS to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
SYS1.NUCLEUS.
Configure the WRITE or greater access to SYS1.NUCLEUS to be limited to system
programmers only and all WRITE or greater access is logged.

## 1.5 RACF-ES-000020 IBM RACF must limit Write or greater access to libraries that contain PPT modules to system programmers only. (Manual)

Level: CAT III

Configure the WRITE or greater access to libraries containing PPT modules to be
limited to system programmers only and all WRITE or greater access is logged.

## 1.6 RACF-ES-000030 IBM RACF must limit WRITE or greater access to LINKLIST libraries to system programmers only. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect the LINKLIST libraries.
Configure the WRITE or greater access to LINKLIST libraries to be limited to system
programmers only and all WRITER or greater access is logged.

## 1.7 RACF-ES-000040 IBM RACF emergency USERIDs must be properly defined. (Manual)

Level: CAT II

Configure emergency USERIDs to have access granted only authorizes those
resources required to support the specific functions of either DASD Recovery or System
Administration.
Ensure the following items are in effect regarding emergency userids:
At a minimum an emergency userids will exists with the security administration
attributes specified in accordance with the following requirements:
• Userids exist to perform RACF security administration only. These userids are
defined to RACF with the system-SPECIAL attribute. They must not have the
OPERATIONS attribute. Emergency userids will have either SPECIAL or
OPERATIONS but not both.
• Userids can be defined to perform operating system functions. Such userids
must be defined without any RACF security administration privileges. These
userids are defined to RACF with the system-OPERATIONS attribute, FULL
access to all DASD volumes resources as well as the FACILITY Class
STGADMN profiles. They must not have the SPECIAL attribute.
NOTE: A user who has the system-OPERATIONS attribute has FULL access
authorization to all RACF-protected resources in the DASDVOL/GDASDVOL resource
classes. However, if their userid or any associated group (i.e., default or connect) is in
the access list of a resource profile, they will only have the access specified in the
access list since access lists override OPERATIONS.
• Userids exist to perform RACF security administration only. These userids are
defined to RACF with the system-SPECIAL attribute. They must not have the
OPERATIONS attribute. Emergency userids will have either SPECIAL or
OPERATIONS but not both.
• All emergency userids are defined to RACF and SYS1.UADS. See TSO
Command Ref for info on adding users to UADS.
• All emergency userids are to be implemented with logging to provide an audit
trail of their activities. This is accomplished with the UAUDIT attribute via the
command:
ALU UAUDIT
• All emergency userids will have distinct, different passwords in SYS1.UADS and
in RACF, and the site is to establish procedures to ensure that the passwords
differ. The password for any ID in SYS1.UADS is never to match the password
for the same ID in RACF.
• All emergency userids will have documented procedures - such as a COOP Plan
- to provide a mechanism for the use of the IDs. Their release for use is to be
logged, and the log is to be maintained by the ISSO. When an emergency
userids is released for use, its password is to be reset by the ISSO within 12
hours.
If no emergency userids are in use on the system develop and document a procedure to
manage emergencies access to the system.

## 1.8 RACF-ES-000050 IBM RACF SETROPTS LOGOPTIONS must be properly configured. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
Ensure that the following LOGOPTIONS are specified:

```text
LOGOPTIONS "FAILURES" CLASSES = <all the classes listed in the "ACTIVE" class as a minimum>
LOGOPTIONS "NEVER" CLASSES = NONE
```

The other LOGOPTIONS may be site determined.

## 1.9 RACF-ES-000060 IBM RACF must protect memory and privileged program dumps in accordance with proper security requirements. (Manual)

Level: CAT II

Memory and privileged program dump resources are provided via resources in the
FACILITY resource class. Configure these resources to the ESM as specified in the
following.
(Note: The resources and/or resource prefixes identified below are examples of a
possible installation. The actual resources and/or resource prefixes are determined
when the product is actually installed on a system through the product's installation
guide and can be site specific.)
Below is listed the access requirements for memory and privileged program dump
resources. Ensure the guidelines for the resource type, resources, and/or generic
equivalent are followed. When protecting the facilities for dumps lists via the FACILITY
resource class, ensure that the following items are in effect:
IEAABD.
IEAABD.DMPAUTH.
IEAABD.DMPAKEY.
The RACF resource rules for the resources specify UACC(NONE) and NOWARNING.
Ensure that no access is given to "IEAABD." resource.
Example:
RDEF FACILITY IEAABD.** UACC(NONE) OWNER(owner group) AUDIT(ALL(READ))
IEAABD.DMPAUTH. READ access is limited to authorized users that have a valid job
duties requirement for access. WRITE or greater access will be restricted to system
programming personnel and access will be logged.
Example:
RDEF FACILITY IEAABD.DMPAUTH.** UACC(NONE) OWNER(owner group)
AUDIT(ALL(UPDATE))
PERMIT IEAABD.DMPAUTH.** CLASS(FACILITY) ID(authusers) ACCESS(READ)
PERMIT IEAABD.DMPAUTH.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
IEAABD.DMPAKEY. access will be restricted to system programming personnel and
access will be logged.
Example:
RDEF FACILITY IEAABD.DMPAKEY.** UACC(NONE) OWNER(owner group)
AUDIT(ALL(READ))
PERMIT IEAABD.DMPAKEY.** CLASS(FACILITY) ID(syspsmpl) ACCESS(READ)

## 1.10 RACF-ES-000070 IBM z/OS system commands must be properly protected. (Manual)

Level: CAT II

z/OS system commands provide control over z/OS functions and can compromise
security if misused. These commands are subject to various types of potential abuse.
For this reason, it is necessary to place restrictions on the z/OS system commands that
can be entered by particular operators.
Some commands are particularly dangerous and should only be used when all less
drastic options have been exhausted. Misuse of these commands can create a situation
in which the only recovery is an IPL.
Apply the following recommendations when implementing security:
The MVS.** resource is defined to the OPERCMDS class with an access of NONE and
all (i.e., failures and successes) access logged.
Access to z/OS system commands defined in the entitled MVS commands, RACF
access authorities, and resource names, in the IBM z/OS MVS System Commands
manual is restricted to the appropriate personnel (e.g., operations staff, systems
programming personnel, general users).
The (MVS.SEND) Command will not be a finding if used by all.
Display commands and others as deemed by the site IAW site security plan may be
allowed for all users with no logging. The (MVS.SEND) Command will not be a finding if
used by all.
All elevated access (i.e., failures and successes) to specific z/OS system commands is
logged.
A sample set of commands to define and permit access to system command resources
is shown here:
RDEF OPERCMDS MVS.** UACC(NONE) OWNER() AUDIT(ALL(READ)) DATA("set
up deny-by-default profile')
Then, in accordance with the referenced table, use the following template to define
profiles for each command:
RDEF OPERCMDS UACC(NONE) OWNER() AUDIT(ALL(READ))
PERMIT CLASS(OPERCMDS) ID() ACCESS()

## 1.11 RACF-ES-000080 IBM RACF must properly define users that have access to the CONSOLE resource in the TSOAUTH resource class. (Manual)

Level: CAT II

Evaluate the impact of correcting any deficiencies. Develop a plan of action and
implement the required changes.
Ensure the following items are in effect for all MCS consoles:
Define a profile protecting the use of the CONSOLE command within TSO. A sample
command to accomplish this is shown here: RDEF TSOAUTH CONSOLE
UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
Permit only authorized users. A sample command to accomplish this is shown here: PE
CONSOLE CL(TSOAUTH) ID()
Set up the OPERPARM segment in corresponding user-class entry. A sample
command to accomplish this is shown here: ALU OPERPARM(AUTH(INFO))
Userids are restricted to READ access to the MVS.MCSOPER.userid resource defined
in the OPERCMDS resource class. A sample command to accomplish this is shown
here using the GLOBAL class:
RDEF GLOBAL OPERCMDS ADDMEM(MVS.MCSOPER.&RACUID/READ)
OWNER(ADMIN)

## 1.12 RACF-ES-000090 The IBM RACF FACILITY resource class must be active. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a list
of ACTIVE classes.
The FACILITY Class is activated with the command SETR CLASSACT(FACILITY).
Generic profiles and commands should also be enabled with the command SETR
GENERIC(FACILITY) GENCMD(FACILITY).
IBM recommends RACLISTing the FACILITY Class which is accomplished with the
command SETR RACL(FACILITY).

## 1.13 RACF-ES-000100 The IBM RACF OPERCMDS resource class must be active. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a list
of ACTIVE classes.
The OPERCMDS Class is activated with the command SETR
CLASSACT(OPERCMDS).
Generic profiles and commands should also be enabled with the command SETR
GENERIC(OPERCMDS) GENCMD(OPERCMDS).
IBM recommends RACLISTing the OPERCMDSClass which is accomplished with the
command SETR RACL(OPERCMDS).

## 1.14 RACF-ES-000110 The IBM RACF MCS consoles resource class must be active. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a list
of ACTIVE classes.
The CONSOLE Class is activated with the command SETR CLASSACT(CONSOLE).
Generic profiles and commands should also be enabled with the command SETR
GENERIC(CONSOLE) GENCMD(CONSOLE).
IBM recommends RACLISTing the CONSOLE Class which is accomplished with the
command SETR RACL(CONSOLE).

## 1.15 RACF-ES-000120 IBM RACF CLASSACT SETROPTS must be specified for the TEMPDSN class. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a list
of ACTIVE classes.
The TEMPDSN Class is activated with the command SETR CLASSACT(TEMPDSN).
Generic profiles and commands should also be enabled with the command SETR
GENERIC(TEMPDSN) GENCMD(TEMPDSN).
IBM recommends RACLISTing the TEMPDSN Class which is accomplished with the
command SETR RACL(TEMPDSN).

## 1.16 RACF-ES-000130 IBM RACF started tasks defined with the trusted attribute must be justified. (Manual)

Level: CAT II

Review assignment of the TRUSTED attribute in ICHRIN03 and/or the STARTED
resource class. Ensure only those trusted STCs that are listed in the IBM z/OS MVS
Initialization and Tuning Reference have been granted this authority. Evaluate the
impact of correcting the deficiency. Develop a plan of action and implement the
changes. While the actual list may vary based on local site requirements and software
configuration, the started tasks listed in the IBM z/OS MVS Initialization and Tuning
Reference is an approved list of started tasks that may be considered trusted started
procedures. Guidelines for reference:
Assign the TRUSTED attribute when one of the following conditions applies:
-The started procedure or address space creates or accesses a wide variety of
unpredictably named data sets within your installation.
-Insufficient authority to an accessed resource might risk an unsuccessful IPL or other
system problem.
-Avoid assigning TRUSTED to a z/OS started procedure or address space unless it is
listed here or you are instructed to do so by the product documentation.
Additionally external security managers are candidates for trusted attribute. Any other
started tasks not listed or not covered by the guidelines are a finding unless approval by
the Authorizing Official.
The TRUSTED attribute can be removed from a STARTED class profile using the
command:
RALT STARTED STDATA(TRUSTED(NO))
If the STARTED class is RACLISTed then a refresh command is necessary:
SETR RACL(STARTED) REFRESH
If any Started Tasks exist with the PRIVILEGED attribute then take the following action
to remove this attribute:
RALT STARTED STDATA(PRIVILEGED(NO))
If the STARTED class is RACLISTed then a refresh command is necessary:
SETR RACL(STARTED) REFRESH

## 1.17 RACF-ES-000140 IBM RACF USERIDs possessing the Tape Bypass Label Processing (BLP) privilege must be justified. (Manual)

Level: CAT II

Review all USERIDs with the BLP attribute. Ensure documentation providing
justification for access is maintained and filed with the ISSO, and that unjustified access
is removed.
BLP is controlled thru the FACILITY class profile ICHBLP. Access is removed with the
following command:
PE ICHBLP CL(FACILITY) id() DELETE
a subsequent REFRESH of the FACILITY class may be required via the command:
SETR RACL(FACILITY) REFRESH

## 1.18 RACF-ES-000150 IBM RACF DASD volume-level protection must be properly defined. (Manual)

Level: CAT II

Develop a plan of action to implement the required changed.
Define profiles in the "DASDVOL" class. A sample command is provided here:
RDEF DASDVOL ** UACC(NONE) OWNER(\<StgMgmtGrp\>) AUDIT(ALL(READ)).
More specific "DASDVOL" profiles should be defined to protect groups of "DASDVOLs".
A sample command to create a profile protecting all DASDVOLs beginning with "SYS"
is provided here:
RDEF DASDVOL SYS* UACC(NONE) OWNER(\<StgMgmtGrp\>) AUDIT(ALL(READ)).
Permission can be granted to "DASDVOL" profiles. A sample command is provided
here:
PE SYS* CLASS(DASDVOL) ID() ACCESS(ALTER)
If any profiles are in "WARN" mode, they should be reset. A sample command is
provided here:
RALT DASDVOL NOWARN.
Note that the "GDASDVOL" class can also be used. See the RACF Security Admin
Guide for more information.

## 1.19 RACF-ES-000160 IBM Sensitive Utility Controls must be properly defined and protected. (Manual)

Level: CAT II

Note: The resources and/or resource prefixes identified below are examples of a
possible installation. The actual resource type, resources, and/or resource prefixes are
determined when the product is actually installed on a system through the product's
installation guide and can be site specific.
Ensure that all Sensitive Utility Controls resources and/or generic equivalent are
properly protected according to the site security plan.
Use Sensitive Utility Controls table below that lists the resources, access requirements,
and logging requirements for Sensitive Utilities, ensuring the following guidelines are
followed:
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
The RACF resources as designated in the table above are defined with a default access
of NONE.
The RACF resource access authorizations restrict access to the appropriate personnel
as designated in the table above.
The RACF resource rules for the resources designated in the table above specify
UACC(NONE) and NOWARNING.
The following commands are provided as a sample for implementing resource controls:
RDEF PROGRAM AHLGTF ADDMEM('SYS1.LINKLIB'//NOPADCHK) -
DATA('ADDED PER SRR PDI RACF0770 ') -
AUDIT(ALL(READ)) UACC(NONE) OWNER(ADMIN)
PERMIT AHLGTF CLASS(PROGRAM) ID(stcgsmpl)

## 1.20 RACF-ES-000170 IBM RACF Global Access Checking must be restricted to appropriate classes and resources. (Manual)

Level: CAT II

Configure Global Access Checking to be appropriately administered.
Evaluate the impact associated with implementation of the control option. Develop
approval documentation and a plan of action to implement the control option as
specified in the example below:
RALT GLOBAL class-name
ADDMEM (resourcename)/accesslevel)

## 1.21 RACF-ES-000180 IBM RACF access to the System Master Catalog must be properly protected. (Manual)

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
programmer access for system-level maintenance that meets the following specific
case:
• The batch job or procedure must be documented in the SITE Security Plan.
• Reside in a data set that is restricted to systems programmers' access only.
All greater than read access must be logged.

## 1.22 RACF-ES-000190 IBM RACF must limit Write or greater access to SYS1.UADS to system programmers only, and WRITE or greater access must be limited to system programmer personnel and/or security personnel. (Manual)

Level: CAT I

Evaluate the impact of correcting any deficiency. Develop a plan of action and
implement the changes as required to protect SYS1.UADS.
SYS1.UADS WRITE or Greater authority is limited to the systems programming staff.
READ and/or UPDATE access should be limited to the security staff.
READ access is limited to Auditors when included in the site security plan.
Configure allocate access to SYS1.UADS to be limited to system programmers only,
Read and Update access to SYS1.UADS to be limited to system programmer personnel
and/or security personnel, and all dataset access is logged.

## 1.23 RACF-ES-000200 IBM z/OS must protect dynamic lists in accordance with proper security requirements. (Manual)

Level: CAT I

Configure the Dynamic List resources to be defined to the RACF FACILITY resource
class and protected. Only system programmers and a limited number of authorized
users and approved authorized Started Tasks are able to issue these commands. All
access is logged.
The required CSV-prefixed Facility Class resources are listed below. These resources
or generic equivalents should be defined and permitted as required with only z/OS
systems programmers and logging enabled. Minimum required list of CSV-prefixed
resources:
CSVAPF.**
CSVAPF.MVS.SETPROG.FORMAT.DYNAMIC
CSVAPF.MVS.SETPROG.FORMAT.STATIC
CSVDYLPA.**
CSVDYLPA.ADD.**
CSVDYLPA.DELETE.**
CSVDYNEX.**
CSVDYNEX.LIST
CSVDYNL.**
CSVDYNL.UPDATE.LNKLST
CSVLLA.**
Limit authority to those resources to z/OS systems programmers. Restrict to the
absolute minimum number of personnel with AUDIT(ALL(READ)) and UPDATE access.
Sample commands are shown here to accomplish this:
RDEF FACILITY CSVAPF.** UACC(NONE) OWNER(syspsmpl) AUDIT(ALL(READ))
RDEF FACILITY CSVAPF.MVS.SETPROG.FORMAT.DYNAMIC.** UACC(NONE)
OWNER(syspsmpl) AUDIT(ALL(READ))
RDEF FACILITY CSVAPF.MVS.SETPROG.FORMAT.STATIC.** UACC(NONE)
OWNER(syspsmpl) AUDIT(ALL(READ))
PERMIT CSVAPF.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVAPF.MVS.SETPROG.SETPROG.FORMAT.DYNAMIC.**
CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVAPF.MVS.SETPROG.SETPROG.FORMAT.STATIC.** CLASS(FACILITY)
ID(syspsmpl) ACCESS(UPDATE)
The CSVDYLPA.ADD resource will be permitted to products BMC Mainview, CA 1, and
CA Common Services STC userids with AUDIT(ALL(READ)) and UPDATE access.
The CSVDYLPA.DELETE resource will be permitted to products CA 1 and CA Common
Services STC userids with AUDIT(ALL(READ)) and UPDATE access.
Sample commands are shown here to accomplish one set of resources:
RDEF FACILITY CSVDYLPA.** UACC(NONE) OWNER(syspsmpl) AUDIT(ALL(READ))
RDEF FACILITY CSVDYLPA.ADD.** UACC(NONE) OWNER(syspsmpl)
AUDIT(ALL(READ))
RDEF FACILITY CSVDYLPA.DELETE.** UACC(NONE) OWNER(syspsmpl)
AUDIT(ALL(READ))
PERMIT CSVDYLPA.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVDYLPA.** CLASS(FACILITY) ID(BMC Mainview STC userid)
ACCESS(UPDATE)
PERMIT CSVDYLPA.** CLASS(FACILITY) ID(CA 1 STC userid) ACCESS(UPDATE)
PERMIT CSVDYLPA.** CLASS(FACILITY) ID(CCS STC userid) ACCESS(UPDATE)
PERMIT CSVDYLPA.ADD.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVDYLPA.ADD.** CLASS(FACILITY) ID(BMC Mainview STC userid)
ACCESS(UPDATE)
PERMIT CSVDYLPA.ADD.** CLASS(FACILITY) ID(CA 1 STC userid)
ACCESS(UPDATE)
PERMIT CSVDYLPA.ADD.** CLASS(FACILITY) ID(CCS STC userid)
ACCESS(UPDATE)
PERMIT CSVDYLPA.DELETE.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVDYLPA.DELETE.** CLASS(FACILITY) ID(CA 1 STC userid)
ACCESS(UPDATE)
PERMIT CSVDYLPA.DELETE.** CLASS(FACILITY) ID(CCS STC userid)
ACCESS(UPDATE)
The CSVDYNEX.LIST resource and/or generic equivalent will be defined with
AUDIT(FAILURE(READ)SUCCESS(UPDATE)) and UPDATE access restricted to
system programming personnel.
The CSVDYNEX.LIST resource and/or generic equivalent will be defined with READ
access restricted to auditors.
Sample commands are shown here to accomplish this:
RDEF FACILITY CSVDYNEX.** UACC(NONE) OWNER(syspsmpl) -
AUDIT(ALL(READ))
RDEF FACILITY CSVDYNEX.LIST.** UACC(NONE) OWNER(syspsmpl) -
AUDIT(FAILURE(READ)SUCCESS(UPDATE))
PERMIT CSVDYNEX.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVDYNEX.LIST.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVDYNEX.LIST.** CLASS(FACILITY) ID(smplsmpl) ACCESS(READ)
The CSVLLA resource will be permitted to CICS and CONTROL-O STC userids with
AUDIT(ALL(READ)) and UPDATE access.
Sample commands are shown here to accomplish one set of resources:
RDEF FACILITY CSVLLA.** UACC(NONE) OWNER(syspsmpl) AUDIT(ALL(READ))
PERMIT CSVLLA.** CLASS(FACILITY) ID(syspsmpl) ACCESS(UPDATE)
PERMIT CSVLLA.** CLASS(FACILITY) ID(CICS STC userids) ACCESS(UPDATE)
PERMIT CSVLLA.** CLASS(FACILITY) ID(CONTROL-O STC userid)
ACCESS(UPDATE)

## 1.24 RACF-ES-000210 IBM RACF allocate access to system user catalogs must be properly protected. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect USER CATALOGS.
Configure ESM rules for allocate access to USER CATALOGS, limited to system
programmers only, and all allocate access is logged.
Configure ESM rules for the USER CATALOGS to allow any products or procedures
system programmer access for system-level maintenance that meets the following
specific case:
• The batch job or procedure must be documented in the SITE Security Plan.
• Reside in a data set that is restricted to systems programmers' access only.
Note: If the USER CATALOGS contain SMS managed data sets READ access is
sufficient to allow user operations. If the USER CATALOGS do not contain SMS
managed data sets UPDATE access is required for user operation.

## 1.25 RACF-ES-000220 IBM RACF must limit WRITE or greater access to System backup files to system programmers and/or batch jobs that perform DASD backups. (Manual)

Level: CAT II

Obtain the high level indexes to backup data sets names define their access to be
restricted by the System's ESM to System Programmers and batch jobs that perform
the backups. Define READ Access to system backup data sets to be limited to auditors
and others approved by the ISSM.

## 1.26 RACF-ES-000230 IBM RACF must limit access to SYS(x).TRACE to system programmers only. (Manual)

Level: CAT II

Configure the ESM access to SYS1.TRACE to be limited to system programmers or
started tasks that perform GTF processing.
Other user access can be granted as documented and approved by the ISSM.

## 1.27 RACF-ES-000240 IBM RACF batch jobs must be properly secured. (Manual)

Level: CAT II

Configure each batch job userid used for batch submission by a Job Scheduler (e.g.,
CONTROL-M, CA-7, CA-Scheduler, etc.) is defined as an execution-userid in a
SURROGAT resource class profile. For example:
RDEFINE SURROGAT execution-userid.SUBMIT UACC(NONE)
OWNER(execution-userid)
Configure Job Scheduler userids (i.e., surrogate-userid) are permitted surrogate
authority to the appropriate SURROGAT profiles. For example:
PERMIT execution-userid.SUBMIT CLASS(SURROGAT)
ID(surrogate-userid) ACCESS(READ)

## 1.28 RACF-ES-000250 IBM RACF batch jobs must be protected with propagation control. (Manual)

Level: CAT II

Add a PROPCNTL profile for each userid associated with a job scheduler (e.g.,
CONTROL-M, CA-7, etc.) or a MUSASS able to submit batch jobs (e.g., CA-ROSCOE,
etc.).
A sample command is shown here:
RDEF PROPCNTL controlm UACC(NONE) OWNER(ADMIN)

## 1.29 RACF-ES-000260 IBM RACF must limit Write or greater access to SYS1.IMAGELIB to system programmers only. (Manual)

Level: CAT I

Configure UPDATE and/or ALLOCATE access to SYS1.IMAGELIB to be limited to
system programmers only and all WRITE or greater access is logged.
Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect SYS1.IMAGELIB.
SYS1.IMAGELIB is automatically APF-authorized. This data set contains modules,
images, tables, and character sets which are essential to system print services.

## 1.30 RACF-ES-000270 IBM RACF must limit Write or greater access to SYS1.SVCLIB to appropriate authorized users. (Manual)

Level: CAT I

Configure Write or greater access to SYS1.SVCLIB to be limited to system
programmers only and all WRITE or greater access is logged and reviewed. Evaluate
the impact of correcting the deficiency. Develop a plan of action and implement the
changes for SYS1.SVCLIB. SYS1.SVCLIB contains SVCs and I/O appendages as
such: they are very powerful and will be strictly controlled to avoid compromising system
integrity.

## 1.31 RACF-ES-000280 IBM RACF must limit Write or greater access to SYS1.LPALIB to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
SYS1.LPALIB.
Configure WRITE or greater access to SYS1.LPALIB to be limited to system
programmers only and all WRITE or greater access is logged.

## 1.32 RACF-ES-000290 IBM z/OS libraries included in the system REXXLIB concatenation must be properly protected. (Manual)

Level: CAT I

Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes required to protect APF Authorized Libraries.
Configure ESM dataset rules to limit WRITE or greater access to libraries included in
the system REXXLIB concatenation to system programmers only.
Configure ESM dataset rules allow READ access to only appropriate Started Tasks and
Auditors.
Configure ESM dataset rules to log UPDATE and/or ALTER access (i.e., successes and
failures).

## 1.33 RACF-ES-000300 IBM RACF must limit write or greater access to all LPA libraries to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
LPA Libraries.
Configure the WRITE or greater access to all LPA libraries to be limited to system
programmers only and all WRITE or greater access is logged.

## 1.34 RACF-ES-000310 IBM RACF must limit Write or greater access to libraries containing EXIT modules to system programmers only. (Manual)

Level: CAT I

Using the ESM, protect the data sets associated with all product exits installed in the
z/OS environment. This reduces the potential of a hacker adding a routine to a library
and possibly creating an exposure. Confirm that all exits are tracked using a CMP.
Develop usermods to include the source/object code used to support the exits. Have
systems programming personnel review all z/OS and other product exits to confirm that
the exits are required and are correctly installed.
Configure ESM Dataset rules for all WRITE or greater access to libraries containing
z/OS and other system-level exits will be logged using the ACP's facilities. Only systems
programming personnel will be authorized to update the libraries containing z/OS and
other system-level exits.

## 1.35 RACF-ES-000330 IBM RACF must limit access to SYSTEM DUMP data sets to system programmers only. (Manual)

Level: CAT II

Configure data set rules for access to SYSTEM DUMP data set(s) to be limited to
system programmers only, unless a letter justifying access is filed with the ISSO in the
site security plan.
Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes required to restrict access to these data sets.

## 1.36 RACF-ES-000340 IBM RACF must limit WRITE or greater access to all APF-authorized libraries to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
APF Authorized Libraries.
Configure, WRITE, or greater access to all APF-authorized libraries to be limited to
system programmers only and all WRITE or greater access is logged.

## 1.37 RACF-ES-000320 IBM RACF must limit WRITE or greater access to all system-level product installation libraries to system programmers. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect System-level product installation libraries.
Configure allocate access to all system-level product execution libraries to be limited to
system programmers only.

## 1.38 RACF-ES-000350 IBM RACF access to SYS1.LINKLIB must be properly protected. (Manual)

Level: CAT II

Configure the ESM rules for SYS1.LINKLIB to limit access to system programmers only
and all update and allocate access is logged.

## 1.39 RACF-ES-000365 The IBM RACF System REXX IRRPHREX security data set must be properly protected. (Manual)

Level: CAT II

Configure read access to be restricted to security administrators, systems
programmers, and auditors.
Establish a procedure documented with the ISSM that defines a change management
process to provide mechanism for granting Update access to security administrators on
an exception basis. The process should contain procedures to revoke access when
documented update is completed.
Configure all failures and successes data set access authorities for RACF data set that
contains the Password exit to be logged.
Examples:
ad 'sys3.racf.rexxlib.' uacc(none) owner(sys3) -
audit(all(read))
Permit 'sys3.racf.rexxlib.' id( AXRUSER) acc(r)
Permit 'sys3.racf.rexxlib.**' id() acc(u)

## 1.40 RACF-ES-000360 The IBM RACF System REXX IRRPWREX security data set must be properly protected. (Manual)

Level: CAT I

Configure read access to be restricted to security administrators, systems
programmers, and auditors.
Establish a procedure documented with the ISSM that defines a change management
process to provide mechanism for granting Update access to security administrators on
an exception basis. The process should contain procedures to revoke access when
documented update is completed.
Configure all failures and successes data set access authorities for RACF data set that
contains the Password exit to be logged.
Examples:
ad 'sys3.racf.rexxlib.' uacc(none) owner(sys3) -
audit(all(read))
Permit 'sys3.racf.rexxlib.' id( AXRUSER) acc(r)
Permit 'sys3.racf.rexxlib.**' id() acc(u)

## 1.41 RACF-ES-000380 IBM RACF must limit access to data sets used to back up and/or dump SMF collection files to appropriate users and/or batch jobs that perform SMF dump processing. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect datasets used to backup and/or dump SMF collection files.
Configure data set rules for the SMF dump/backup files to restrict WRITE or greater
access to authorized DISA and site personnel (e.g., systems programmers and batch
jobs that perform SMF processing).
Configure data set rules for the SMF dump/backup files to restrict UPDATE access to
others approved the ISSM.
Configure data set rules for the SMF dump/backup files to restrict READ access to
authorized auditors and others approved by the ISSM.
Ensure that all WRITE or greater access authority to SMF history files will be logged
using the ESM's facilities.

## 1.42 RACF-ES-000370 IBM RACF security data sets and/or databases must be properly protected. (Manual)

Level: CAT I

Review access authorization to critical security database files. Evaluate the impact of
correcting the deficiency. Develop a plan of action and implement the changes required
to protect the ESM files.
Configure READ and/or greater access to all ESM files and/or databases are limited to
system programmers and/or security personnel, and/or batch jobs that perform ESM
maintenance. READ access can be given to auditors and DASD batch. All accesses to
ESM files and/or databases are logged.

## 1.43 RACF-ES-000390 IBM RACF must limit all system PROCLIB data sets to system programmers only. (Manual)

Level: CAT I

Configure ESM dataset rules to restrict all WRITE and/or greater access to all
PROCLIBs referenced in the Master JCL and JES2 or JES3 procedure for started tasks
(STCs) and TSO logons to systems programming personnel only.
Suggestion on how to update system to be compliant with this vulnerability:
NOTE: All examples are only examples and may not reflect your operating environment.
Obtain only the PROCLIB data sets that contain STC and TSO procedures. The data
sets to be reviewed are obtained using the following steps:
• All data sets contained in the MSTJCLxx member in the DD statement
concatenation for IEFPDSI and IEFJOBS.
• The data set in the PROCxx DD statement concatenation that is within the JES2
procedure or identified in the JES2 dynamic PROCLIB definitions. The specific
PROCxx DD statement that is used is obtained from the PROCLIB entry for the
JOBCLASSes of STC and TSU. The following are the data sets the process will
obtain for analysis:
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
• Remove all application PROCLIB data sets from MSTJCLxx and JES2
procedures. The customer will have all JCL changed to use the JCLLIB JCL
statement to refer to the application PROCLIB data sets.
Example:
//USERPROC JCLLIB ORDER=(SYS4.USERPROC)
• Remove all access to the application PROCLIB data sets and only authorize
system programming personnel WRITE and/or greater access to these data sets.
• Document the application PROCLIB data set access for the customers that
require WRITE and/or greater access. Use this documentation as justification for
the inappropriate access created by the scripts.
• Change MSTJCLxx and JES2 procedure to identify STC and TSO PROCLIB
data sets separate from application PROCLIB data sets. The following is a list of
actions that can be performed to accomplish this recommendation:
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

## 1.44 RACF-ES-000400 IBM RACF must limit access to System page data sets (i.e., PLPA, COMMON, and LOCALx) to system programmers. (Manual)

Level: CAT II

Configure the ESM data set rules for system page data sets (PLPA, COMMON, and
LOCAL) to restrict access to only systems programming personnel.
Auditors may be allowed READ Access as approved by the ISSM.

## 1.45 RACF-ES-000410 IBM z/OS MCS consoles access authorization(s) for CONSOLE resource(s) must be properly protected. (Manual)

Level: CAT II

Define all MCS consoles to the CONSOLE resource class and configure READ access
to be limited to operators and system programmers.
Configure the MCS console resources defined to z/OS and the ESM to conform to those
outlined below.
Each console defined in the CONSOLxx parmlib member is defined to RACF with a
corresponding profile in the CONSOLE resource class. See the IBM zOS
OPERATIONS AND PLANNING guide for further information.
Each CONSOLE profile is defined with UACC(NONE).
Example:
RDEF CONSOLE MMDMST UACC(NONE) OWNER(syspsmpl)
RDEF CONSOLE MMD041 UACC(NONE) OWNER(syspsmpl)
RDEF CONSOLE MMDSCN UACC(NONE) OWNER(syspsmpl)
RDEF CONSOLE ** UACC(NONE) OWNER(syspsmpl) DATA(** represents all
consoles not specifically defined)
Do not permit any user or group access to the ** profile. If a new console is added to the
CONSOLxx member it will be covered by this profile and a subsequent error will display
in the log, which will allow identification of the undefined console.
The userid associated with each console will have READ access to the corresponding
resource defined in the CONSOLE resource class. A sample command file to
accomplish this is shown here:
PE MMDMST CL(CONSOLE) ID(mmdmst)
PE MMDSCN CL(CONSOLE) ID(mmdscn)
PE MMD041 CL(CONSOLE) ID(mmd041)
Access authorization for CONSOLE resources restricts READ access to operations and
system programming personnel or authorized personnel. A sample command file
showing a permission of READ access for sysprogs and operators is shown here:
PE MMDMST CL(CONSOLE) ID(syspsmpl opersmpl)
PE MMDSCN CL(CONSOLE) ID(syspsmpl opersmpl)
PE MMD041 CL(CONSOLE) ID(syspsmpl opersmpl)

## 1.46 RACF-ES-000420 IBM RACF must limit WRITE or greater access to the JES2 System data sets (e.g., Spool, Checkpoint, and Initialization parameters) to system programmers only. (Manual)

Level: CAT II

Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes as required to protect JES2 System datasets (spool,
checkpoint, and parmlib datasets).
Configure WRITE or greater access to JES2 System datasets (spool, checkpoint, and
parmlib datasets) to be limited to system programmers only.
Access other than this should be documented and approved by the ISSO (for example,
all SYS1.HASP* data sets).

## 1.47 RACF-ES-000430 The IBM z/OS IEASYMUP resource must be protected in accordance with proper security requirements. (Manual)

Level: CAT II

Ensure that the System level symbolic resources are defined to the FACILITY resource
class and protected. UPDATE access to the System level symbolic resources are
limited to System Programmers, DASD Administrators, and/or Tape Library personnel.
All access is logged. Ensure the guidelines for the resources and/or generic equivalent
are followed.
Limit access to the IEASYMUP resources to above personnel with UPDATE and/or
greater access.
The following commands are provided as a sample for implementing resource controls:
rdef facility ieasymup.* uacc(none) owner(admin) -
audit(all(read)) -
data('protected per acp00350')
rdef facility ieasymup.symbolname uacc(none) owner(admin) -
audit(all(read)) -
data('protected per acp00350')
pe ieasymup.symbolname cl(facility) id(\<dasdsmpl) acc(u)
pe ieasymup.symbolname cl(facility) id(\<syspsmpl) acc(u)
pe ieasymup.symbolname cl(facility) id(\<tapesmpl) acc(u)

## 1.48 RACF-ES-000440 The IBM RACF JES(BATCHALLRACF) SETROPTS value must be set to JES(BATCHALLRACF). (Manual)

Level: CAT II

Configure JES(BATCHALLRACF) SETROPTS value to be set to
JES(BATCHALLRACF). This specifies that JES is to test for a userid and password on
the job statement or for propagated RACF identification information for all batch jobs.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a
status of JES BATCHALLRACF.
JES BATCHALLRACF is activated with the command SETR JES(BATCHALLRACF).

## 1.49 RACF-ES-000460 The IBM z/OS JES(XBMALLRACF) SETROPTS value must be set to JES(XBMALLRACF). (Manual)

Level: CAT II

Configure JES(XBMALLRACF) SETROPTS value to be set to JES(XBMALLRACF).
This specifies that JES is set to test for a userid and password on the job statement or
for propagated RACF identification information for all jobs run under the execution batch
monitor.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a
status of JES-XBMALLRACF.
XBMALLRACF is activated with the command SETR XBMALLRACF.

## 1.50 RACF-ES-000470 IBM RACF OPERAUDIT SETROPTS value must set to OPERAUDIT. (Manual)

Level: CAT II

NOTE: The RACF AUDITOR attribute is required in order to specify SETROPTS
OPERAUDIT and also to display the OPERAUDIT attribute with the SETROPTS LIST
command.
Configure the OPERAUDIT SETROPTS value to be set to OPERAUDIT. This specifies
that RACF logs all actions such as accesses to resources and commands for a user
who has operations or group operations attribute.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a list
of ATTRIBUTES.
Logging of all actions, such as accesses to resources and commands, allowed only
because a user has the OPERATIONS or group-OPERATIONS attribute is activated
with the command SETR OPERAUDIT.

## 1.51 RACF-ES-000480 The IBM RACF PASSWORD(REVOKE) SETROPTS value must be specified to revoke the userid after three invalid logon attempts. (Manual)

Level: CAT II

Ensure that PASSWORD(REVOKE) SETROPTS value is set to "1" or "2". This specifies
the number of consecutive incorrect password attempts RACF allows before it revokes
the USERID on the next incorrect attempt. If REVOKE is specified, ensure INITSTATS
are in effect.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including
PASSWORD REVOKE.
Set the password REVOKE to "2" invalid attempts activated with the command SETR
PASSWORD(REVOKE(2)).

## 1.52 RACF-ES-000500 IBM z/OS SYS1.PARMLIB must be properly protected. (Manual)

Level: CAT I

Configure access rules for SYS1.PARMLIB as follows:
Systems programming personnel will be authorized to WRITE or greater the
SYS1.PARMLIB concatenation.
Domain level security administrators can be authorized to update the SYS1.PARMLIB
concatenation.
System Level Started Tasks, authorized Data Center personnel, and auditor can be
authorized read access by the information system security officer (ISSO).
All WRITE or greater access is logged.

## 1.53 RACF-ES-000520 The IBM RACF SETROPTS SAUDIT value must be specified. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
Note: that in order to set or list the SAUDIT value, the RACF AUDITOR attribute is
required. Reference the documentation for the SETROPTS command in the RACF
Command Language Reference.
The RACF Command SETR LIST will show the status of RACF Controls including the
value for SAUDIT.
SAUDIT is activated and set to the required value by issuing the command SETR
SAUDIT.

## 1.54 RACF-ES-000530 The IBM RACF REALDSN SETROPTS value must be specified. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Configure
control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including the
value for the REALDSN Option.
REALDSN is ACTIVATED by issuing the command SETR REALDSN.

## 1.55 RACF-ES-000540 IBM z/OS must limit access for SMF collection files (i.e., SYS1.MANx) to appropriate users and/or batch jobs that perform SMF dump processing. (Manual)

Level: CAT II

Configure ALTER access to SMF collection files to be limited to only z/OS systems
programming staff.
Configure UPDATE or greater access to z/OS system programming staff /or batch jobs
that perform SMF dump processing. Access can be granted to others as determined by
the ISSM.
Configure READ access to be limited to auditors. READ access may be granted to
others as determined by the ISSM.
Access to other users specified must be documented in a security plan.
Ensure the accesses are being logged.

## 1.56 RACF-ES-000550 IBM RACF SETROPTS RVARYPW values must be properly set. (Manual)

Level: CAT II

Configure RACF ensure that the RVARYPW passwords are specified and conform to
password requirements documented in RACF0460. The ISSO will evaluate the impact
associated with implementation of the control option and develop a plan of action to
implement the control option as required.
A sample command for setting both the SWITCH and STATUS passwords are shown
here:
SETR RVARYPW(SWITCH(Wxy$8Pqu) STATUS(pbZ0@wL2))

## 1.57 RACF-ES-000560 IBM RACF must define WARN = NO on all profiles. (Manual)

Level: CAT I

Define each dataset and resource profile with WARN = NO

## 1.58 RACF-ES-000570 The IBM RACF PROTECTALL SETROPTS value specified must be properly set. (Manual)

Level: CAT I

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including the
value for the PROTECTALL Option.
PROTECTALL is ACTIVATED and set to FAIL by issuing the command SETR
PROTECTALL(FAIL).

## 1.59 RACF-ES-000580 The IBM RACF GRPLIST SETROPTS value must be set to ACTIVE. (Manual)

Level: CAT II

Configure the GRPLIST SETROPTS value to be set to ACTIVE.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a
status of GRPLIST.
List of Groups Checking is activated with the command SETR GRPLIST.

## 1.60 RACF-ES-000590 The IBM RACF RETPD SETROPTS value specified must be properly set. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including the
value for the RETPD (Retention Period) Option.
RETPD is activated and set to the required value by issuing the command SETR
RETPD(99999).

## 1.61 RACF-ES-000600 The IBM RACF TAPEDSN SETROPTS value specified must be properly set. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including the
value for the TAPEDSN Option.
TAPEDSN is ACTIVATED by issuing the command SETR TAPEDSN.

## 1.62 RACF-ES-000610 The IBM RACF WHEN(PROGRAM) SETROPTS value specified must be active. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including the
value for the WHEN(PROGRAM) Option.
WHEN(PROGRAM) is ACTIVATED by issuing the command SETR
WHEN(PROGRAM).

## 1.63 RACF-ES-000620 IBM RACF use of the AUDITOR privilege must be justified. (Manual)

Level: CAT II

Review all USERIDs with the AU (Manual) - Review all USERIDs with the AUDITOR
attribute. Ensure documentation providing justification for access is maintained and filed
with the ISSO, and that unjustified access is removed.
The AUDITOR attribute is removed from a user with the command: ALU NOAUDITOR.
To remove the Group-Auditor attribute:
CO GROUP() NOAUDITOR

## 1.64 RACF-ES-000630 The IBM RACF database must be on a separate physical volume from its backup and recovery datasets. (Manual)

Level: CAT II

Identify the ACP database(s), backup database(s), and recovery data set(s). Develop a
plan to keep these data sets on different physical volumes. Implement the movement of
these critical ACP files.

## 1.65 RACF-ES-000640 The IBM RACF database must be backed up on a scheduled basis. (Manual)

Level: CAT II

Develop procedures to back up all ACP files needed for recovery on a scheduled basis.
Identify the ACP database and ensure that documented processes are in place to back
up its contents on a regularly scheduled basis.
At a minimum, this should include nightly backup of the ACP databases and of other
critical security files (such as the ACP parameter file). More frequent backups (two or
three times daily) will reduce the time necessary to effect recovery. The ISSO will verify
that the backup job(s) run successfully.

## 1.66 RACF-ES-000650 IBM z/OS Batch job user IDs must be properly defined. (Manual)

Level: CAT II

Ensure the following:
Associated USERIDs are defined for all batch jobs and documentation authorizing
access to system resources is maintained and implemented.
Set up the userids with the RACF PROTECTED attribute. A sample RACF command to
accomplish is shown here: ALU NOPASSWORD NOOIDCARD.

## 1.67 RACF-ES-000660 IBM RACF use of the RACF SPECIAL Attribute must be justified. (Manual)

Level: CAT II

Review all USERIDs with the SPECIAL attribute. Ensure documentation providing
justification for access is maintained and filed with the ISSO, and that unjustified access
is removed.
For the SYSTEM SPECIAL attribute:
A sample command for removing the SPECIAL attribute is shown here: ALU
NOSPECIAL.
For the GROUP SPECIAL attribute:
CO GROUP() NOSPECIAL

## 1.68 RACF-ES-000670 IBM RACF assignment of the RACF OPERATIONS attribute to individual userids must be fully justified. (Manual)

Level: CAT II

Review all USERIDs with the OPERATIONS attribute. Ensure documentation providing
justification for access is maintained and filed with the ISSO, and that unjustified access
is removed.
A sample command to remove the OPERATIONS attribute from a userid is shown here:
ALU NOOPERATIONS
To remove the Group-Operations attribute:
CO GROUP() NOOPERATIONS

## 1.69 RACF-ES-000680 IBM z/OS must properly configure CONSOLxx members. (Manual)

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

## 1.70 RACF-ES-000690 IBM z/OS must properly protect MCS console userid(s). (Manual)

Level: CAT II

Define all consoles identified in the currently active CONSOLxx parmlib member in
EXAM.RPT(PARMLIB) to be defined to RACF.
Review the MCS console resources defined to z/OS and RACF, and ensure they
conform to those outlined below.
Each console defined in the currently active CONSOLxx parmlib member in
EXAM.RPT(PARMLIB) is associated with a valid RACF userid.
Each console userid has no special privileges and/or attributes (e.g., SPECIAL,
OPERATIONS, etc.).
Each console userid has no accesses to interactive on-line facilities (e.g., TSO, CICS,
etc.; excluding VTAM SMCS consoles).
Each console userid will be restricted from accessing all data sets and resources except
MVS.MCSOPER.consolename in the OPERCMDS resource class and consolename in
the CONSOLE resource class.
Each console userid has the RACF default group that is an appropriate console group
profile.
NOTE: If LOGON(AUTO) is specified in the currently active CONSOLxx parmlib
member, additional access may be required. Permissions for the console userids and/or
console group may be given with access READ to MVS.CONTROL, MVS.DISPLAY,
MVS.MONITOR, and MVS.STOPMN OPERCMDS resource.
NOTE: Execute the JCL in CNTL(IRRUT100) using the RACF console userids as
SYSIN input. This report lists all occurrences of these userids within the RACF
database, including data set and resource access lists.
Examples:
AG consautolog SUPGROUP() OWNER() -
DATA(' group for console userids for autolog processing ')
AG consnoautolog SUPGROUP() OWNER() -
DATA('group for console userids for no autolog processing')
AU consname NAME('CONSOLE USERID FOR consname') NOPASSWORD
NOOIDCARD -
DFLTGRP(consautolog) OWNER(consautolog) -
DATA('ADDED TO SUPPORT THE CHANGE TO LOGON(AUTO) IN CONSOLXX')
PERMIT MVS.CONTROL.** CL(OPERCMDS) ID(consautolog) ACCESS(READ)
PERMIT MVS.DISPLAY.** CL(OPERCMDS) ID(consautolog) ACCESS(READ)
PERMIT MVS.MONITOR.** CL(OPERCMDS) ID(consautolog) ACCESS(READ)
PERMIT MVS.STOPMN.** CL(OPERCMDS) ID(consautolog) ACCESS(READ)
PERMIT consname CL(CONSOLE) ID(consname)

## 1.71 RACF-ES-000700 IBM RACF users must have the required default fields. (Manual)

Level: CAT II

Review all USERID definitions to ensure required information is provided. Evaluate the
impact of correcting the deficiency. Develop a plan of action and implement the changes
listed in this PDI. The following are sample commands to correct this vulnerability.
-To Add a NAME to a userid with the command ALU NAME('lastname, firstname').
-Every user will be assigned a default group by default. A sample command to reassign
a default group is shown here: ALU DFLTGRP(). You must first be connected to a group
via the RACF CONNECT command before making it a default group.
-A PASSDATE field or a PHRASEDATE field showing 00.000 indicates that a temporary
password or password phrase has been assigned but the user has not logged in and
set a permanent value. This could indicate that a new userid was recently added or that
a userid previously added is unused and should be considered for deletion. The ISSO
should investigate and determine if the userid should be deleted or that the new user
should be contacted and told to login to set a permanent value.

## 1.72 RACF-ES-000710 IBM interactive USERIDs defined to RACF must have the required fields completed. (Manual)

Level: CAT II

Review all interactive USERID definitions to ensure required information is provided.
Evaluate the impact of correcting any deficiencies. Develop a plan of action and
implement the required changes.
The PASSWORD-INTERVAL for an interactive user must be set to 60 days.
Note: FTP only process and server to server userids may have
PASSWORD(NOINTERVAL) specified. These users must be identified in the
FTPUSERS group in the Dialog Process or FTP in the name field. Additionally, these
users must change their passwords on an annual basis or less.
A sample command to accomplish this is shown here:
PW USER() INTERVAL(60).
The LAST-ACCESS date must be set to a valid date and not to the value UNKNOWN. A
sample command to accomplish this is shown here:
ALU RESUME

## 1.73 RACF-ES-000720 IBM z/OS Started Tasks must be properly identified and defined to RACF. (Manual)

Level: CAT II

Define a RACF STARTED Class profile for each Started Proc that maps the proc to a
unique userid, or STC userids will be unique per product and function if supported by
vendor documentation. This can be accomplished with the sample command:
RDEF STARTED .** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
STDATA(USER() GROUP() TRACE(YES))
A corresponding USERID must be defined with appropriate authority. The "groupname"
should be a valid STC group with no interactive users.

## 1.74 RACF-ES-000740 The IBM RACF Automatic Data Set Protection (ADSP) SETROPTS value must be set to NOADSP. (Manual)

Level: CAT II

Configure ADSP SETROPTS value to be set to NOADSP.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
NOADSP is set with the command SETR NOADSP.

## 1.75 RACF-ES-000750 IBM RACF user accounts must uniquely identify system users. (Manual)

Level: CAT II

Identify user accounts defined to the ESM that are being shared among multiple users.
This may require interviews with appropriate system-level support personnel. Remove
the shared user accounts from the ESM.

## 1.76 RACF-ES-000760 The IBM RACF INACTIVE SETROPTS value must be set to 35 days. (Manual)

Level: CAT II

Configure the INACTIVE SETROPTS value to a value that is "35" or less. INACTIVE
specifies the number of days that a USERID can remain unused and still be considered
valid.

## 1.77 RACF-ES-000770 IBM RACF PASSWORD(RULEn) SETROPTS value(s) must be properly set. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
For z/OS release 1.13 and 1.14 PTF UA90720 must be applied.
For z/OS Release 2.1 PTF UA90721 must be applied.
The RACF Command SETR LIST will show the status of RACF Controls including
PASSWORD SYNTAX RULEs.
Setting the password syntax to all Mixed Case Alphanumeric and Special Characters is
activated with the commands:

```text
setr password(mixedcase)
setr password(specialchars)
setr password(rulen(length(8) mixedall(1:8))
```

## 1.78 RACF-ES-000780 IBM RACF exit ICHPWX01 must be installed and properly configured. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
For z/OS release 1.12 through z/OS release 2.1 APARs OA43998 and OA43999 must
be applied.

```text
Install exit IRRPWREX according to the following guidelines:
REXX Parameter Setting
STIG_Compliant 'yes'
Pwd_minlen 8
numbers '0123456789'
Lower_letters 'abcdefghijklmnopqrstuvwxyz'
Upper_letters 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
special '$@#.<+|&!*-%_>?:'
Pwd_allowed_chars numbers||Upper_letters||special
Pwd_req_types 4
Pwd_name_allowed 'no'
Pwd_name_minlen 8
Pwd_name_chars 4
Pwd_min_unique 3
Pwd_min_unique_upper 'yes'
Pwd_max_unchanged 3
Pwd_max_unchanged_upper 'yes'
Pwd_max_unchanged_consecutive 'yes'
Pwd_all_unique 'no'
Pwd_no_consecutive 'no'
Pwd_no_consecutive_upper 'yes'
Pwd_min_new 4
Pwd_userID_allowed 'no'
Pwd_userID_chars 4
Pwd_repeat_chars 0
Pwd_repeat_upper 'yes'
Pwd_dict.0 8 /* Change this as words are added and deleted */
Pwd_dict.1 'IBM'
Pwd_dict.2 'RACF'
Pwd_dict.3 'PASSWORD'
Pwd_dict.4 'PHRASE'
Pwd_dict.5 'SECRET'
Pwd_dict.6 'IBMUSER'
Pwd_dict.7 'SYS1'
Pwd_dict.8 '12345678'
Pwd_dict.9 '99999999'
Pwd_prefix.0 33 /* Change this as values are added and deleted
Pwd_prefix.1 'APPL'
Pwd_prefix.2 'APR'
Pwd_prefix.3 'AUG'
Pwd_prefix.4 'ASDF'
Pwd_prefix.5 'BASIC'
Pwd_prefix.6 'CADAM'
Pwd_prefix.7 'DEC'
Pwd_prefix.8 'DEMO'
Pwd_prefix.9 'FEB'
Pwd_prefix.10 'FOCUS'
Pwd_prefix.11 'GAME'
Pwd_prefix.12 'IBM'
Pwd_prefix.13 'JAN'
Pwd_prefix.14 'JUL'
Pwd_prefix.15 'JUN'
Pwd_prefix.16 'LOG'
Pwd_prefix.17 'MAR'
Pwd_prefix.18 'MAY'
Pwd_prefix.19 'NET'
Pwd_prefix.20 'NEW'
Pwd_prefix.21 'NOV'
Pwd_prefix.22 'OCT'
Pwd_prefix.23 'PASS'
Pwd_prefix.24 'ROS'
Pwd_prefix.25 'SEP'
Pwd_prefix.26 'SIGN'
Pwd_prefix.27 'SYS'
Pwd_prefix.28 'TEST'
Pwd_prefix.29 'TSO'
Pwd_prefix.30 'VALID'
Pwd_prefix.31 'VTAM'
Pwd_prefix.32 'XXX'
Pwd_prefix.33 '1234'
```

Note: RACF exit ICHPWX01 is coded to call a System REXX named IRRPWREX, so
the name cannot be changed without a corresponding change to ICHPWX01.
System REXX requires that this exec (IRRPWREX) reside in the REXXLIB
concatenation.
Update parameters in IRRPWREX according to table Parameters for RACF
IRRPWREX as listed above.

## 1.79 RACF-ES-000785 IBM RACF exit ICHPWX11 for password phrases must be installed and properly configured. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
For z/OS release 1.12 through z/OS release 2.1, APARs OA43998 and OA43999 must
be applied.
Install exit IRRPHREX according to the following guidelines:
REXX Parameter Setting

```text
Phr_minlen = 15 /* Minimum length */
Phr_maxlen = 100 /* Maximum passphrase length */
numbers = '0123456789'
letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'
special = '&*@ :=!-%.#?|-' "
Phr_allowed_chars = numbers||letters||special
Phr_leading_blanks = 'no'
Phr_trailing_blanks = 'no'
Phr_name_allowed = 'no'
Phr_name_minlen = 3
Phr_repeat_chars_chk = 'yes'
Phr_userid_allowed = 'no'
Phr_req_types = 4
Phr_min_unique = Phr_minlen % 2 /* 'Half' of chars must be unique  */ Phr_min_unique_norm = 'yes'
Phr_word_unique = 0
Phr_word_unique_upper = 'yes'
Phr_word_minlen = 4
Phr_dict.1 = 'IBM'
Phr_dict.2 = 'RACF'
Phr_dict.3 = 'PASSWORD'
Phr_dict.4 = 'PHRASE'
Phr_dict.5 = 'PASSPHRAS
Phr_dict.6 = 'SECRET'
Phr_dict.7 = 'IBMUSER'
Phr_dict.8 = 'SYS1'
```

Note: RACF exit ICHPHX11 is coded to call a System REXX named IRRPHREX, so the
name cannot be changed without a corresponding change to ICHPWX11.
System REXX requires that this exec (IRRPHREX) reside in the REXXLIB
concatenation.
Update parameters in IRRPHREX according to table Parameters for RACF IRRPWREX
as listed above.

## 1.80 RACF-ES-000790 The IBM RACF SETROPTS PASSWORD(MINCHANGE) value must be set to 1. (Manual)

Level: CAT II

Configure PASSWORD(MINCHANGE) SETROPTS value number to "1". This specifies
the number of days that must pass before a user can change their password.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including
PASSWORD MINCHANGE. Use the following command as an example command:
SETROPTS PASSWORD(MINCHANGE(1))

## 1.81 RACF-ES-000800 IBM RACF SETROPTS PASSWORD(INTERVAL) must be set to 60 days. (Manual)

Level: CAT II

Configure PASSWORD(INTERVAL) SETROPTS value to "060" days. This specifies the
maximum number of days that each user's password is valid.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including
PASSWORD INTERVAL.
Setting the password interval to 60 days is activated with the command SETR
PASSWORD(INTERVAL(60)).

## 1.82 RACF-ES-000810 The IBM RACF PASSWORD(HISTORY) SETROPTS value must be set to five or more. (Manual)

Level: CAT II

Configure the PASSWORD(HISTORY) SETROPTS value is set to a minimum of "5".
This specifies the number of previous passwords that RACF saves for each USERID
and compares with an intended new password. If there is a match with one of the
previous passwords, or with the current password, RACF rejects the intended new
password.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including
PASSWORD HISTORY.
Setting the password history to 10 generations is activated with the command SETR
PASSWORD(HISTORY(10)).

## 1.83 RACF-ES-000820 NIST FIPS-validated cryptography must be used to protect passwords in the security database. (Manual)

Level: CAT I

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified below:
For z/OS release 1.12 through z/OS release 2.1 APARs OA43998 and OA43999 must
be applied.
Set the passwords option for algorithm to KDFAES.
Sample syntax to activate:
SETRopts PASSWORD(ALGORITHM(KDFAES))

## 1.84 RACF-ES-000840 The IBM RACF ERASE ALL SETROPTS value must be set to ERASE(ALL) on all systems. (Manual)

Level: CAT II

Configure the ERASE SETROPTS value to ERASE(ALL) this allows DASD datasets to
be erased when deleted.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
-Issue the RACF Command SETR LIST to show the status of RACF Controls including
the status of the ERASE options.
-Take the appropriate actions to ensure that the SETR ERASE(ALL) has been issued to
enable Erase On Scratch for all datasets.

## 1.85 RACF-ES-000850 IBM RACF DASD Management USERIDs must be properly controlled. (Manual)

Level: CAT II

Note: This applies to non-SMS volumes. Refer to the System Managed Storage group
(i.e., ZSMSnnnn) for requirements for System managed Storage.
Evaluate the impact of accomplishing the change. Develop a plan of action and
implement the change as required.
Ensure that storage management userids do not possess the "OPERATIONS" attribute.
A sample command to accomplish this is shown here:
ALU NOOPERATIONS
Ensure that storage management userids possess the "PROTECTED" attribute. A
sample command to accomplish this is shown here:
ALU NOPASS NOOIDCARD
Ensure that storage management userids are permitted to the appropriate "STGADMIN"
profiles in the "FACILITY" class for SMS-managed volumes.
Ensure that storage management userids are permitted to appropriate "DASDVOL"
profiles for non-SMS-managed volumes.

## 1.86 RACF-ES-000860 IBM Passtickets must be configured to be KeyEncrypted. (Manual)

Level: CAT II

Ensure that all Passticket profiles are configured to be KeyEncrypted.

## 1.87 RACF-FT-000010 IBM z/OS SMF recording options for the FTP Server must be configured to write SMF records for all eligible events. (Manual)

Level: CAT II

Configure SMF options to conform to the specifications in the FTPDATA Configuration
Statements below:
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

## 1.88 RACF-FT-000020 IBM RACF permission bits and user audit bits for HFS objects that are part of the FTP server component must be properly configured. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
configure the UNIX permission bits and user audit bits on the HFS directories and files
for the FTP Server to conform to the specifications in the table below:
FTP Server HFS Object Security Settings
File Permission Bits User Audit Bits
/usr/sbin/ftpd 1740 fff
/usr/sbin/ftpdns 1755 fff
/usr/sbin/tftpd 0644 faf
/etc/ftp.data 0744 faf
/etc/ftp.banner 0744 faf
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
chmod 1740 /usr/lpp/tcpip/sbin/ftpd
chaudit rwx=f /usr/lpp/tcpip/sbin/ftpd
chmod 1755 /usr/lpp/tcpip/sbin/ftpdns
chaudit rwx=f /usr/lpp/tcpip/sbin/ftpdns
chmod 0744 /etc/ftp.data
chaudit w=sf,rx+f /etc/ftp.data
chmod 0744 /etc/ftp.banner
chaudit w=sf,rx+f /etc/ftp.banner

## 1.89 RACF-FT-000030 IBM z/OS data sets for the FTP server must be properly protected. (Manual)

Level: CAT II

Review the data set access authorizations defined to the ACP for the FTP.DATA and
FTP.BANNER files. Configure these data sets to be protected as follows:
The data set containing the FTP.DATA configuration file allows read access to all
authenticated users and all other access is restricted to systems programming
personnel.
All Write and Allocate access to the data set containing the FTP.DATA configuration file
is logged.
The data set containing the FTP banner file allows read access to all authenticated
users and all other access is restricted to systems programming personnel.

## 1.90 RACF-FT-000040 IBM z/OS FTP.DATA configuration statements must indicate a BANNER statement with the proper content. (Manual)

Level: CAT II

Ensure the BANNER statement in the FTP Data configuration file specifies an HFS file
or z/OS data set that contains a logon Standard Mandatory DoD Notice and Consent
Banner. The below banner is mandatory and deviations are not permitted except as
authorized in writing by the DoD Chief Information Officer. The thrust of this new policy
is to make it clear that there is no expectation of privacy when using DoD information
systems and all use of DoD information systems is subject to searching, auditing,
inspecting, seizing, and monitoring, even if some personal use of a system is permitted:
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

## 1.91 RACF-FT-000050 IBM z/OS FTP.DATA configuration statements for the FTP server must specify the BANNER statement. (Manual)

Level: CAT II

Configure the FTP configuration to include the BANNER statement.

## 1.92 RACF-FT-000065 IBM z/OS FTP Control cards must be properly stored in a secure PDS file. (Manual)

Level: CAT II

Create a list or spreadsheet of the locations where FTP control cards are stored, who
should have access to those libraries, and which applications use the FTP control
cards.
Add columns for users permitted access to the secured PDS.
Make sure the FTP control Cards for each FTP are stored in a secure PDS and that
they are not placed in the JCL libraries or in the in-stream JCL for each FTP.

## 1.93 RACF-FT-000070 IBM z/OS FTP.DATA configuration statements for the FTP Server must be specified in accordance with requirements. (Manual)

Level: CAT II

Configure the FTP configuration to include the UMASK statement with a value of 077.
If the FTP Server requires a UMASK value less restrictive than 077, requirements
should be justified and documented with the ISSO.

## 1.94 RACF-FT-000080 The IBM z/OS TFTP server program must be properly protected. (Manual)

Level: CAT II

Evaluate the impact of implementing the following change. Develop a plan of action and
implement the change as required.
Define the EZATD program and its alias TFTPD to RACF with no access granted. The
following commands provide a sample of how this can be accomplished.
rdef program tftpd addmem('sys1.tcpip.sezaload'//nopadchk) -
data('Reference SRR PDI # IFTP0090') -
audit(all(read)) UACC(none) owner(admin)
rdef program ezatd -
addmem('sys1.tcpip.sezaload'//nopadchk) -
data('Reference SRR PDI # IFTP0090') -
audit(all(read)) UACC(none) owner(admin)
A PROGRAM class refresh will be necessary and can be accomplished with the
command:
setr when(program) refresh

## 1.95 RACF-FT-000090 IBM z/OS user exits for the FTP server must not be used without proper approval and documentation. (Manual)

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

## 1.96 RACF-FT-000100 The IBM z/OS FTP server daemon must be defined with proper security parameters. (Manual)

Level: CAT II

Define the FTP daemon userid and a matching entry in the STARTED resource class
enabling the use of the standard userid and an appropriate group.
Define the FTPD userid as a PROTECTED userid.
Define the FTPD userid with the following z/OS UNIX attributes: UID(0), HOME
directory '/', shell program /bin/sh.
Sample commands to accomplish these requirements are shown here:
Add the FTPD userid:

```text
AU FTPD NAME('STC, FTP Daemon') NOPASSWORD NOOIDCARD DFLTGRP(STCTCPX) OWNER(STCTCPX) OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
RDEF STARTED FTPD.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) STDATA(USER(=MEMBER) GROUP(STCTCPX) TRACE(YES))
```

Additional permissions may be required. See SYS1.TCPIP.SEZAINST(EZARACF) or
IBM Comm Server: IP Config Guide.

## 1.97 RACF-FT-000110 IBM FTP.DATA configuration for the FTP server must have the INACTIVE statement properly set. (Manual)

Level: CAT II

Configure the FTP configuration to include an Inactive statement with a value between 1
and 900 (seconds).

## 1.98 RACF-FT-000120 IBM z/OS startup parameters for the FTP server must have the INACTIVE statement properly set. (Manual)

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

## 1.99 RACF-IC-000010 IBM Integrated Crypto Service Facility (ICSF) Configuration parameters must be correctly specified. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control options. Develop a
plan of action to implement the control options for CSFPRMxx as specified below:

```text
REASONCODES(ICSF)
COMPAT(NO)
SSM(NO)
```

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

## 1.100 RACF-IC-000020 IBM Integrated Crypto Service Facility (ICSF) install data sets are not properly protected. (Manual)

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
ad 'SYS1.CSF.**' uacc(none) owner(sys1) -
        audit(success(update) failures(read)) -
        data('Vendor DS Profile: icsf')
pe 'SYS1.CSF.**' id(syspaudt tstcaudt) acc(a)
pe 'SYS1.CSF.**' id(icsfusrs) acc(r)
ad 'sys1.csf.scsfmod0.**' owner(sys1)
 data('apf auth icsf ds') -
 audit(success(update) failures(read)) uacc(none)
pe 'sys1.csf.scsfmod0.**' id(syspaudt tstcaudt) acc(a)
setr generic(dataset) refresh
```

## 1.101 RACF-IC-000030 IBM Integrated Crypto Service Facility (ICSF) STC data sets must be properly protected. (Manual)

Level: CAT II

Ensure that WRITE and/or greater access to IBM Integrated Crypto Service Facility
(ICSF) STC and/or batch data sets are limited to system programmers and ICSF STC
and/or batch jobs only. READ access can be given to auditors at the ISSOs discretion.
The installing Systems Programmer will identify and document the product data sets
and categorize them according to who will have what type of access and if required,
which type of access is logged. The installing systems programmer will identify any
additional groups requiring access to specific data sets, and once documented the
installing systems programmer will work with the ISSO to confirm that they are properly
restricted to the ACP (Access Control Program) active on the system.
(Note: The data sets and/or data set prefixes identified below are examples of a
possible installation. The actual data sets and/or prefixes are determined when the
product is actually installed on a system through the product's installation guide and can
be site specific.)
The data sets to be protected are identified in the data set referenced in the CSFPARM
DD statement of the ICSF started task(s) and/or batch job(s); the entries for CKDSN
and PKDSN specify the data sets.
Note: Currently on most CSD systems, the CKDSN specifies SYS3.CSF.CKDS, and
PKDSN specifies SYS3.CSF.PKDS.
The following commands are provided as a sample for implementing data set controls:

```text
ad 'sys3.csf.**' uacc(none) owner(sys3) -
audit(failures(read)) -
data('ICSF Output Data')
pe 'sys3.csf.**' id(syspaudt) acc(a)
pe 'sys3.csf.**' id(tstcaudt) acc(a)
pe 'sys3.csf.**' id(icsfstc) acc(a)
pe 'sys3.csf.**' id(audtaudt) acc(r)
```

## 1.102 RACF-IC-000040 IBM Integrated Crypto Service Facility (ICSF) Started Task name is not properly identified / defined to the system ACP. (Manual)

Level: CAT II

Ensure that the started task for IBM Integrated Crypto Service Facility (ICSF) Started
Task(s) is properly Identified / defined to the System ESM.
If the product requires a Started Task, verify that it is properly defined to the System
ACP with the proper attributes.
Most installation manuals will indicate how the Started Task is identified and any
additional attributes that must be specified. Define the started task userid CSFSTART
for IBM Integrated Crypto Service Facility (ICSF).
Example:
AU CSFSTART NAME('STC, ICSF') NOPASS -
OWNER(STC) DFLTGRP(STC) -
DATA('START ICSF')

## 1.103 RACF-IC-000050 IBM Integrated Crypto Service Facility (ICSF) Started task(s) must be properly defined to the STARTED resource class for RACF. (Manual)

Level: CAT II

Ensure that a product's started task(s) is (are) properly identified and/or defined to the
System ACP.
A unique userid must be assigned for the IBM Integrated Crypto Service Facility (ICSF)
started task(s) thru a corresponding STARTED class entry.
The following sample set of commands is shown here as a guideline:

```text
rdef started CSFSTART.** uacc(none) owner(admin) audit(all(read)) stdata(user(CSFSTART) group(stc))
setr racl(started) ref
```

## 1.104 RACF-IC-000060 The ICSF resource class(es) must be active in accordance with security requirements. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETRopts LIST will show the status of RACF Controls including a
list of ACTIVE classes.
The above Classes are activated with the command:
SETRopts CLASSACT(CRYPTOZ, CSFKEYS, CSFSERV, GCSFKEYS, GXCSFKEY,
XCSFKEY

## 1.105 RACF-IC-000070 ICSF resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure access for resources in accordance with the site security plan.

## 1.106 RACF-JS-000010 IBM z/OS RJE workstations and NJE nodes must be defined to the FACILITY resource class. (Manual)

Level: CAT II

Configure associated PROFILEs TO exist for all RJE/NJE sources and review the
authorizations for these remote facilities.

## 1.107 RACF-JS-000020 IBM z/OS JES2 input sources must be controlled in accordance with the proper security requirements. (Manual)

Level: CAT II

Review the following resources in the JESINPUT resource class:

```text
INTRDR (internal reader for batch jobs)
nodename (NJE node)
OFFn.* (spool offload receiver)
Rnnnn (RJE workstation)
RDRnn (local card reader)
STCINRDR (internal reader for started tasks)
TSUINRDR (internal reader for TSO logons)
```

Note: If any of the following are not defined within the JES2 parameters, the resource in
the JESINPUT resource class does not have to be defined.
-Nodename is the NAME parameter in the NODE statement. Review the JES2
parameters for NJE node definitions by searching for NODE( in the report.
-OFFn, where n is the number of the offload receiver. Review the JES2 parameters for
spool offload receiver definitions by searching for OFF( in the report.
-Rnnnn, where nnnn is the number of the remote workstation. Review the JES2
parameters for RJE node definitions by searching for RMT( in the report.
-RDRnn, where nn is the number of the reader. Review the JES2 parameters for reader
definitions by searching for RDR( in the report.
Define the JESINPUT resource class to the ACTIVE CLASSES in RACF SETROPTS.
Configure the resources detailed above to be protected by generic and/or fully qualified
profiles defined to the JESINPUT resource class.
Examples:

```text
setr classact(jesinput)
setr generic(jesinput)
rdef jesinput intrdr UACC(none) owner(admin) audit(failures(read) success(update)) data('Per SRR PDI ZJES0021')
pe intrdr cl(jesinput) id(<syspsmpl>)
pe intrdr cl(jesinput) id(*) /* all users */
```

## 1.108 RACF-JS-000030 IBM z/OS JES2 input sources must be properly controlled. (Manual)

Level: CAT II

Configure access for resources defined to the JESINPUT resource class to restrict to
the appropriate personnel.
Grant read access to authorized users for each of the following input sources:

```text
INTRDR
nodename
OFFn.*
OFFn.JR
OFFn.SR
Rnnnn.RDm
RDRnn
STCINRDR
TSUINRDR and/or TSOINRDR
```

The resource definition will be generic if all of the resources of the same type have
identical access controls (e.g., if all off load receivers are equivalent).

## 1.109 RACF-JS-000040 IBM z/OS JES2 output devices must be controlled in accordance with the proper security requirements. (Manual)

Level: CAT II

Review the following resources in the WRITER resource class:

```text
JES2.** (backstop profile)
JES2.LOCAL.OFFn.* (spool offload transmitter)
JES2.LOCAL.OFFn.ST (spool offload SYSOUT transmitter)
JES2.LOCAL.OFFn.JT (spool offload job transmitter)
JES2.LOCAL.PRTn (local printer)
JES2.LOCAL.PUNn (local punch)
JES2.NJE.nodename (NJE node)
JES2.RJE.Rnnnn.PRm (remote printer)
JES2.RJE.Rnnnn.PUm (remote punch)
```

-JES2 is typically the name of the JES2 subsystem. Refer to the SUBSYS report and
locate the entry with the description of PRIMARY JOB ENTRY SUBSYSTEM. The
SUBSYSTEM NAME of this entry is the name of the JES2 subsystem.
-OFFn, where n is the number of the offload transmitter. Determine the numbers by
searching for OFF( in the JES2 parameters.
-PRTn, where n is the number of the local printer. Determine the numbers by searching
for PRT( in the JES2 parameters.
-PUNn, where n is the number of the local card punch. Determine the numbers by
searching for PUN( in the JES2 parameters.
-Nodename is the NAME parameter value specified on the NODE statement. Review
the JES2 parameters for NJE node definitions by searching for NODE( in the report.
-Rnnnn.PRm, where nnnn is the number of the remote workstation and m is the number
of the printer. Determine the numbers by searching for .PR in the JES2 parameters.
-Rnnnn.PUm, where nnnn is the number of the remote workstation and m is the number
of the punch. Determine the numbers by searching for .PU in the JES2 parameters.
Define the WRITER resource class to the ACTIVE CLASSES in RACF SETROPTS.
Configure the profile JES2.** to have no access in the WRITER resource class.
Configure the resources detailed above to be protected by generic and/or fully qualified
profiles defined to the WRITER resource class.
Examples:

```text
setr classact(writer)
setr gencmd(writer) generic(writer)
setr raclist(writer)
RDEF WRITER JES2.** owner(admin) AUDIT(ALL) UACC(NONE) -
data('Reference SRR PDI ZJES0031')
RDEF WRITER JES2.LOCAL.** owner(admin) AUDIT(ALL) UACC(NONE) -data('Reference SRR PDI ZJES0031')
RDEF WRITER JES2.LOCAL.OFF*.JT owner(admin) audit(ALL) UACC(NONE) -data('Reference SRR PDI ZJES0031')
RDEF WRITER JES2.LOCAL.OFF*.ST owner(admin) audit(ALL) UACC(NONE) -data('Reference SRR PDI ZJES0031')
RDEF WRITER JES2.LOCAL.PRT* owner(admin) audit(ALL) UACC(NONE) -data('Reference SRR PDI ZJES0031')
RDEF WRITER JES2.LOCAL.PUN* owner(admin) audit(ALL) UACC(NONE) -data('Reference SRR PDI ZJES0031')
RDEF WRITER JES2.NJE.** owner(admin) audit(ALL) UACC(NONE) -
data('Reference SRR PDI ZJES0031')
RDEF WRITER JES2.RJE.** owner(admin) audit(ALL) UACC(NONE) -
data('Reference SRR PDI ZJES0031')
pe JES2.** cl(writer) id(<syspsmpl>)
pe JES2.LOCAL.** cl(writer) id(<syspsmpl>)
pe JES2.LOCAL.OFF*.JT cl(writer) id(<syspsmpl>)
pe JES2.LOCAL.OFF*.ST cl(writer) id(<syspsmpl>)
pe JES2.LOCAL.PRT* cl(writer) id(<syspsmpl>)
pe JES2.LOCAL.PUN* cl(writer) id(<syspsmpl>)
pe JES2.NJE.** cl(writer) id(<syspsmpl>)
pe JES2.RJE.** cl(writer) id(<syspsmpl>)
setr racl(writer) Ref
```

## 1.110 RACF-JS-000050 IBM z/OS JES2 output devices must be properly controlled for classified systems. (Manual)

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

## 1.111 RACF-JS-000060 IBM z/OS JESSPOOL resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure the JESSPOOL resource class to be active:
Use the RACF Command: SETROPTS CLASSACT(JESSPOOL).

## 1.112 RACF-JS-000070 IBM z/OS JESNEWS resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Refer to "Protecting JESNEWS" in Chapter 7 of the JES2 Init & Tuning Guide.
a) Ensure the following items are in effect:
1. The JES2.UPDATE.JESNEWS resource is defined to the OPERCMDS resource
class with a default access of NONE and all access is logged.
NOTE: JES2 is typically the name of the JES2 subsystem. Refer to the SUBSYS report
and locate the entry with the description of PRIMARY JOB ENTRY SUBSYSTEM. The
SUBSYSTEM NAME of this entry is the name of the JES2 subsystem.
2. Access authorization to the JES2.UPDATE.JESNEWS resource in the
OPERCMDS class restricts CONTROL access to the appropriate personnel (i.e.,
users responsible for maintaining the JES News data set) and all access is
logged.
Examples of setting up proper protection are shown here:
RDEF OPERCMDS JES2.UPDATE.JESNEWS UACC(NONE) OWNER(ADMIN)
AUDIT(ALL(READ)) DATA('COMPLY WITH ZJES0042')
PERMIT JES2.UPDATE.JESNEWS CLASS(OPERCMDS) ID() ACCESS(CONTROL)

## 1.113 RACF-JS-000080 IBM z/OS JESTRACE and/or SYSLOG resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure RACF access authorization for resources defined to the JESTRACE and
SYSLOG resources in the JESSPOOL resource class to be restricted to the appropriate
personnel a detailed below.
Review the following resources defined to the JESSPOOL resource class:
localnodeid.JES2.$TRCLOG.taskid..JESTRACE
localnodeid.+MASTER+.SYSLOG.jobid..SYSLOG or
localnodeid.+BYPASS+.SYSLOG.jobid.*.SYSLOG
Note: These resource profiles may be more generic as long as they pertain directly to
the JESTRACE and SYSLOG data sets. For example:
localnodeid.JES2.$TRCLOG..**
localnodeid.+MASTER+.SYSLOG..** or
localnodeid.+BYPASS+.SYSLOG.*.**
Note: Review the JES2 parameters to determine the localnodeid by searching for
OWNNODE in the NJEDEF statement, and then searching for NODE(nnnn) (where
nnnn is the value specified by OWNNODE). The NAME parameter value specified on
this NODE statement is the localnodeid. Another method is to issue the JES2 command
$D NODE,NAME,OWNNODE=YES to obtain the NAME of the OWNNODE.
Ensure that access authorization for the resources mentioned above is restricted to the
following:
Userid(s) associated with external writer(s) can have complete access.
Note: An external writer is a STC that removes data sets from the JES spool. In this
case, it is responsible for archiving the JESTRACE and SYSLOG data sets. The STC
default name is XWTR and the external writer program is called IASXWR00.
Systems personnel and security administrators responsible for diagnosing JES2 and
z/OS problems can have complete access.
Application Development and Application Support personnel responsible for diagnosing
application problems can have READ access to the SYSLOG resource.
Examples:
RDEFINE JESSPOOL localnodeid.JES2.$TRCLOG.*.** audit(failures(read))
UACC(none) -
data('Reference srr finding ZJES0044 ') owner(admin)
RDEFINE JESSPOOL localnodeid.+MASTER+.SYSLOG..** audit(failures(read))
UACC(none) -
data('Reference srr finding ZJES0044') owner(admin)
or
RDEFINE JESSPOOL localnodeid.+BYPASS+.SYSLOG..** audit(failures(read))
UACC(none) -
data('Reference srr finding ZJES0044') owner(admin)
PE localnodeid.JES2.$TRCLOG.** cl(jesspool) id( ) acc(a)
PE localnodeid.+MASTER+.SYSLOG..** cl(jesspool) id( ) acc(a)
PE localnodeid.+MASTER+.SYSLOG..** cl(jesspool) id( ) acc(r)
or
PE localnodeid.+BYPASS+.SYSLOG..** cl(jesspool) id( ) acc(a)
PE localnodeid.+BYPASS+.SYSLOG..** cl(jesspool) id( ) acc(r)

## 1.114 RACF-JS-000090 IBM z/OS JES2 spool resources must be controlled in accordance with security requirements. (Manual)

Level: CAT II

Configure accesses for JESSPOOL resources as detailed below. The JESSPOOL may
have more restrictive security at the direction of the ISSO.
The JESSPOOL resources may be fully qualified, be specified as generic, or be
specified with masking as indicated below:
localnodeid.userid.jobname.jobid.dsnumber.name
localnodeid The name of the node on which the SYSIN or SYSOUT data set currently
resides.
userid The userid associated with the job. This is the userid used for validation
purposes when the job runs.
jobname The name that appears in the name field of the JOB statement.
jobid The job number JES2 assigned to the job.
dsnumber The unique data set number JES2 assigned to the spool data set. A D is the
first character of this qualifier.
name The name of the data set specified in the DSN= parameter of the DD statement. If
the JCL did not specify DSN= on the DD statement that creates the spool data set,
JES2 uses a question mark (?).
By default a user has access only to that user's own JESSPOOL resources. However,
situations exist where a user legitimately requires access to jobs that run under another
user's userid. In particular, if a user routes SYSOUT to an external writer, the external
writer should have access to that user's SYSOUT.
The localnodeid. resource will be restricted to only system programmers, operators, and
automated operations personnel with access of ALTER. All access will be logged.
(localnodeid. resource includes all generic and/or masked permissions, example:
localnodeid.**, localnodeid.*, etc.)
RDEF JESSPOOL localnodeid.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
DATA('PROTECT JESSPOOL AT HIGH LEVEL, REF ZJES0046')
PE localnodeid.** CL(JESSPOOL) ID(syspsmpl) ACC(A)
The JESSPOOL localnodeid.userid.jobname.jobid.dsnumber.name, whether generic
and/or masked, can be made available to users when approved by the ISSO. Access
will be identified at the minimum access for the user to accomplish the users function,
SERVICE(READ, UPDATE, DELETE, ADD). All access will be logged. An example is
team members within a team, providing the capability to view, help, and/or debug other
team member jobs/processes. If frequent situations occur where users working on a
common project require selective access to each other's jobs, the installation may
delegate to the individual users the authority to grant access, but only with the approval
of the ISSO.
RDEF JESSPOOL localnode.userid.jobname.jobid.dsnumber.name -
UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) -
DATA('PROTECT JESSPOOL, REF ZJES0046')
PE localnode.userid.jobname.jobid.dsnumber.name CL(JESSPOOL)
ID(\<users_or_groups\>) ACC(R)
If IBM's SDSF product is installed on the system, resources defined to the JESSPOOL
resource class control functions related to jobs, output groups, and SYSIN/SYSOUT
data sets on various SDSF panels.
CSSMTP will not be granted to the JESSPOOL resource of the high-level "node." or
"localnodeid.". CSSMTP can have access to the specific approved JESSPOOL
resources, minimally qualified to the node.userid. and all access will be logged. This will
ensure system records who (userid) sent traffic to CSSMTP, when, and what
job/process.
Spooling products users (CA-SPOOL, CA View, etc.) will be restricted to
localnodeid.userid.jobname.jobid.dsnumber.name, whether generic and/or masked,
when approved by the ISSO. Logging of access is not required.
Conduct a review of JESSPOOL resource rules. If a rule has been determined not to
have been used within the last two years, the rule must be removed.

## 1.115 RACF-JS-000100 IBM z/OS JES2 system commands must be protected in accordance with security requirements. (Manual)

Level: CAT II

Extended MCS support allows the installation to control the use of JES2 system
commands through the ESM. These commands are subject to various types of potential
abuse. For this reason, it is necessary to place restrictions on the JES2 system
commands that can be entered by particular operators.
Some commands are particularly dangerous and should only be used when less drastic
options have been exhausted. Misuse of these commands can create a situation in
which the only recovery is an IPL.
To control access to JES2 system commands, apply the following:
implementing security:
Define the JES2.** resource in the OPERCMDS class with an access of NONE and all
access is logged.
Define the JES2 system commands as specified in the IBM z/OS JES2 Commands to
be restricted to the appropriate personnel (e.g., operations staff, systems programming
personnel, general users), as determined in the documented site Security Plan.
Define the JES2 system commands with proper logging as determined in the
documented site Security Plan.
Note: Display commands and others as deemed by the site IAW site security plan may
be allowed for all users with no logging.
Build a command file based on the referenced JES2 Command Table. A sample of the
commands in the command file is provided here:
RDEF OPERCMDS JES2.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
DATA('REQUIRED BY SRR PDI ZJES0052')
RDEF OPERCMDS JES2..** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
DATA('REQUIRED BY SRR PDI ZJES0052')
PE JES2..** CL(OPERCMDS) ID() ACC(U)
SETR RACL(OPERCMDS) REF

## 1.116 RACF-JS-000110 IBM z/OS surrogate users must be controlled in accordance with proper security requirements. (Manual)

Level: CAT II

Configure the SURROGAT as follows:
For executionuserid.SUBMIT resources defined to the SURROGAT resource class,
ensure the following items are in effect regarding surrogate controls:
All executionuserid.SUBMIT resources defined to the SURROGAT resource class
specify a default access of NONE.
All resource access is logged; at the discretion of the ISSM/ISSO scheduling tasks may
be exempted.
Access authorization is restricted to scheduling tools, started tasks or other system
applications required for running production jobs.
Other users may have minimal access required for running production jobs with
documentation properly approved and filed with the site security official (ISSM or
equivalent).
Consider the following recommendations when implementing security for Surrogate
Users:
Keep the use of Surrogate Users outside of those granted to the scheduling software to
a minimum number of individuals.
The simplest configuration is to only use Surrogate resource for the appropriate
Scheduling task/software for production scheduling purposes as documented.
Temporary use of surrogate resource of the production batch to the scheduling tasks
may be allowed for a period for testing by the appropriate specific production Support
Team members. Authorization, eligibility, and test period are determined by site policy.
Access authorization is restricted to the minimum number of personnel required for
running production jobs. However, Surrogate usage should not become the default for
all jobs submitted by individual userids (i.e., system programmer must use their
assigned individual userids for software installation, duties, whereas a Cross Authorized
ACID would normally be utilized for scheduled batch production only and as such must
normally be limited to the scheduling task such as CONTROLM) and not granted as a
normal daily basis to individual users.
Command samples are provided to define/permit SURROGAT profiles:
SETR CLASSACT(SURROGAT)
SETR GENERIC(SURROGAT) GENCMD(SURROGAT)
SETR RACL(SURROGAT)
RDEF SURROGAT .SUBMIT UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
DATA('SUBMIT JOBS FOR , REFERENCE ZJES0060')
PE .SUBMIT CL(SURROGAT) ID(\<authorized user such as CONTROLM\>)

## 1.117 RACF-JS-000120 IBM z/OS RJE workstations and NJE nodes must be controlled in accordance with security requirements. (Manual)

Level: CAT II

Note that this guidance addresses RJE Workstations that are "Dedicated". If an RJE
workstation is dedicated, the assumption is that the RJE to host connection is hard-
wired between the RJE and host. In this case the RMT definition statement will contain
the keyword LINE= which specifies that this RJE is only connected via that one LINE
statement.
Review the JES2 parameters for RJE workstation definitions by searching for RMT( in
the report.
Configure the RJE workstation userids to be defined as follows:
A userid of RMTnnnn is defined to RACF for each RJE workstation, where nnnn is the
number on the RMT statement.
No userid segments (e.g., TSO, CICS, etc.) are defined.
Restricted from accessing all data sets and resources with exception of the
corresponding JESINPUT-class profile for that remote.
Review Chapter 17 of the RACF Security Admin Guide. The following is an example
that show proper implementation:
AG RMTGRP OWNER(ADMIN) SUPGROUP(ADMIN)
AU RMT777 NAME('RMT RJE 777') DFLTGRP(RMTGRP) OWNER(RMTGRP)
DATA('COMPLY WITH ZJES0011') NOPASS RESTRICTED
PE RMT777 CL(JESINPUT) ID(RMT777)
Ensure that a FACILITY-Class profile exists in the format RJE.RMTnnnn where nnn
identifies the remote number.
A command example is shown here:
RDEF FACILITY RJE.RMT777 UACC(NONE) OWNER(ADMIN) DATA('COMPLY WITH
ZJES0011 FOR RJE 777')

## 1.118 RACF-OS-000010 IBM z/OS must configure system wait times to protect resource availability based on site priorities. (Manual)

Level: CAT II

Configure the SMFPRMxx JWT to "15" minutes for classified systems.
The JWT parameter can be greater than "15" minutes if the system is processing
unclassified information and the following items are reviewed:
-If a session is not terminated, but instead is locked out after "15" minutes of inactivity, a
process must be in place that requires user identification and authentication before the
session is unlocked. Session lock-out will be implemented through system controls or
terminal screen protections.
-A system's default time for terminal lock-out or session termination may be lengthened
to "30" minutes at the discretion of the ISSM or ISSO. The ISSM and/or ISSO will
maintain the documentation for each system with a time-out adjusted beyond the 15-
minute recommendation to explain the basis for this decision.
-The ISSM and/or ISSO may set selected userids to have a time-out of up to "60"
minutes to complete critical reports or transactions without timing out. Each exception
must meet the following criteria:
-The time-out exception cannot exceed 60 minutes.
-A letter of justification fully documenting the user requirement(s) must be submitted and
approved by the site ISSM or ISSO. In addition, this letter must identify an alternate
means of access control for the terminal(s) involved (e.g., a room that is locked at all
times, a room with a cipher lock to limit access, a password protected screen saver set
to 30 minutes or less, etc.).
-The requirement must be revalidated on an annual basis.
Configure any TWT and or SWT to be equal or less than the JWT.

## 1.119 RACF-OS-000020 The IBM z/OS BPX.SMF resource must be properly configured. (Manual)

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

## 1.120 RACF-OS-000030 IBM z/OS SMF recording options for the TN3270 Telnet Server must be properly specified. (Manual)

Level: CAT II

Configure the TELNETPARMS SMFINIT and SMFTERM statements in the
PROFILE.TCPIP file to conform to the requirements specified below.
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
The TELNETPARMS SMFINIT statement is coded with the TYPE119 operand within
each TELNETPARMS statement block.
The TELNETPARMS SMFTERM statement is coded with the TYPE119 operand within
each TELNETPARMS statement block.
Note: The SMFINIT and SMFTERM statement can appear in both TELNETGLOBAL
and TELNETPARM statement blocks. If duplicate statements appear in the
TELNETGLOBALS, TELNETPARMS, Telnet uses the last valid statement that was
specified.

## 1.121 RACF-OS-000040 IBM RACF must be installed and active on the system. (Manual)

Level: CAT I

Refer to the IBM Security Server RACF System Programmer Guide and the IBM
Security Server RACF Security Administrator guide to properly implement RACF on the
system.

## 1.122 RACF-OS-000050 The IBM z/OS system administrator (SA) must develop a process to disable emergency accounts after the crisis is resolved or 72 hours. (Manual)

Level: CAT II

Develop a process to disable emergency accounts after the crisis is resolved or 72
hours.

## 1.123 RACF-OS-000060 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are created. (Manual)

Level: CAT II

Develop a documented develop a process to notify appropriate personnel when
accounts are created.

## 1.124 RACF-OS-000070 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are modified. (Manual)

Level: CAT II

Develop a documented develop a process to notify appropriate personnel when
accounts are modified.

## 1.125 RACF-OS-000080 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are deleted. (Manual)

Level: CAT II

Develop a documented develop a process to notify appropriate personnel when
accounts are deleted.

## 1.126 RACF-OS-000090 The IBM z/OS system administrator (SA) must develop a process to notify appropriate personnel when accounts are removed. (Manual)

Level: CAT II

Develop a documented develop a process to notify appropriate personnel when
accounts are removed.

## 1.127 RACF-OS-000100 The IBM z/OS system administrator (SA) must develop a process to notify information system security officers (ISSOs) of account enabling actions. (Manual)

Level: CAT II

Develop a documented process to notify the ISSOs of account enabling actions.

## 1.128 RACF-OS-000110 IBM z/OS required SMF data record types must be collected. (Manual)

Level: CAT II

Ensure that SMF recording options are consistent with those outlined below.
IBM SMF Records to be collect at a minimum:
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

## 1.129 RACF-OS-000120 IBM z/OS must employ a session manager to manage display of the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Configure any session manger in use to display the Standard Mandatory DoD Notice
and Consent Banner before granting access to the system.

## 1.130 RACF-OS-000130 IBM z/OS must specify SMF data options to assure appropriate activation. (Manual)

Level: CAT II

Ensure that collection options for SMF Data are consistent with options specified below.
Review all SMF recording specifications found in SMFPRMxx members. Ensure that
SMF recording options used are consistent with those outlined below.
The settings for several parameters are critical to the collection process:
ACTIVE - Activates the collection of SMF data.
MAXDORM(mmss) - Specifies the amount of real time that SMF allows data to remain
in an SMF buffer before it is written to a recording data set. Use the MAXDORM
parameter to minimize the amount of data lost because of system failure. This value is
site determined and should be carefully configured.
SID - Specifies the system ID to be recorded in all SMF records.
SYS(DETAIL) - Controls the level of detail recorded.
SYS(INTERVAL) - Ensures the periodic recording of data for long running jobs.
SYS - Specifies the types and sub types of SMF records that are to be collected.
SYS(TYPE) indicates that the supplied list is inclusive (i.e., specifies the record types to
be collected). Record types not listed are not collected. SYS(NOTYPE) indicates that
the supplied list is exclusive (i.e., specifies those record types not to be collected).
Record types not listed are not collected. The site may use either form of this parameter
to specify SMF record type collection. However, at a minimum all record types listed.

## 1.131 RACF-OS-000140 IBM z/OS SMF collection files (system MANx datasets or LOGSTREAM DASD) must have storage capacity to store at least one weeks worth of audit data. (Manual)

Level: CAT II

Make sure output file and dump procedures allow storage capacity to store one week's
worth of audit data.

## 1.132 RACF-OS-000150 IBM z/OS system administrators must develop an automated process to collect and retain SMF data. (Manual)

Level: CAT II

The ISSO will ensure that an automated process is in place to collect SMF data.
Review SMF data collection and retention processes. Develop processes are
automatically started to dump SMF collection files immediately upon their becoming full.
To ensure that all SMF data is collected in a timely manner, and to reduce the risk of
data loss, the site will ensure that automated mechanisms are in place to collect and
retain all SMF data produced on the system. Dump the SMF files (MANx) in systems
based on the following guidelines:
-Dump each SMF file as it fills up during the normal course of daily processing
-Dump all remaining SMF data at the end of each processing day or
-Establish a process using Audit logging

## 1.133 RACF-OS-000160 IBM z/OS BUFUSEWARN in the SMFPRMxx must be properly set. (Manual)

Level: CAT II

Configure the BUFUSEWARN statement in SMFPRMxx to "75" (75%) or less.

## 1.134 RACF-OS-000170 IBM z/OS NOBUFFS in SMFPRMxx must be properly set (default is MSG). (Manual)

Level: CAT II

Configure NOBUFFS to "HALT" unless availability is an overriding concern then
NOBUFFS can be set to MSG.

## 1.135 RACF-OS-000180 The IBM z/OS SNTP daemon (SNTPD) must be active. (Manual)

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
//PARM='/ -d'
//SYSPRINT DD SYSOUT=*,DCB=(RECFM=F,LRECL=132,BLKSIZE=132)
//SYSIN DD DUMMY
//SYSERR DD SYSOUT=*
//SYSOUT DD SYSOUT=*,DCB=(RECFM=F,LRECL=132,BLKSIZE=132)
//CEEDUMP DD SYSOUT=*
//SYSABEND DD SYSOUT=*
```

## 1.136 RACF-OS-000190 IBM z/OS SNTP daemon (SNTPD) permission bits must be properly configured. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
configure the UNIX permission bits and user audit bits on the SNTPD to conform to the
specifications below:
/usr/sbin/sntpd 1740 faf

## 1.137 RACF-OS-000200 IBM z/OS PARMLIB CLOCKxx must have the Accuracy PARM properly coded. (Manual)

Level: CAT II

Define the CLOCKxx statement to include the ACCURACY parm set to "1000".

## 1.138 RACF-OS-000210 IBM RACF must define UACC of NONE on all profiles. (Manual)

Level: CAT I

Define each dataset and resource profile with UACC(NONE), excluding the exceptions
of NODES and DIGTCERT profiles.

## 1.139 RACF-OS-000220 IBM z/OS PASSWORD data set and OS passwords must not be used. (Manual)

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

## 1.140 RACF-OS-000240 The IBM z/OS Policy Agent must employ a deny-all, allow-by-exception firewall policy for allowing connections to other systems. (Manual)

Level: CAT II

Develop a policy application and policy agent to employ a deny-all, allow-by-exception
firewall policy for allowing connections to other systems.

## 1.141 RACF-OS-000250 Unsupported system software must not be installed and/ or active on the system. (Manual)

Level: CAT I

For all products that meet the following criteria:
• Uses authorized and restricted z/OS interfaces by utilizing Authorized Program
Facility (APF) authorized modules or libraries.
• Requires access to system datasets or sensitive information or requires special
or privileged authority to run.
The ISSO will ensure that unsupported system software for the products in the above
category is removed or upgraded prior to a vendor dropping support.
Authorized software that is NO longer supported is a CAT I vulnerability. The customer
and site will be given six months to mitigate the risk, develop a supported solution, or
obtain a formal letter approving such risk/software.

## 1.142 RACF-OS-000260 IBM z/OS must not allow nonexistent or inaccessible LINKLIST libraries. (Manual)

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
-Avoid inclusion of sensitive libraries in the LNKLSTxx member unless absolutely
required.
-The LNKLSTxx and PROGxx (LNKLST entries) members will contain only required
libraries. On a semiannual basis, Software Support should review the volume serial
numbers, and should verify them in accordance with the system catalog. Software
Support will remove all nonexistent libraries. The ISSO should modify and/or delete the
rules associated with these libraries.

## 1.143 RACF-OS-000270 IBM z/OS must not allow nonexistent or inaccessible Link Pack Area (LPA) libraries. (Manual)

Level: CAT II

Review all entries contained in the LPA members for the actual existence of each
library. Develop a plan of action to correct deficiencies.
The system Link Pack Area (LPA) is the component of MVS that maintains core
operating system functions resident in main storage. A security concern exists when
libraries from which LPA modules are obtained require APF authorization.
Control over residence in the LPA is specified within the operating system in the
following members of the data set SYS1.PARMLIB:
-LPALSTxx specifies the names of libraries to be concatenated to SYS1.LPALIB when
the LPA is generated at IPL in an MVS/XA or MVS/ESA system. (The xx is the suffix
designated by the LPA parameter in the IEASYSxx member of SYS1.PARMLIB or
overridden by the computer operator at system initial program load [IPL].)
-IEAFIXxx specifies the names of modules from SYS1.SVCLIB, the LPALSTxx
concatenation, and the LNKLSTxx concatenation that are to be temporarily fixed in
central storage in the Fixed LPA (FLPA) for the duration of an IPL. (The xx is the suffix
designated by the FIX parameter in the IEASYSxx member of SYS1.PARMLIB or
overridden by the computer operator at IPL.)
-IEALPAxx specifies the names of modules that will be loaded from the following:
? SYS1.SVCLIB
? The LPALSTxx concatenation
? The LNKLSTxx concatenation as a temporary extension to the existing Pageable
LPA (PLPA) in the Modified LPA (MLPA) for the duration of an IPL. (The xx is the suffix
designated by the MLPA parameter in the IEASYSxx member of SYS1.PARMLIB or
overridden by the computer operator at IPL.)
Use the following recommendations and techniques to control the exposures created by
the LPA facility:
-The LPALSTxx, IEAFIXxx, and IEALPAxx members will contain only required libraries.
On a semiannual basis, Software Support should review the volume serial numbers,
and should verify them in accordance with the system catalog. Software Support will
remove all nonexistent libraries. The ISSO should modify and/or delete the rules
associated with these libraries.

## 1.144 RACF-OS-000280 IBM z/OS must not have inaccessible APF libraries defined. (Manual)

Level: CAT II

Review the entire list of APF authorized libraries and remove those which are no longer
valid designations.

## 1.145 RACF-OS-000290 IBM zOS inapplicable PPT entries must be invalidated. (Manual)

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
(unprivileged) values for the subparameters:
PPT PGMNAME()
Assemble documentation regarding these PPT entries, and the ISSO will keep it on file.
Include the following in the documentation:
• The product and release for which the PPT entry was made
• The last date this entry was reviewed to authenticate status
• The reason the module's privileges are being revoked

## 1.146 RACF-OS-000300 IBM z/OS LNKAUTH=APFTAB must be specified in the IEASYSxx member(s) in the currently active parmlib data set(s). (Manual)

Level: CAT II

Configure LNKAUTH=APFTAB in the IEASYS00 member of PARMLIB.

## 1.147 RACF-OS-000310 IBM z/OS must not have duplicated sensitive utilities and/or programs existing in APF libraries. (Manual)

Level: CAT III

Review and ensure that duplicate sensitive utility(ies) and/or program(s) do not exist in
APF-authorized libraries. Identify all versions of the sensitive utilities contained in APF-
authorized libraries listed in the above check. In cases where duplicates exist, ensure
no exposure has been created and written justification has been filed with the ISSO.
Comparisons among all the APF libraries will be done to ensure that an exposure is not
created by the existence of identically named modules. Address any sensitive utility
concerns so that the function can be restricted as required.

## 1.148 RACF-OS-000320 The IBM z/OS systems requiring data-at-rest protection must properly employ IBM DS8880 or equivalent hardware solutions for full disk encryption. (Manual)

Level: CAT I

Employ IBM's DS8880 hardware or equivalent hardware solutions to ensure full disk
encryption.

## 1.149 RACF-OS-000350 IBM z/OS sensitive and critical system data sets must not exist on shared DASDs. (Manual)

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
access to the shared volume(s), protecting the data set(s) whether the data set(s) are
used or not used on the systems that have the shared volume(s) available to them.

## 1.150 RACF-OS-000360 The IBM z/OS Policy Agent must contain a policy that protects against or limits the effects of denial-of-service (DoS) attacks by ensuring the operating system is implementing rate-limiting measures on impacted network interfaces. (Manual)

Level: CAT II

Develop Policy application and policy agent to protect against or limit the effects of
denial-of-service (DoS) attacks by ensuring the operating system is implementing rate-
limiting measures on impacted network interfaces.

## 1.151 RACF-OS-000370 The IBM z/OS Policy Agent must contain a policy that manages excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Develop Policy application and Policy agent to manage excess capacity.

## 1.152 RACF-OS-000400 The IBM z/OS must employ a session manager that conceals, via the session lock, information previously visible on the display with a publicly viewable image. (Manual)

Level: CAT II

Configure the session manager to conceal, via the session lock, information previously
visible on the display with a publicly viewable image.

## 1.153 RACF-OS-000410 IBM z/OS must employ a session manager to manage session lock after a 15-minute period of inactivity. (Manual)

Level: CAT II

Configure the session manager to initiate a session lock after a 15-minute period of
inactivity.

## 1.154 RACF-OS-000420 IBM z/OS must employ a session for users to directly initiate a session lock for all connection types. (Manual)

Level: CAT II

Develop a procedure to offload SMF files to a different system or media than the system
being audited.

## 1.155 RACF-OS-000430 IBM z/OS must employ a session manager to manage retaining a users session lock until that user reestablishes access using established identification and authentication procedures. (Manual)

Level: CAT II

Configure the session manager to retain a user's session lock until that user
reestablishes access using established identification and authentication procedures.

## 1.156 RACF-OS-000440 IBM z/OS system administrator must develop a procedure to remove or disable temporary user accounts after 72 hours. (Manual)

Level: CAT II

Develop a procedure to automatically remove or disable temporary user accounts after
72 hours.

## 1.157 RACF-OS-000460 IBM z/OS system administrator must develop a procedure to notify designated personnel if baseline configurations are changed in an unauthorized manner. (Manual)

Level: CAT II

Develop a procedure to notify designated personnel if baseline configurations are
changed in an unauthorized manner.

## 1.158 RACF-OS-000470 IBM z/OS system administrator must develop a procedure to provide an audit reduction capability that supports on-demand reporting requirements. (Manual)

Level: CAT II

Develop a procedure to provide an audit reduction capability that supports on-demand
reporting requirements.

## 1.159 RACF-OS-000490 IBM z/OS system administrator must develop a procedure to remove all software components after updated versions have been installed. (Manual)

Level: CAT II

Develop a procedure to remove all software components after updated versions have
been installed.

## 1.160 RACF-OS-000500 IBM z/OS must shut down the information system, restart the information system, and/or notify the system administrator when anomalies in the operation of any security functions are discovered. (Manual)

Level: CAT II

Develop a procedure to shut down the information system, restart the information
system, and/or notify the system administrator when anomalies occur.

## 1.161 RACF-OS-000510 IBM z/OS system administrator must develop a procedure to offload SMF files to a different system or media than the system being audited. (Manual)

Level: CAT II

Develop a procedure to offload SMF files to a different system or media than the system
being audited.

## 1.162 RACF-SH-000010 IBM z/OS SMF recording options for the SSH daemon must be configured to write SMF records for all eligible events. (Manual)

Level: CAT II

Configure the SERVERSMF statement in the SSH Daemon configuration file to
TYPE119_U83.

## 1.163 RACF-SH-000020 The IBM RACF SSH daemon must be configured to use a FIPS 140-2 compliant cryptographic algorithm to protect confidential information and remote access sessions. (Manual)

Level: CAT I

Edit the SSH daemon configuration and remove any ciphers not starting with "aes". If
necessary, add a "Ciphers" line using FIPS 140-2 compliant algorithms.
Configure for message authentication to MACs "hmac-sha1" or greater.
Edit the z/OS-specific sshd server systemwide configuration file configuration as
follows:
FIPSMODE=YES
CiphersSource=ICSF
MACsSource=ICSF

## 1.164 RACF-SH-000040 The SSH daemon must be configured with the Standard Mandatory DoD Notice and Consent Banner. (Manual)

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

## 1.165 RACF-SH-000050 IBM z/OS SSH daemon must be configured to only use the SSHv2 protocol. (Manual)

Level: CAT I

Edit the sshd_config file and set the "Protocol" setting to "2".

## 1.166 RACF-SH-000060 IBM z/OS, for PKI-based authentication, must use the ICSF or ESM for key management. (Manual)

Level: CAT II

Define all Keys/Certificates to ICSF or the security database.
Remove all .kdb and .jks key files.

## 1.167 RACF-SL-000010 IBM z/OS permission bits and user audit bits for HFS objects that are part of the Syslog daemon component must be properly configured. (Manual)

Level: CAT II

Configure the UNIX permission bits and user audit bits on the HFS directories and files
for the Syslog daemon to conform to the specifications in the SYSLOG Daemon HFS
Object Security Settings table below.
Log files should have security that prevents anyone except the syslogd process and
authorized maintenance jobs from writing to or deleting them.
A maintenance process to periodically clear the log files is essential. Logging stops if
the target file system becomes full.

```text
SYSLOG Daemon HFS Object Security Settings
File Permission Bits User Audit Bits
/usr/sbin/syslogd 1740 fff
[Configuration File]
/etc/syslog.conf 0744 faf
[Output log file defined in the configuration file]
0744 fff
```

The following represents a hierarchy for permission bits from least restrictive to most
restrictive:

```text
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r--
1 --x
0 --- (most restrictive)
```

The possible audit bits settings are as follows:

```text
f log for failed access attempts
a log for failed and successful access
- no auditing
```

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

## 1.168 RACF-SL-000020 The IBM z/OS Syslog daemon must be started at z/OS initialization. (Manual)

Level: CAT II

Review the files used to initialize tasks during system IPL (e.g., /etc/rc, SYS1.PARMLIB,
any job scheduler definitions) configure the Syslog daemon to start automatically during
z/OS system initialization.
It is important that syslogd be started during the initialization phase of the z/OS system
to ensure that significant messages are not lost. As with other z/OS UNIX daemons,
there is more than one way to start SYSLOGD. It can be started as a process in the
/etc/rc file or as a z/OS started task.

## 1.169 RACF-SL-000030 The IBM z/OS Syslog daemon must be properly defined and secured. (Manual)

Level: CAT II

The Syslog daemon userid is SYSLOGD.
Define the SYSLOGD userid as a PROTECTED userid.
Define the SYSLOGD userid has UID(0), HOME('/'), and PROGRAM('/bin/sh') specified
in the OMVS segment.
To set up and use as an MVS Started Proc, the following sample commands are
provided:

```text
AU SYSLOGD NAME('stc, tcpip') NOPASSWORD NOOIDCARD DFLTGRP(STC) -
OWNER(STC) DATA('Reference ISLG0020 for proper setup ')
ALU SYSLOGD DFLTGRP(stctcpx)
ALU SYSLOGD OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
CO SYSLOGD GROUP(stctcpx) OWNER(stctcpx)
```

A matching entry mapping the SYSLOGD started proc to the SYSLOGD userid is in the
STARTED resource class.
RDEF STARTED SYSLOGD.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
STDATA(USER(SYSLOGD) GROUP(STC))
If /etc/rc is used to start the Syslog daemon, ensure that the _BPX_JOBNAME and BPX
USERID environment variables are assigned a value of SYSLOGD.

## 1.170 RACF-SM-000010 IBM z/OS DFSMS Program Resources must be properly defined and protected. (Manual)

Level: CAT II

(Note: The resource type, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource type, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.)
Refer to the chapter titled "Protecting the Storage Management Subsystem" in the IBM
z/OS DFSMSdfp Storage Administration Guide.
Use SMS Program Resources tables to determine the resources and access
requirements for SMS Program Resources. Ensure the guidelines for the resource type,
resources, and/or generic equivalent are specified.
The RACF resources as designated in the table above are defined with a default access
of NONE.
The RACF resource access authorizations restrict access to the appropriate personnel
as designated in the table above.
The following commands are provided as a sample for implementing resource controls:

```text
RDEF PROGRAM ACBFUTO2 ADDMEM('SYS1.DSF.DGTLLIB'//NOPADCHK) -
DATA('ADDED PER SRR PDI ZSMS0012 ') -
AUDIT(FAILURE(READ)) UACC(NONE) OWNER(ADMIN)
PERMIT ACBFUTO2 CLASS(PROGRAM) ID(********)
```

## 1.171 RACF-SM-000020 IBM z/OS DFSMS control data sets must be protected in accordance with security requirements. (Manual)

Level: CAT II

Review the SYS1.PARMLIB(IGDSMS00) data set to identify the fully qualified file
names for the following SMS data sets:

```text
Source Control Data Set (SCDS)
Active Control Data Set (ACDS)
Communications Data Set (COMMDS)
Automatic Class Selection Routine Source Data Sets (ACS)
ACDS Backup
COMMDS Backup
```

Configure the RACF data set rules for the SCDS, ACDS, COMMDS, and ACS data sets
to restrict WRITE or greater access to only z/OS systems programming personnel.
Note: At the discretion of the ISSM, DASD administrators are allowed UPDATE access
to the control datasets.
Some example commands to implement the proper controls are shown here:

```text
AD 'sys3.dfsms.mmd.commds.**' UACC(NONE) OWNER(SYS3) AUDIT(ALL(READ)) DATA('PROTECTED PER ZSMS0020')
PE 'sys3.dfsms.mmd.commds.**' ID(<syspsmpl>) ACC(A)
```

## 1.172 RACF-SM-000030 IBM z/OS DFSMS-related RACF classes must be active. (Manual)

Level: CAT II

Configure SETRopts to include MGMTCLAS, STORCLAS, PROGRAM, and FACILITY
resources classes as ACTIVE.
The classes can be activated with the command:
SETR CLASSACT(MGMTCLAS STORCLAS PROGRAM FACILITY)
The classes can be RACLISTED with the command:
SETR RACL(MGMTCLAS STORCLAS)

## 1.173 RACF-SM-000040 IBM z/OS DFSMS resources must be protected in accordance with the proper security requirements. (Manual)

Level: CAT II

(Note: The resources and/or resource prefixes identified below are examples of a
possible installation. The actual resource type, resources, and/or resource prefixes are
determined when the product is actually installed on a system through the product's
installation guide and can be site specific.)
Below is listed the access requirements for SMS Resources. Configure the resources
and/or generic equivalent are followed.
The RACF resources are defined with a default access of NONE.
The RACF resource rules for the resources specify UACC(NONE) and NOWARNING.
Ensure that no access is given to the high-level STGADMIN resource.
Example:

```text
RDEF FACILITY STGADMIN.** OWNER(ADMIN) -
UACC(NONE) AUDIT(ALL(READ))
```

Ensure no access is given to resource
STGADMIN.IGG.CATALOG.SECURITY.CHANGE.*
Example:

```text
RDEF FACILITY STGADMIN.IGG.CATALOG.SECURITY.CHANGE OWNER(ADMIN) -
UACC(NONE) AUDIT(ALL(READ))
```

The STGADMIN.DPDSRN.olddsname is restricted to system programmers and all
access is logged.
Example:

```text
RDEF FACILITY STGADMIN.DPDSRN.olddsname OWNER(ADMIN) -
UACC(NONE) AUDIT(ALL(READ))
PE STGADMIN.DPDSRN.olddsname CL(FACILITY) ID(syspsmpl)
```

The STGADMIN.IGD.ACTIVATE.CONFIGURATION is restricted to system
programmers and all access is logged.
Example:

```text
RDEF FACILITY STGADMIN.IGD.ACTIVATE.CONFIGURATION OWNER(ADMIN) -
UACC(NONE) AUDIT(ALL(READ))
PE STGADMIN.IGD.ACTIVATE.CONFIGURATION CL(FACILITY) ID(syspsmpl)
```

The STGADMIN.IGG.DEFDEL.UALIAS is restricted to System Programmers and
Security personnel and all access is logged.
Example:

```text
RDEF FACILITY STGADMIN.IGG.DEFDEL.UALIAS OWNER(ADMIN) -
UACC(NONE) AUDIT(ALL(READ))
PE STGADMIN.IGG.DEFDEL.UALIAS CL(FACILITY) ID(secasmpl)
PE STGADMIN.IGG.DEFDEL.UALIAS CL(FACILITY) ID(secdsmpl)
PE STGADMIN.IGG.DEFDEL.UALIAS CL(FACILITY) ID(syspsmpl)
```

The following resources and prefixes may be available to the end user.

```text
STGADMIN.ADR.COPY.CNCURRNT
STGADMIN.ADR.COPY.FLASHCPY
STGADMIN.ADR.COPY.TOLERATE.ENQF
STGADMIN.ADR.DUMP.CNCURRNT
STGADMIN.ADR.DUMP.TOLERATE.ENQF
STGADMIN.ADR.RESTORE.TOLERATE.ENQF
STGADMIN.ARC.ENDUSER.*
STGADMIN.IGG.ALTER.SMS
```

Example:

```text
RDEF FACILITY STGADMIN.ADR.COPY.CNCURRNT.** OWNER(ADMIN) -
UACC(NONE) AUDIT(FAILURE(READ))
PE STGADMIN.ADR.COPY.CNCURRNT.** CL(FACILITY) ID(endusers)
```

The following resource is restricted to Application Production Support Team members,
Automated Operations, DASD managers, and system programmers.
STGADMIN.IDC.DCOLLECT
Example:

```text
RDEF FACILITY STGADMIN.IDC.DCOLLECT.** OWNER(ADMIN) -
UACC(NONE) AUDIT(FAILURE(READ))
PE STGADMIN.IDC.DCOLLECT.** CL(FACILITY) ID(appssmpl)
PE STGADMIN.IDC.DCOLLECT.** CL(FACILITY) ID(autosmpl)
PE STGADMIN.IDC.DCOLLECT.** CL(FACILITY) ID(dasbsmpl)
PE STGADMIN.IDC.DCOLLECT.** CL(FACILITY) ID(dasdsmpl)
PE STGADMIN.IDC.DCOLLECT.** CL(FACILITY) ID(syspsmpl)
```

The following resources are restricted to Application Production Support Team
members, DASD managers, and system programmers.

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
RDEF FACILITY STGADMIN.ARC.CANCEL.** OWNER(ADMIN) -
UACC(NONE) AUDIT(FAILURE(READ))
PE STGADMIN.ARC.CANCEL.** CL(FACILITY) ID(appssmpl)
PE STGADMIN.ARC.CANCEL.** CL(FACILITY) ID(dasbsmpl)
PE STGADMIN.ARC.CANCEL.** CL(FACILITY) ID(dasdsmpl)
PE STGADMIN.ARC.CANCEL.** CL(FACILITY) ID(syspsmpl)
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
RDEF FACILITY STGADMIN.ADR.** OWNER(ADMIN) -
UACC(NONE) AUDIT(FAILURE(READ))
PE STGADMIN.ADR.** CL(FACILITY) ID(dasbsmpl)
PE STGADMIN.ADR.** CL(FACILITY) ID(dasdsmpl)
PE STGADMIN.ADR.** CL(FACILITY) ID(syspsmpl)
```

The following Storage Administrator functions prefix is restricted to DASD managers
and system programmers and all access is logged.
STGADMIN.ADR.STGADMIN.*
Example:

```text
RDEF FACILITY STGADMIN.ADR.STGADMIN.** OWNER(ADMIN) -
UACC(NONE) AUDIT(ALL(READ))
PE STGADMIN.ADR.STGADMIN.** CL(FACILITY) ID(dasbsmpl)
PE STGADMIN.ADR.STGADMIN.** CL(FACILITY) ID(dasdsmpl)
PE STGADMIN.ADR.STGADMIN.** CL(FACILITY) ID(syspsmpl)
```

## 1.174 RACF-SM-000050 IBM z/OS using DFSMS must properly specify SYS(x).PARMLIB(IGDSMSxx), SMS parameter settings. (Manual)

Level: CAT II

Configure the DFSMS-related PDS members and statements specified in the system
parmlib concatenation as outlined below:
Parameter Key
SMS
ACDS(ACDS data set name)
COMMDS(COMMDS data set name)

## 1.175 RACF-SM-000060 IBM z/OS DFSMS control data sets must reside on separate storage volumes (Manual)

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

## 1.176 RACF-TC-000010 IBM z/OS PROFILE.TCPIP configuration statements for the TCP/IP stack must be coded properly. (Manual)

Level: CAT II

Ensure the following items are in effect for the configuration statements specified in the
TCP/IP Profile configuration file:
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
The SMFPARMS statement is not coded or commented out.
The DELETE statement is not coded or commented out for production systems.
The SMFCONFIG statement is coded with (at least) the FTPCLIENT and
TN3270CLIENT operands.
The TCPCONFIG and UDPCONFIG statements are coded with (at least) the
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
SMFCONFIG- - Specifies SMF logging options for Telnet, FTP, TCP, API, and stack
activity
• Controls collection of audit data
TCPCONFIG- Specifies various settings for the TCP protocol layer of TCP/IP
• Controls port access
TCPCONFIG coded with TTLS - Specifies that the AT-TLS function is activated for the
TCP/IP stack. The AT-TLS function provides invocation of System SSL in the TCP
transport layer of the stack.
Note: If AT-TLS is enabled, users must activate the SERVAUTH class, define the
INITSTACK resource profile, and permit users to it.
NOTE: If the INCLUDE statement is coded, the data set specified will be checked for
access authorization compliance.

## 1.177 RACF-TC-000020 IBM z/OS must be configured to restrict all TCP/IP ports to ports, protocols, and/or services as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Configure TCP/IP PROFILE port definitions to adhere to ports, protocols, and/or
services, as defined in the Ports, Protocols, and Services Management (PPSM)
Category Assurance List (CAL) and vulnerability assessments.

## 1.178 RACF-TC-000030 IBM z/OS permission bits and user audit bits for HFS objects that are part of the Base TCP/IP component must be properly configured. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
configure the UNIX permission bits and user audit bits on the HFS directories and files
for the FTP Server to conform to the specifications in the table below:

```text
BASE TCP/IP HFS Object Security Settings
File Permission Bits User Audit Bits
/etc/hosts 0744 faf
/etc/protocol 0744 faf
/etc/resolv.conf 0744 faf
/etc/services 0740 faf
/usr/lpp/tcpip/sbin 0755 faf
/usr/lpp/tcpip/bin 0755 faf
```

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

## 1.179 RACF-TC-000040 IBM z/OS TCP/IP resources must be properly protected. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for TCP/IP resources.
(Note: The resource class, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource class, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.)
Ensure that the EZA, EZB, and IST resources and/or generic equivalent are defined to
the SERVAUTH resource class with a UACC(NONE).
No access is given to the EZA, EZB, and IST resources of the SERVAUTH resource
class.
If the product CSSMTP is on the system, no access is given to EZB.CSSMTP of the
SERVAUTH resource class. EZB.CSSMTP.sysname.writername.JESnode will be
specified and made available to the CSSMTP started task and authenticated users that
require access to use CSSMTP for e-mail services.
Only authenticated users that require access are permitted access to the second level
of the resources in the SERVAUTH resource class. Examples are the network
(NETACCESS), port (PORTACCESS), stack (STACKACCESS), and FTP resources in
the SERVAUTH resource class.
The EZB.STACKACCESS. resource access authorizations restrict access to those
started tasks with valid requirements and users with valid FTP access requirements.
The EZB.FTP...ACCESS.HFS) resource access authorizations restrict access to FTP
users with specific written documentation showing a valid requirement exists to access
OMVS files and Directories.
The EZB.INITSTACK.sysname.tcpname resource access authorizations restrict access
to TCP/IP stack before policies have been installed to users authorized by the system
security plan.
The following commands are provided as a sample for implementing resource controls:

```text
RDEF SERVAUTH EZB.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ))
RDEF SERVAUTH EZB.CSSMTP.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) RDEF SERVAUTH EZB.CSSMTP.sysname.writername.JESnode UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ))
RDEF SERVAUTH EZB.FTP.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ))
RDEF SERVAUTH EZB.NETACCESS.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) RDEF SERVAUTH EZB.PORTACCESS.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) RDEF SERVAUTH EZB.STACKACCESS.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) RDEF SERVAUTH EZB.INITSTACK.**  UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) PE EZB.CSSMTP.sysname.writername.JESnode CL(SERVAUTH) ID(authusers) ACC(READ) PE EZB.FTP.** CL(SERVAUTH) ID(authusers) ACC(READ)
PE EZB.FTP.sysname.ftpstc.ACCESS.HFS CL(SERVAUTH) ID(ftpprofile) ACC(READ) PE EZB.NETACCESS.** CL(SERVAUTH) ID(authusers) ACC(READ)
PE EZB.PORTACCESS.** CL(SERVAUTH) ID(authusers) ACC(READ)
PE EZB.STACKACCESS.** CL(SERVAUTH) ID(authusers) ACC(READ)
PE EZB.STACKACCESS.sysname.TCPIP CL(SERVAUTH) ID(ftpprofile) ACC(READ)
PE EZB.INITSTACK.** CL (SERVAUTH) ID(authusers)  ACC(READ)
```

The following notes apply to these controls:
• EZB.STACKACCESS.sysname.TCPIP access READ should be limited to only
those started tasks that require access to the TCPIP Stack as well as any users
approved for FTP Access (inbound and/or outbound). FTP users should not have
access to the EZB.FTP.sysname.ftpstc.ACCESS.HFS resource unless specific
written justification documenting valid requirement for those FTP users to access
USS files and directories via FTP.
• To be effective in restricting access, the network (EZB.NETACCESS) resource
control requires configuration of the NETACCESS statement in the
PROFILE.TCPIP file.
• To be effective in restricting access, the port (EZB.PORTACCESS) resource
control requires configuration of a PORT or PORTRANGE statement in the
PROFILE.TCPIP file. These port definitions within PROFILE.TCPIP must be
defined to include SAF keyword and a valid name.
A list of possible SERVAUTH resources defined to the first two nodes is shown here:
(Note that additional resources may be developed with each new release of TCPIP.)

```text
EZA.DCAS.
EZB.BINDDVIPARANGE.
EZB.CIMPROV.
EZB.FRCAACCESS.
EZB.FTP.
EZB.INITSTACK.
EZB.IOCTL.
EZB.IPSECCMD.
EZB.MODDVIPA.
EZB.NETACCESS.
EZB.NETMGMT.
EZB.NETSTAT.
EZB.NSS.
EZB.NSSCERT.
EZB.OSM.
EZB.PAGENT.
EZB.PORTACCESS.
EZB.RPCBIND.
EZB.SOCKOPT.
EZB.SNMPAGENT.
EZB.STACKACCESS.
EZB.TN3270.
IST.NETMGMT.
```

## 1.180 RACF-TC-000050 The IBM RACF SERVAUTH resource class must be active for TCP/IP resources. (Manual)

Level: CAT II

Configure RACF SETROPTS to have the SERVAUTH resource class is active.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETR LIST will show the status of RACF Controls including a list
of ACTIVE classes.
The SERVAUTH Class is activated with the command SETR CLASSACT
(SERVAUTH).
Generic profiles and commands should also be enabled with the command SETR
GENERIC(SERVAUTH) GENCMD(SERVAUTH).

## 1.181 RACF-TC-000065 IBM z/OS started tasks for the Base TCP/IP component must be defined in accordance with security requirements. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for the ACID(s) assigned to the TCP/IP address space(s):
1. Named TCPIP or, in the case of multiple instances, prefixed with TCPIP.
2. Has the STC facility.
3. z/OS Unix attributes: UID(0), HOME directory '/', shell program /bin/sh.
Ensure the following items are in effect for the ACID assigned to the EZAZSSI started
task:
1. Named EZAZSSI.
2. Has the STC facility.
For example:
The following commands can be used to create the user accounts and assign the
privileges that are required for the TCP/IP address space and the EZAZSSI started
task:
1. Define a userid for the TCPIP Address space. A sample command is shown
here:
ADDUSER TCPIP NAME('STC, TCPIP') NOPASS DFLTGRP(STCTCPX)
OWNER(STCTCPX) OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
2. Define a matching entry in the STARTED Class. A sample command is shown
here:
RDEFINE STARTED TCPIP.** UACC(NONE) OWNER(ADMN) AUDIT(ALL(READ))
STDATA(USER(TCPIP) GROUP(STCTCPX) TRACE(YES))
3. Set up the RACF userid for the EZAZSSI Proc. A sample command to
accomplish this is shown here:
AU EZAZSSI NAME('STC, EZAZSSI') NOPASS OWNER(STCTCPX)
DFLTGRP(STCTCPX)
4. Define a matching entry in the STARTED class for the EZAZSSI proc. A sample
command to accomplish this is shown here:
RDEF STARTED EZAZSSI.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ))
STDATA(USER(EZAZSSI) GROUP(STCTCPX) TRACE(YES))

## 1.182 RACF-TC-000070 IBM z/OS data sets for the Base TCP/IP component must be properly protected. (Manual)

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

## 1.183 RACF-TC-000080 IBM z/OS Configuration files for the TCP/IP stack must be properly specified. (Manual)

Level: CAT II

Review the TCP/IP started task JCL to ensure the configuration file names are specified
on the appropriate DD statements and parameter option.
During initialization the TCP/IP stack uses fixed search sequences to locate the
PROFILE.TCPIP and TCPIP.DATA files. However, uncertainty is reduced and security
auditing is enhanced by explicitly specifying the locations of the files. In the TCP/IP
started task's JCL, Data Definition (DD) statements can be used to specify the locations
of the files. The PROFILE DD statement identifies the PROFILE.TCPIP file and the
SYSTCPD DD statement identifies the TCPIP.DATA file.
The location of the TCPIP.DATA file can also be specified by coding the
RESOLVER_CONFIG environment variable as a parameter of the ENVAR option in the
TCP/IP started task's JCL. In fact, the value of this variable is checked before the
SYSTCPD DD statement by some processes. However, not all processes (e.g., TN3270
Telnet Server) will access the variable to get the file location. Therefore specifying the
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

## 1.184 RACF-TC-000100 The IBM z/OS TCPIP.DATA configuration statement must contain the DOMAINORIGIN or DOMAIN specified for each TCP/IP defined. (Manual)

Level: CAT II

Configure the TCPIP.DATA file to include the DOMAINORIGIN/DOMAIN (the DOMAIN
statement is functionally equivalent to the DOMAINORIGIN statement).
Note:
If GLOBALTCPIPDATA is specified, any TCPIP.DATA statements contained in the
specified file or data set take precedence over any TCPIP.DATA statements found
using the appropriate environment's (native MVS or z/OS UNIX) search order.
If GLOBALTCPIPDATA is not specified, the appropriate environment's (Native MVS or
z/OS UNIX) search order is used to locate TCPIP.DATA.

## 1.185 RACF-TC-000110 IBM z/OS TCP/IP AT-TLS policy must be properly configured in Policy Agent. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for TCP/IP resources.
Develop AT-TLS policy. Install in the policy agent.
Ensure that the statements specify a FIPS 140-2 compliant value of the following
values.
ECDHE_ECDSA_AES_128_CBC_SHA256
ECDHE_ECDSA_AES_256_CBC_SHA384
ECDHE_RSA_AES_128_CBC_SHA256
ECDHE_RSA_AES_256_CBC_SHA384
TLS_RSA_WITH_3DES_EDE_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA256
TLS_RSA_WITH_AES_256_CBC_SHA
TLS_RSA_WITH_AES_256_CBC_SHA256

## 1.186 RACF-TN-000020 IBM z/OS SSL encryption options for the TN3270 Telnet Server must be specified properly for each statement that defines a SECUREPORT or within the TELNETGLOBALS. (Manual)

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

## 1.187 RACF-TN-000040 The IBM z/OS warning banner for the TN3270 Telnet server must contain the proper content of the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Review all USS tables referenced in BEGINVTAM USSTCP statements in the
PROFILE.TCPIP file. Ensure the MSG10 text specifies a logon banner in accordance
with DISA requirements. See required MSG10 content below:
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

## 1.188 RACF-TN-000050 IBM z/OS VTAM session setup controls for the TN3270 Telnet server must be properly specified. (Manual)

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

## 1.189 RACF-TN-000060 The IBM z/OS PROFILE.TCPIP configuration for the TN3270 Telnet server must have the INACTIVE statement properly specified. (Manual)

Level: CAT II

Configure the configuration statements in the PROFILE.Tn3270 to conform to the
specifications below:
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
The TELNETPARMS INACTIVE statement is coded either within the
TELNETGLOBALS OR within each TELNETPARMS statement block and specifies a
value between "1" and "900".

## 1.190 RACF-TS-000010 IBM Z/OS TSOAUTH resources must be restricted to authorized users. (Manual)

Level: CAT II

Configure the TSOAUTH resource class to control sensitive TSO/E commands.
(Note: The resource type, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource type, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.)
Below is listed the access requirements for TSOAUTH resources. Ensure the guidelines
for the resources and/or generic equivalent are followed.
The ACCT authorization is restricted to security personnel.
The CONSOLE authorization is restricted to authorized systems personnel (e.g.,
systems programming personnel, operations staff, etc.) and READ access may be
given to all user when SDSF in install at the ISSOs discretion.
The MOUNT authorization is restricted to DASD batch users only.
The OPER authorization is restricted to authorized systems personnel (e.g., systems
programming personnel, operations staff, etc.).
The PARMLIB authorization is restricted to only z/OS systems programming personnel
and READ access may be given to audit users.
The TESTAUTH authorization is restricted to only z/OS systems programming
personnel.

## 1.191 RACF-TS-000020 IBM RACF LOGONIDs must not be defined to SYS1.UADS for non-emergency use. (Manual)

Level: CAT I

Configure the SYS1.UADS entries to ensure LOGONIDs defined include only those
users required to support specific functions related to system recovery. Evaluate the
impact of accomplishing the change.

## 1.192 RACF-US-000010 The IBM z/OS UNIX SUPERUSER resources must be protected in accordance with guidelines. (Manual)

Level: CAT I

Configure all SUPERUSER resources for the UNIXPRIV resource class to be restricted
to appropriate system tasks and/or system programming personnel.
-The RACF rules for the SUPERUSER resource specify a default access of NONE.
-There are no RACF rules that allow access to the SUPERUSER resource.
-There is no RACF rule for CHOWN.UNRESTRICTED defined.
-The RACF rules for each of the SUPERUSER resources listed in the z/OS UNIX
System Services Planning, Establishing UNIX security, specify a default access of
NONE.
-The RACF rules for each of the SUPERUSER resources listed in the z/OS UNIX
System Services Planning, Establishing UNIX security, restrict access to appropriate
system tasks or systems programming personnel.
Sample Commands:

```text
RDEF UNIXPRIV SUPERUSER.** UACC(NONE) OWNER(ADMIN) DATA('REFERENCE ZUSS0023') AUDIT(ALL(READ))
/* do not permit any users/groups to this resource */
SR CLASS(UNIXPRIV) MASK(CHOWN.UNRESTRICTED)
/* delete if found */
PE SUPERUSER.FILESYS.** CL(UNIXPRIV) ID(<SYSPsmpl>)
```

## 1.193 RACF-US-000020 IBM z/OS BPX resource(s) must be protected in accordance with security requirements. (Manual)

Level: CAT II

There are a number of resources available under z/OS UNIX that must be secured in
order to preserve system integrity while allowing effective application and user access.
All of these resources might not be used in every configuration, but several of them
have critical impacts.
The default access for each of these resources must be no access. A generic resource
(e.g., BPX.**) must also be set to a default access of none to cover future additions.
Because they convey especially powerful privileges, the settings for BPX.DAEMON,
BPX.SAFFASTPATH, BPX.SERVER, and BPX.SUPERUSER require special attention.
Access to BPX.DAEMON must be restricted to the z/OS UNIX kernel userid, z/OS UNIX
daemons (e.g., inetd, syslogd, ftpd), and other system software daemons (e.g., web
servers).
As noted above, the BPX.SAFFASTPATH definition can cause successful security
checks not to be audited. Because auditing of all accesses is required for some system
files, BPX.SAFFASTPATH must not be used.
Access to BPX.SERVER must be restricted to system software processes that act as
servers under z/OS UNIX (e.g., web servers).
Access to BPX.SUPERUSER must be restricted to Security Administrators and
individual systems programming personnel. It is not appropriate for all systems
programming personnel, only for those with responsibilities for components or products
that use z/OS UNIX and that require superuser capability for maintenance.
-The RACF rules for the BPX.** resource specify a default access of NONE.
-There are no RACF user access to the BPX.** resource.
-There is no RACF rule for BPX.SAFFASTPATH defined.
-The RACF rules for each of the BPX resources specify a UACC value of NONE.
-The RACF rules for each of the BPX resources restrict access to appropriate system
tasks or systems programming personnel as specified.
The following list of sample commands is provided to implement this requirement:

```text
rdef facility bpx.** UACC(none) owner(admin) audit(all(read)) - data('see zuss0021')
rdef facility bpx.daemon UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.daemon cl(facility id(<authorized_users>)
rdef facility bpx.debug UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.debug cl(facility id(<authorized_users>)
rdef facility bpx.fileattr.apf UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.fileattr.apf cl(facility id(<authorized_users>)
rdef facility bpx.fileattr.progctl UACC(none) owner(admin) - audit(all(read)) data('see zuss0021')
pe bpx.fileattr.progctl cl(facility id(<authorized_users>)
rdef facility bpx.jobname UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.jobname cl(facility id(<authorized_users>)
rdef facility bpx.server UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.server cl(facility id(<authorized_users>)
rdef facility bpx.smf UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.smf cl(facility id(<authorized_users>)
rdef facility bpx.stor.swap UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.stor.swap cl(facility id(<authorized_users>)
rdef facility bpx.superuser UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.superuser cl(facility id(<authorized_users>)
rdef facility bpx.wlmserver UACC(none) owner(admin) -
audit(all(read)) data('see zuss0021')
pe bpx.wlmserver cl(facility id(<authorized_users>)
```

## 1.194 RACF-US-000030 IBM z/OS UNIX MVS HFS directories with other write permission bit set must be properly defined. (Manual)

Level: CAT II

Configure directory permissions as follows:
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

## 1.195 RACF-US-000050 IBM z/OS UNIX security parameters in etc/profile must be properly specified. (Manual)

Level: CAT II

Configure the etc/profile to specify the UMASK command is executed with a value of
077, the LOGNAME variable is marked read-only for the /etc/profile file, and exceptions
are documented with the ISSO.

## 1.196 RACF-US-000060 IBM z/OS UNIX security parameters in /etc/rc must be properly specified. (Manual)

Level: CAT II

Review the settings in the /etc/rc. The /etc/rcfile is the system initialization shell script.
When z/OS UNIX kernel services start, /etc/rc is executed to set file permissions and
ownership for dynamic system files and to perform other system startup functions such
as starting daemons. There can be many commands in /etc/rc. There are two specific
guidelines that must be followed:
Verify that the CHMOD or CHAUDIT command does not result in less restrictive
security than what is specified in the table below.
Immediately prior to each command that starts a daemon, the _BPX_JOBNAME
variable must be set to match the daemon's name (e.g., inetd, syslogd). The use of
_BPX_USERID is at the site's discretion, but is recommended.
Directory Permission Bits User Audit Bits Function
/ [root] 755 faf Root level of all file systems. Holds critical mount points.
/bin 1755 fff Shell scripts and executables for basic functions
/dev 1755 fff Character-special files used when logging into the OMVS shell and during
C language program compilation. Files are created during system IPL and on a per-
demand basis.
/etc 1755 faf Configuration programs and files (usually with locally customized data)
used by z/OS UNIX and other product initialization processes
/lib 1755 fff System libraries including dynamic link libraries and files for static linking
/samples 1755 fff Sample configuration and other files
/tmp 1777 fff Temporary data used by daemons, servers, and users. Note: /tmp must
have the sticky bit on to restrict file renames and deletions.
/u 1755 fff Mount point for user home directories and optionally for third-party software
and other local site files
/usr 1755 fff Shell scripts, executables, help (man) files and other data. Contains sub-
directories (e.g., lpp) and mount points used by program products that may be in
separate file systems.
/var 1775 fff Dynamic data used internally by products and by elements and features of
z/OS UNIX.

## 1.197 RACF-US-000070 IBM z/OS UNIX resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

SURROGAT class BPX resources are used in conjunction with server applications that
are performing tasks on behalf of client users that may not supply an authenticator to
the server. This can be the case when clients are otherwise validated or when the
requested service is performed from userids representing groups.
Configure the default access for each BPX.SRV.userid resource must be no access.
Access can be permitted only to system software processes that act as servers under
z/OS UNIX (e.g., web servers) and users whose access and approval are identified in
the Site Security Plan.
A sample is provided here:
RDEF SURROGAT BPX.SRV.user UACC(NONE) OWNER(ADMIN)
AUDIT(ALL(READ))
-RACF rules for all BPX.SRV.user SURROGAT resources must restrict access to
system software processes (e.g., web servers) that act as servers under z/OS UNIX.
RDEF SURROGAT BPX.SRV.user UACC(NONE) OWNER(ADMIN)
AUDIT(ALL(READ))
PE BPX.SRV.user CL(SURROGAT) ID()

## 1.198 RACF-US-000080 IBM z/OS UNIX MVS data sets or HFS objects must be properly protected. (Manual)

Level: CAT II

Review the access authorizations defined in the ACP for the MVS data sets that contain
operating system components and for the MVS data sets that contain HFS file systems
and ensure that they conform to the specifications below Review the UNIX permission
bits on the HFS directories and files and ensure that they conform to the specifications
below:
Define ESM data set rules for the data sets referenced in the ROOT and the MOUNT
statements in BPXPRMxx to restrict update access to the z/OS UNIX kernel (i.e., OMVS
or OMVSKERN).
Define ESM data set rules for the data set referenced in the ROOT and the MOUNT
statements in BPXPRMxx to restrict update and/or allocate access to systems
programming personnel.

## 1.199 RACF-US-000090 IBM z/OS UNIX MVS data sets WITH z/OS UNIX COMPONENTS must be properly protected. (Manual)

Level: CAT II

Define ESM data set rules for each of the data sets listed in the table below restrict
UPDATE and ALLOCATE access to systems programming personnel.
The data sets designated as distribution data sets should have all access restricted to
systems programming personnel. TSO/E users who also use z/OS UNIX should have
read access to the SYS1.SBPX* data sets. Read access for all users to the remaining
target data sets is at the site's discretion. All other access must be restricted to systems
programming personnel.

```text
MVS DATA SETS WITH z/OS UNIX COMPONENTS
DATA SET NAME/MASK MAINTENANCE TYPE FUNCTION
SYS1.ABPX* Distribution IBM z/OS UNIX ISPF panels, messages, tables, clists SYS1.AFOM* Distribution IBM z/OS UNIX Application Services
SYS1.BPA.ABPA* Distribution IBM z/OS UNIX Connection Scaling Process Mgr. SYS1.CMX.ACMX* Distribution IBM z/OS UNIX Connection Scaling Connection Mgr. SYS1.SBPX* Target IBM z/OS UNIX ISPF panels, messages, tables, clists SYS1.SFOM* Target IBM z/OS UNIX Application Services
SYS1.CMX.SCMX* Target IBM z/OS UNIX Connection Scaling Connection Mgr.
```

## 1.200 RACF-US-000100 IBM z/OS UNIX HFS permission bits and audit bits for each directory must be properly protected. (Manual)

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

## 1.201 RACF-US-000110 IBM z/OS UNIX SYSTEM FILE SECURITY SETTINGS must be properly protected or specified. (Manual)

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
/etc/tablename 740 faf List of z/OS userids and group names with corresponding alias names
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

## 1.202 RACF-US-000120 IBM z/OS UNIX MVS data sets used as step libraries in /etc/steplib must be properly protected. (Manual)

Level: CAT II

Configure WRITE or greater access to libraries residing in the /etc/steplib to be limited
to system programmers only.

## 1.203 RACF-US-000130 The IBM RACF classes required to properly secure the z/OS UNIX environment must be ACTIVE. (Manual)

Level: CAT II

Define the ACTIVE CLASS Parameter in SETROPTS to include the FACILITY,
SURROGAT and UNIXPRIV resource classes.
EXAMPLES:
SETR CLASSACT(FACILITY SURROGAT UNIXPRIV)
SETR GENERIC(FACILITY SURROGAT UNIXPRIV)
SETR GENCMD(FACILITY SURROGAT UNIXPRIV)
SETR RACL(FACILITY SURROGAT UNIXPRIV)

## 1.204 RACF-US-000140 IBM z/OS UNIX OMVS parameters in PARMLIB must be properly specified. (Manual)

Level: CAT II

Configure the settings in PARMLIB and /etc for z/OS UNIX security parameters with
values that conform to the specifications below:
The parameter is specified as OMVS=xx or OMVS=(xx,xx,...) in the IEASYSxx member.
Note: If the OMVS statement is not specified, OMVS=DEFAULT is used. In minimum
mode there is no access to permanent file systems or to the shell, and IBM's
Communication Server TCP/IP will not run.

## 1.205 RACF-US-000150 IBM z/OS UNIX BPXPRMxx security parameters in PARMLIB must be properly specified. (Manual)

Level: CAT II

Define the settings in PARMLIB member BPXPRMxx for z/OS UNIX security
parameters values to conform to the specifications below:

```text
Parameter Keyword Value
SUPERUSER BPXROOT
TTYGROUP TTY
STEPLIBLIST /etc/steplib
USERIDALIASTABLE Will not be specified.
ROOT SETUID will be specified
MOUNT NOSETUIDSETUID (for Vendor-provided files)SECURITY
STARTUP_PROC OMVS
```

## 1.206 RACF-US-000160 IBM z/OS default profiles must be defined in the corresponding FACILITY Class Profile for classified systems. (Manual)

Level: CAT II

If system is classified a userid should not be defined in the application data field of the
FACILITY report.
The sample commands below show the required security parameters required for the
default user:

```text
AU OEDFLTU DFLTGRP(OEDFLTG) NAME('OE DEFAULT USER') NOPASS -
OMVS(UID(99999) HOME('/u/oeflt') PROGRAM('/bin/echo')) -
DATA('DEFAULT OMVSUSERID ADDED WITH SOER5')
RDEF FACILITY BPX. UNIQUE.USER APPLDATA() -
DATA('ADDED TO SUPPORT THE DEFAULT USER') UACC(NONE) OWNER(ADMIN)
SETR RACLIST(FACILITY) REFRESH
```

## 1.207 RACF-US-000170 IBM z/OS UNIX HFS MapName files security parameters must be properly specified. (Manual)

Level: CAT II

Review the settings in /etc/auto.master and /etc/mapname for z/OS UNIX security
parameters and configure the values to conform to the specifications below.
The /etc/auto.master HFS file (and the use of Automount) is optional.
The setuid parameter and the security parameter have a significant security impact. For
this reason these parameters must be explicitly specified and not be allowed to default.
Each MapName file will specify the "setuid NO" and "security YES statements for each
automounted directory.
If there is a deviation from the required values, documentation must exist for the
deviation.
Security NO disables security checking for file access. Security NO is only allowed on
test and development domains.
Setuid YES allows a user to run under a different UID/GID identity. Justification
documentation is required to validate the use of setuid YES.

## 1.208 RACF-US-000180 IBM z/OS UNIX security parameters for restricted network service(s) in /etc/inetd.conf must be properly specified. (Manual)

Level: CAT II

Review the settings in the /etc/inetd.conf file determine if every entry in the file
represents a service that is actually in use. Services that are not in use must be
disabled to reduce potential security exposures.
The following services must be disabled in /etc/inetd.conf unless justified and
documented with the ISSO:

```text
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
```

The /etc/inetd.conf file is used by the INETD daemon. It specifies how INETD is to
handle service requests on network sockets. Specifically, there is one entry in inetd.conf
for each service. Each service entry specifies several parameters. The login_name
parameter is of special interest. It specifies the userid under which the forked daemon is
to execute. This userid is defined to the ACP and it may require a UID(0) (i.e.,
superuser authority) value.

## 1.209 RACF-US-000190 IBM z/OS UID(0) must be properly assigned. (Manual)

Level: CAT I

Assign UID(0) as specified below:
UID(0) is assigned only to system tasks such as the z/OS UNIX kernel (i.e., OMVS),
z/OS UNIX daemons (e.g., inetd, syslogd, ftpd), and other system software daemons.
UID(0) is assigned to security administrators who create or maintain user account
definitions; and to systems programming accounts dedicated to maintenance (e.g.,
SMP/E) of HFS-based components.
NOTE: The assignment of UID(0) confers full time superuser privileges, this is not
appropriate for personal user accounts. Access to the BPX.SUPERUSER resource is
used to allow personal user accounts to gain short-term access to superuser privileges.

## 1.210 RACF-US-000200 IBM z/OS UNIX groups must be defined with a unique GID. (Manual)

Level: CAT II

Define each UNIX group with a unique GID.
Define the OMVSGRP group and/or the STCOMVS group to the security database with
a unique GID in the range of 1-99.
OMVSGRP is the name suggested by IBM for all the required userids. STCOMVS is the
standard name used at some sites for the userids that are associated with z/OS UNIX
started tasks and daemons. These groups can be combined at the site's discretion.

## 1.211 RACF-US-000220 The IBM z/OS user account for the UNIX kernel (OMVS) must be properly defined to the security database. (Manual)

Level: CAT II

Define OMVS userid to the ESM as specified below:
No access to interactive on-line facilities (e.g., TSO, CICS, etc.)
Default group specified as OMVSGRP or STCOMVS
UID(0)
HOME directory specified as "/"
Shell program specified as "/bin/sh"

## 1.212 RACF-US-000230 The IBM z/OS user account for the z/OS UNIX SUPERUSER userid must be properly defined. (Manual)

Level: CAT II

Define the user ID identified in the BPXPRM00 SUPERUSER parameter as specified
below:
-No access to interactive on-line facilities (e.g., TSO, CICS, etc.)
-Default group specified as OMVSGRP or STCOMVS
-UID(0)
-HOME directory specified as "/"
-Shell program specified as "/bin/sh"

## 1.213 RACF-US-000240 The IBM z/OS user account for the UNIX (RMFGAT) must be properly defined. (Manual)

Level: CAT II

Define the RMFGAT user account as specified below:
Default group specified as OMVSGRP or STCOMVS
A unique, non-zero UID
HOME directory specified as "/"
Shell program specified as "/bin/sh"

## 1.214 RACF-US-000250 IBM z/OS UNIX user accounts must be properly defined. (Manual)

Level: CAT II

Define users of z/OS UNIX (i.e., users with an OMVS profile defined) as follows:
-A unique UID number (except for UID(0) users).
-A unique HOME directory (UID(0), other system task accounts, and tasks approved by
the ISSM are excluded from this rule).
-Shell program specified as "/bin/sh", "/bin/tcsh", "/bin/echo", or "/bin/false".
NOTE: The shell program must have one of the specified values. The HOME directory
must have a value (i.e., not be allowed to default; this does not include tasks that are
excluded from above).

## 1.215 RACF-US-000260 IBM z/OS attributes of UNIX user accounts used for account modeling must be defined in accordance with security requirements. (Manual)

Level: CAT II

Use of the OMVS default UID will not be allowed on any Classified system. This is not
an issue when using BPX.UNIQUE.USER.
Define user id used for OMVS account modeling with a non-0 UID, a nonwritable home
directory, such as "" root, and a nonexecutable, but existing, binary file, "/bin/false" or
"/bin/echo."

## 1.216 RACF-UT-000010 The IBM z/OS startup user account for the z/OS UNIX Telnet Server must be properly defined. (Manual)

Level: CAT II

The user account used at the startup of otelnetd is specified in the inetd configuration
file. This account is used to perform the identification and authentication of the user
requesting the session. Because the account is only used until user authentication is
completed, there is no need for a unique account for this function. The z/OS UNIX
kernel account can be used.

## 1.217 RACF-UT-000020 IBM z/OS HFS objects for the z/OS UNIX Telnet Server must be properly protected. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
will review the UNIX permission bits and user audit bits on the HFS directories and files
for the z/OS UNIX Telnet Server. Ensure they conform to the specifications below:
z/OS UNIX TELNET Server HFS Object Security Settings
File Permission Bits User Audit Bits
/usr/sbin/otelnetd 1740 fff
/etc/banner 0744 faf
NOTE:
The /usr/sbin/otelnetd object is a symbolic link to /usr/lpp/tcpip/sbin/otelnetd. The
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

## 1.218 RACF-UT-000030 The IBM z/OS UNIX Telnet Server etc/banner file must have the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Configure the /etc/otelnet/banner file and ensure the text specifies a logon banner in
accordance with DISA requirements.
Alternately, the /etc/banner file may be used in accordance with DISA requirements
below.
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

## 1.219 RACF-UT-000040 IBM z/OS UNIX Telnet server Startup parameters must be properly specified. (Manual)

Level: CAT II

Configure the startup parameters in the inetd.conf file for otelnetd to conform to the
specifications below.
The otelnetd startup command includes the options -D login and -c 900, where:
-D login indicates that messages should be written to the syslogd facility for login and
logout activity.
-c 900 indicates that the Telnet session should be terminated after "15" minutes of
inactivity.
NOTE: "900" is the maximum value; any value between "1" and "900" is acceptable.

## 1.220 RACF-UT-000050 The IBM z/OS UNIX Telnet server warning banner must be properly specified. (Manual)

Level: CAT II

Configure the startup parameters in the inetd.conf file for otelnetd to exclude option -h.
Note: -h indicates that the logon banner should not be displayed.

## 1.221 RACF-VT-000010 IBM z/OS System datasets used to support the VTAM network must be properly secured. (Manual)

Level: CAT II

Configure RACF data set rules for all VTAM system data sets restrict access to only
network systems programming staff. These data sets include libraries containing VTAM
load modules and exit routines, and VTAM start options and definition statements.
Auditors may have READ access as documented by and approved by the ISSM.
The following sample RACF commands show proper definitions/permissions for VTAM
datasets:

```text
AD 'SYS1.VTAM*.**' UACC(NONE) OWNER(SYS1) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS1.VTAM.**' ID(<syspsmpl>) ACC(A)
AD 'SYS1.VTAMLIB.**' UACC(NONE) OWNER(SYS1) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM APF DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS1.VTAMLIB.**' ID(<syspsmpl>) ACC(A)
AD 'SYS1.VTAM.SISTCLIB.**' UACC(NONE) OWNER(SYS1) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM APF DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS1.VTAM.SISTCLIB.**' ID(<syspsmpl>) ACC(A)
AD 'SYS3.VTAM.**' UACC(NONE) OWNER(SYS3) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('VTAM CUSTOMIZED DS: REF SRR PDI ZVTM0018')
PE 'SYS3.VTAM.**' ID(<syspsmpl>) ACC(A)
AD 'SYS3.VTAMLIB.**' UACC(NONE) OWNER(SYS3) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM APF DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS3.VTAMLIB.**' ID(<syspsmpl>) ACC(A)
SETR GENERIC(DATASET) REFRESH
```

## 1.222 RACF-VT-000020 IBM z/OS VTAM USSTAB definitions must not be used for unsecured terminals. (Manual)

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

## 1.223 RACF-ZO-000010 zOSMF resource class(es) must be active in accordance with security requirements. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
The RACF Command SETRopts LIST will show the status of RACF Controls including a
list of ACTIVE classes.
The above Classes are activated with the command:
SETRopts CLASSACT(EJBROLE, LOGSTRM, SERVER, TSOPROC, ZMFAPLA, and
ZMFCLOUD).

## 1.224 RACF-ZO-000020 zOSMF resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Review the requirements for security setup requirements for the Security Configuration
Assistant service and the Security Configuration Assistant service in the zOSMF
Configuration Guide.
Configure access for resources in accordance with the site security plan.
