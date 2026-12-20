# Remediation steps - CIS IBM z OS ACF2 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ACF2-CE-000010 IBM z/OS Certificate Name Filtering must be implemented with appropriate authorization and documentation. (Manual)

Level: CAT II

Define any Certificate Name Filtering rules when required with documentation and
approval by the ISSM.

## 1.2 ACF2-CE-000020 IBM z/OS must not use Expired Digital Certificates. (Manual)

Level: CAT II

If the certificate is a user or device certificate with a status of trust, follow procedures to
obtain a new certificate or re-key certificate. If it is an expired CA certificate remove it.

## 1.3 ACF2-CE-000030 All IBM z/OS digital certificates in use must have a valid path to a trusted Certification authority. (Manual)

Level: CAT II

Remove or replace certificates where the issuer's distinguished name does not lead to a
DOD PKI Root Certification Authority, External Root Certification Authority (ECA), or an
approved External Partner PKI's Root CA.

## 1.4 ACF2-ES-000010 CA-ACF2 OPTS GSO record must be set to ABORT mode. (Manual)

Level: CAT I

Configure the GSO Option for "MODE" to equal "ABORT".

## 1.5 ACF2-ES-000020 The number of ACF2 users granted the special privilege PPGM must be justified. (Manual)

Level: CAT II

Ensure that access to the special privilege PPGM is kept to a minimum and limited to
systems programmer and operations personnel.

## 1.6 ACF2-ES-000030 The number of ACF2 users granted the special privilege OPERATOR must be kept to a strictly controlled minimum. (Manual)

Level: CAT III

Ensure that access to the special privilege "OPERATOR" is kept to a minimum and
limited to systems programmer, security manager and operations personnel.

## 1.7 ACF2-ES-000040 The number of ACF2 users granted the special privilege CONSOLE must be justified. (Manual)

Level: CAT III

Define the CONSOLE attribute with minimum access and it is controlled and
documented.
Documentation providing justification for access is maintained and filed with the ISSO
and that unjustified access is removed.

## 1.8 ACF2-ES-000050 The number of ACF2 users granted the special privilege ALLCMDS must be justified. (Manual)

Level: CAT II

Ensure that access to the special privilege ALLCMDS is kept to a minimum and is
controlled and documented.
Documentation providing justification for access is maintained and filed with the ISSO.
Remove any unjustified access.

## 1.9 ACF2-ES-000060 IBM z/OS system commands must be properly protected. (Manual)

Level: CAT II

Configure z/OS Sensitive System Commands to be defined to the OPERCMDS
resource class. Only limited number of authorized people are able to issue these
commands. All access is logged.
Configure the MVS resource to be defined to the OPERCMDS class with a default
access of PREVENT, all access is logged, and access is restricted to the appropriate
personnel (e.g., operations staff, systems programming personnel, general users).
Note: Ensure access to z/OS system commands defined in the MVS commands, RACF
access authorities, and resource names, in the IBM z/OS MVS System Commands, is
restricted to the appropriate personnel (e.g., operations staff, systems programming
personnel, general users).
Example for ACF2:
$KEY(MVS) TYPE(OPR)
ACTIVATE.- UID(sysprgmr) LOG
ACTIVATE.- UID(*) PREVENT
SET R(OPR)
COMPILE 'ACF2.MVA.OPR(MVS)' STORE
F ACF2,REBUILD(OPR)

## 1.10 ACF2-ES-000070 IBM z/OS Sensitive Utility Controls must be properly defined and protected. (Manual)

Level: CAT II

Refer to the Site Security plan for Sensitive Programs/Utilities for lists the resources,
access requirements, and logging requirements for Sensitive Utilities.
Configure ACF2 resources to be defined with a default access of PREVENT.
Configure ACF2 resource access authorizations to restrict access to the appropriate
personnel.
Configure ACF2 resource logging to be correctly specified.
The following commands are provided as a sample for implementing resource controls:
$KEY(AHLGTF) TYPE(PGM)
UID(stcg) LOG
UID(*) PREVENT
F ACF2,REBUILD(PGM)

## 1.11 ACF2-ES-000080 CA-ACF2 NJE GSO record value must indicate validation options that apply to jobs submitted through a network job entry subsystem (JES2, JES3, RSCS). (Manual)

Level: CAT II

Configure ACF2 validation options that apply to jobs submitted through a network job
entry subsystem (JES2, JES3, RSCS) as follows:
DFTLID()
INHERIT
NODEMASK(-)
ENCRYPT
VALIN(YES)
NOVALOUT
NOTE: For NJE nodes that are incompatible with the XDES algorithm, discrete NJE
records will be created with NOENCRYPT.
NOTE: Local changes will be justified in writing with supporting documentation.

## 1.12 ACF2-ES-000090 CA-ACF2 must protect Memory and privileged program dumps in accordance with proper security requirements. (Manual)

Level: CAT II

Memory and privileged program dump resources are provided via resources in the
FACILITY resource class. Ensure that the following are properly specified in the ACP.
(Note: The resource type, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource type, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.)
Below is listed the access requirements for memory and privileged program dump
resources. Ensure the guidelines for the resource type, resources, and/or generic
equivalent are followed. When protecting the facilities for dumps lists via the FACILITY
resource class, ensure that the following items are in effect:
IEAABD.
IEAABD.DMPAUTH.
IEAABD.DMPAKEY.
The ACF2 resources are defined with a default access of PREVENT.
Ensure that no access is given to IEAABD. resource.
Example:
$KEY(IEAABD) TYPE(FAC)
• UID(*) PREVENT
IEAABD.DMPAUTH. READ access is limited to authorized users that have a valid job
duties requirement for access. UPDATE access will be restricted to system
programming personnel and access will be logged.
Example:
$KEY(IEAABD) TYPE(FAC)
DMPAUTH.- UID(sysprgmr) SERVICE(UPDATE) LOG
DMPAUTH.- UID(authusers) SERVICE(READ)
DMPAUTH.- UID(*) PREVENT
IEAABD.DMPAKEY. access will be restricted to system programming personnel and
access will be logged.
Example:
$KEY(IEAABD) TYPE(FAC)
DMPAKEY.- UID(sysprgmr) LOG
DMPAKEY.- UID(*) PREVENT

## 1.13 ACF2-ES-000100 CA-ACF2 must properly define users that have access to the CONSOLE resource in the TSOAUTH resource class. (Manual)

Level: CAT II

Configuration should ensure that all users that have access to the CONSOLE resource
in the TSOAUTH resource class are properly defined.
Ensure the CONSOLE resource is not defined to the TSOAUTH resource class.
Example:
$KEY(CONSOLE) TYPE(TSO)
• UID(*) PREVENT
At the discretion of the ISSO, users may be allowed to issue z/OS system commands
from a TSO session. With this in mind, ensure the following items are in effect for users
granted the CONSOLE resource in the TSOAUTH resource class or users assigned the
CONSOLE attribute:
Logonids are restricted to the INFO level on the AUTH field specified in the
OPERPARM segment of the user profile record.
Logonids are restricted to READ access to the MVS.MCSOPER.userid resource
defined in the OPERCMDS resource class (i.e., resource rules for TYPE(OPR)).
Example:
$KEY(MVS) TYPE(OPR)
MCSOPER.logonid UID(sysprgmr) SERVICE(READ) ALLOW
COMPILE ' ACF2.MVA.OPR(MVS)' STORE
F ACF2,REBUILD(OPR)

## 1.14 ACF2-ES-000120 CA-ACF2 must limit access to SYSTEM DUMP data sets to appropriate authorized users. (Manual)

Level: CAT II

Configure data set rules for access to SYSTEM DUMP data set(s) to be limited to
system programmers only, unless a letter justifying access is filed with the ISSO in the
site security plan.
Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes required to restrict access to these data sets.

## 1.15 ACF2-ES-000130 CA-ACF2 must limit access to SYS(x).TRACE to system programmers only. (Manual)

Level: CAT II

Configure the ESM access to SYS1.TRACE to be limited to system programmers or
started tasks that perform GTF processing.
Other user access can be granted as documented and approved by the ISSM.

## 1.16 ACF2-ES-000140 CA-ACF2 allocate access to system user catalogs must be properly protected. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect USER CATALOGS.
Configure ACF2 rules for allocate access to USER CATALOGS, limited to system
programmers only, and all allocate access is logged.
Configure ACF2 rules for the USER CATALOGS to allow any Products or procedures
system programmer access for system-level maintenance that meets the following
specific case:
• The batch job or procedure must be documented in the SITE Security Plan.
• Reside in a data set that is restricted to systems programmers' access only.
Note: If the USER CATALOGS contain SMS managed data sets READ access is
sufficient to allow user operations. If the USER CATALOGS do not contain SMS
managed datasets WRITE access is required for user operation.

## 1.17 ACF2-ES-000150 ACF2 Classes required to properly security the z/OS UNIX environment must be ACTIVE. (Manual)

Level: CAT II

Define the CLASMAP DEFINITIONS to include entries for the FACILITY, SURROGAT,
and UNIXPRIV resource classes.
NOTE: TYPE CODES values should be unique for each resource. The default TYPE
CODE values should be FAC, SUR, and UNI.
Example:
TSO ACF
SHOW CLASMAP
ACF
SET CONTROL(GSO)
INSERT CLASMAP.FACILITY RESOURCE(FACILITY) RSRCTYPE(FAC) ENTITYTLN
(39)

## 1.18 ACF2-ES-000160 Access to IBM z/OS special privilege TAPE-LBL or TAPE-BLP must be limited and/or justified. (Manual)

Level: CAT II

The ISSO will ensure Logonids with the TAPE-LBL or TAPE-BLP are kept to a minimum
and are controlled and documented.
Review all LOGONIDs with these attributes.
Tape label bypass (BLP) privileges will be restricted at the user level. Specify one of the
following two logonid privileges to grant a user access to BLP processing:
User LID Record:
TAPE-LBL
TAPE-BLP
It is possible to grant selected programs to bypass tape label processing regardless of
the BLP related privilege of the logonid executing the program. This capability will not
be used due to the requirement that accounting of BLP processing be done at the user
level. Do not utilize the GSO BLPPGM record.

## 1.19 ACF2-ES-000170 CA-ACF2 must limit access to System page data sets (i.e., PLPA, COMMON, and LOCALx) to system programmers. (Manual)

Level: CAT II

Configure the ESM data set rules for system page data sets (PLPA, COMMON, and
LOCAL) to restrict access to only systems programming personnel.
Auditors may be allowed READ Access as approved by the ISSM.

## 1.20 ACF2-ES-000180 IBM z/OS must protect dynamic lists in accordance with proper security requirements. (Manual)

Level: CAT I

Configure the Dynamic List resources to be defined to the IBMFAC resource class and
protected. Only system programmers and a limited number of authorized users and
Approved authorized Started Tasks are able to issue these commands. All access is
logged.
Note: The resource class, resources, and/or resource prefixes identified below are
examples of a possible installation. The resource class, actual resources, and/or
prefixes are determined when the product is actually installed on a system through the
product's installation guide and can be site specific.
The required CSV-prefixed Facility Class resources are listed below. These resources
and/or generic equivalents should be defined and permitted as required with only z/OS
systems programmers and logging enabled. Minimum required list of CSV-prefixed
resources:
CSVAPF.-
CSVAPF.MVS.SETPROG.FORMAT.DYNAMIC
CSVAPF.MVS.SETPROG.FORMAT.STATIC
CSVDYLPA.-
CSVDYLPA.ADD.-
CSVDYLPA.DELETE.-
CSVDYNEX.-
CSVDYNEX.LIST
CSVDYNL.-
CSVDYNL.UPDATE.LNKLST
CSVLLA.-
Limit authority to those resources to z/OS systems programmers. Restrict to the
absolute minimum number of personnel with LOG and SERVICE(UPDATE) access.
Sample commands are shown here to accomplish one set of resources:
$KEY(CSVAPF) TYPE(FAC)
MVS.SETPROG.- UID(sysprgmr) LOG
MVS.SETPROG.FORMAT.DYNAMIC.- UID(sysprgmr) LOG
MVS.SETPROG.FORMAT.STATIC.- UID(sysprgmr) LOG
MVS.SETPROG.FORMAT.- UID(sysprgmr) LOG
MVS.SETPROG.FORMAT.- UID(*) PREVENT
• UID(sysprgmr) LOG
• UID(*) PREVENT
SET R(FAC)
COMPILE 'ACF2.xxxx.FAC(CSVAPF)' STORE
F ACF2,REBUILD(FAC)
The CSVDYLPA.ADD resource can be permitted to BMC Mainview, CA 1, and CA
Common Services STC logonids with LOG and SERVICE(UPDATE) access.
The CSVDYLPA.DELETE resource can be permitted to CA 1 and CA Common
Services STC logonids with LOG and SERVICE(UPDATE) access.
Sample commands are shown here to accomplish one set of resources:
$KEY(CSVDYLPA) TYPE(FAC)
ADD.- UID(sysprgmr) LOG SERVICE(UPDATE)
ADD.- UID(BMC Mainview STC) LOG SERVICE(UPDATE)
ADD.- UID(CA 1 STC) LOG SERVICE(UPDATE)
ADD.- UID(CCS STC) LOG SERVICE(UPDATE)
DELETE.- UID(sysprgmr) LOG SERVICE(UPDATE)
DELETE.- UID(CA 1 STC) LOG SERVICE(UPDATE)
DELETE.- UID(CCS STC) LOG SERVICE(UPDATE)
• UID(sysprgmr) LOG
• UID(*) PREVENT
SET R(FAC)
COMPILE 'ACF2.xxxx.FAC(CSVDYLPA)' STORE
F ACF2,REBUILD(FAC)
The CSVDYNEX.LIST resource and/or generic equivalent will be defined with LOG and
SERVICE(UPDATE) access restricted to system programming personnel.
The CSVDYNEX.LIST resource and/or generic equivalent will be defined with
SERVICE(READ) access with ALLOW restricted to auditors.
Sample commands are shown here to accomplish this:
$KEY(CSVDYNEX) TYPE(FAC)
LIST.- UID(sysprgmr) LOG
LIST.- UID(auditor) SERVICE(READ) ALLOW
• UID(sysprgmr) LOG
• UID(*) PREVENT
SET R(FAC)
COMPILE 'ACF2.xxxx.FAC(CSVDYNEX)' STORE
F ACF2,REBUILD(FAC)
The CSVLLA resource can be permitted to CICS and CONTROL-O STC logonids with
LOG and SERVICE(UPDATE) access.
Sample commands are shown here to accomplish one set of resources:
$KEY(CSVLLA) TYPE(FAC)
• UID(sysprgmr) LOG
• UID(CICS STC logonids) LOG SERVICE(UPDATE)
• UID(CONTROL-O STC logonid) LOG SERVICE(UPDATE)
• UID(*) PREVENT
SET R(FAC)
COMPILE 'ACF2.xxxx.FAC(CSVLLA)' STORE
F ACF2,REBUILD(FAC)

## 1.21 ACF2-ES-000190 IBM z/OS Libraries included in the system REXXLIB concatenation must be properly protected. (Manual)

Level: CAT I

Evaluate the impact of correcting the deficiency. Develop a plan of action and
implement the changes required to protect APF Authorized Libraries.
Configure ESM data set rules to limit WRITE or greater access to libraries included in
the system REXXLIB concatenation to system programmers only.
Configure ESM data set rules allow READ access to only appropriate Started Tasks
and Auditors.
Configure ESM data set rules to log UPDATE and/or ALTER access (i.e., successes
and failures).

## 1.22 ACF2-ES-000200 CA-ACF2 must limit Write or greater access to SYS1.UADS To system programmers only and read and update access must be limited to system programmer personnel and/or security personnel. (Manual)

Level: CAT I

Evaluate the impact of correcting any deficiency. Develop a plan of action and
implement the changes as required to protect SYS1.UADS.
SYS1.UADS WRITE or Greater authority is limited to the systems programming staff.
READ and/or WRITE access should be limited to the security staff.
READ access is limited to Auditors when included in the site security plan
Configure allocate access to SYS1.UADS to be limited to system programmers only;
Read and Update access to SYS1.UADS to be limited to system programmer personnel
and/or security personnel and all dataset access is logged.

## 1.23 ACF2-ES-000210 CA-ACF2 must limit all system PROCLIB data sets to appropriate authorized users. (Manual)

Level: CAT I

Configure ESM data set rules to ensure that all WRITE and/or greater access to all
PROCLIBs referenced in the Master JCL and JES2 or JES3 procedure for started tasks
(STCs) and TSO logons are restricted to systems programming personnel only.
Suggestion on how to update system to be compliant with this vulnerability:
NOTE: All examples are only examples and may not reflect your operating environment.
Obtain only the PROCLIB data sets that contain STC and TSO procedures. The data
sets to be reviewed are obtained using the following steps:
• All data sets contained in the MSTJCLxx member in the DD statement
concatenation for IEFPDSI and IEFJOBS.
• The data set in the PROCxx DD statement concatenation that are within the
JES2 procedure or identified in the JES2 dynamic PROCLIB definitions. The
specific PROCxx DD statement that is used is obtained from the PROCLIB entry
for the JOBCLASSes of STC and TSU. The following is what data sets the
process will obtain for analysis:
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

## 1.24 ACF2-ES-000220 CA-ACF2 access to the System Master Catalog must be properly protected. (Manual)

Level: CAT I

Review access authorization to critical system files.
Evaluate the impact of correcting the deficiency.
Develop a plan of action and implement the changes as required to protect the
MASTER CATALOG.
Configure the ESM rules for system master catalog to only allow access above "READ"
to systems programmers and those authorized by the Site Security Plan.
Configure ESM rules for the system master catalog to allow access above "READ" to
systems programmers ONLY.
Configure ESM rules for the system master catalog to allow any Products or procedures
system programmer access for system level maintenance that meet the following
specific case:
• The batch job or procedure must be documented in the SITE Security Plan.
• Reside in a data set that is restricted to systems programmers' access only.
All greater than read access must be logged.

## 1.25 ACF2-ES-000230 IBM z/OS MCS consoles access authorization(s) for CONSOLE resource(s) must be properly protected. (Manual)

Level: CAT II

Configuration should ensure that all MCS consoles are defined to the CONSOLE
resource class and READ access is limited to operators and system programmers.
Review the MCS console resources defined to z/OS and the ACP, and ensure they
conform to those outlined below.
Each console defined in the CONSOLxx parmlib members is defined to ACF2 with a
corresponding resource rule for TYPE(CON).
Each TYPE(CON) rule is defined with PREVENT access by default.
The logonid associated with each console has READ access to the corresponding
resource defined in the CONSOLE resource class.
Access authorization for CONSOLE resources restricts READ access to operations and
system programming personnel or authorized personnel.
Example:
$KEY(MZNC20) TYPE(CON)
USERDATA(CONSOLE ID SECURITY)
UID(sysprgmr) ALLOW
UID(oper) ALLOW
UID(MZNC20) ALLOW DATA(MZNC20 CONSOLE LOGONID ACCESS
REQUIREMENTS)
UID(*) PREVENT
SET R(CON)
COMPILE 'ACF2.MZN.CON(MZNC20)' STORE
F ACF2,REBUILD(CON)

## 1.26 ACF2-ES-000240 CA-ACF2 must limit Write or greater access to SYS1.NUCLEUS to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
SYS1.NUCLEUS.
Configure the update and allocate access to SYS1.NUCLEUS to be limited to system
programmers only and all update and allocate access is logged.

## 1.27 ACF2-ES-000250 CA-ACF2 must limit Write or greater access to SYS1.LPALIB to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
SYS1.LPALIB.
Configure update and allocate access to SYS1.LPALIB to be limited to system
programmers only and all update and allocate access is logged.

## 1.28 ACF2-ES-000260 CA-ACF2 must limit Write or greater access to SYS1.IMAGELIB to system programmers. (Manual)

Level: CAT I

Configure WRITE and/or ALLOCATE access to SYS1.IMAGELIB to be limited to
system programmers only and all update and allocate access is logged.
Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect SYS1.IMAGELIB.
SYS1.IMAGELIB is automatically APF-authorized. This data set contains modules,
images, tables, and character sets which are essential to system print services.

## 1.29 ACF2-ES-000280 CA-ACF2 must limit Write and Allocate access to all APF-authorized libraries to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
APF Authorized Libraries.
Configure Update and Allocate access to all APF-authorized libraries to be limited to
system programmers only and all update and alter access is logged.

## 1.30 ACF2-ES-000270 CA-ACF2 must limit Write or greater access to Libraries containing EXIT modules to system programmers only. (Manual)

Level: CAT I

Using the ESM, protect the data sets associated with all product exits installed in the
z/OS environment. This reduces the potential of a hacker adding a routine to a library
and possibly creating an exposure. See that all exits are tracked using a CMP. Develop
usermods to include the source/object code used to support the exits. Have systems
programming personnel review all z/OS and other product exits to confirm that the exits
are required and are correctly installed.
Configure ESM data set rules for all update and alter access to libraries containing z/OS
and other system level exits will be logged using the ACP's facilities. Only systems
programming personnel will be authorized to update the libraries containing z/OS and
other system level exits.

## 1.31 ACF2-ES-000290 CA-ACF2 must limit Write or greater access to all LPA libraries to system programmers only. (Manual)

Level: CAT I

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
LPA Libraries.
Configure the update and allocate access to all LPA libraries to be limited to system
programmers only and all update and allocate access is logged.

## 1.32 ACF2-ES-000300 CA-ACF2 must limit Write and Allocate access to LINKLIST libraries to system programmers only. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect the LINKLIST libraries.
Configure the update and allocate access to LINKLIST libraries to be limited to system
programmers only and all update and allocate access is logged.

## 1.33 ACF2-ES-000310 CA-ACF2 must limit Write and allocate access to all system-level product installation libraries to system programmers only. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect System-level product installation libraries.
Configure allocate access to all system-level product execution libraries to be limited to
system programmers only.

## 1.34 ACF2-ES-000320 CA-ACF2 must limit Write or greater access to SYS1.SVCLIB to system programmers only. (Manual)

Level: CAT I

Configure update and allocate access to SYS1.SVCLIB to be limited to system
programmers only and all Update and Allocate access is logged and reviewed. Evaluate
the impact of correcting the deficiency. Develop a plan of action and implement the
changes for SYS1.SVCLIB. SYS1.SVCLIB contains SVCs and I/O appendages as
such: they are very powerful and will be strictly controlled to avoid compromising system
integrity.

## 1.35 ACF2-ES-000330 CA-ACF2 Access to SYS1.LINKLIB must be properly protected. (Manual)

Level: CAT II

Configure the ESM rules for SYS1.LINKLIB limit access to system programmers only
and all update and allocate access is logged.

## 1.36 ACF2-ES-000340 CA-ACF2 must limit access to data sets used to back up and/or dump SMF collection files to appropriate users and/or batch jobs that perform SMF dump processing. (Manual)

Level: CAT II

Define WRITE or greater access to data sets used to back up and/or dump SMF
collection files to be limited to system programmers and/or batch jobs that perform SMF
dump processing. Ensure that all data set access is logged.
Define data set rules for the SMF dump/backup files to restrict UPDATE access to
others approved by the ISSM.
Define READ Access to data sets used to back up and/or dumpSMF collection files to
be limited to auditors and others approved by the ISSM.
Ensure that all WRITE or greater access authority to SMF history files will be logged
using the ESM's facilities.
Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect data sets used to back up and/or dump SMF Collection Files.
In z/OS systems, SMF data is the ultimate record of system activity. Therefore, SMF
data is of the most sensitive and critical nature. While the length of time for which SMF
data will be retained is not specifically regulated, it is imperative that the information is
available for the longest possible time period in case of subsequent investigations. The
statute of limitations varies according to the nature of a crime. It may vary by
jurisdiction, and some crimes are not subject to a statute of limitations. Apply the
following guidelines to the retention of SMF data for all DOD systems:
(a) Retain at least two (2) copies of the SMF data.
(b) Maintain SMF data for a minimum of one year.
(c) All WRITE or greater access authority to SMF history files will be logged using the
ACP's facilities. Only systems programming personnel and batch jobs that perform SMF
functions will be authorized to update the SMF files.

## 1.37 ACF2-ES-000350 CA-ACF2 LOGONIDs must not be defined to SYS1.UADS for non-emergency use. (Manual)

Level: CAT I

Configure the SYS1.UADS entries to ensure LOGONIDs defined include only those
users required to support specific functions related to system recovery. Evaluate the
impact of accomplishing the change.

## 1.38 ACF2-ES-000370 IBM z/OS IEASYMUP resource must be protected in accordance with proper security requirements. (Manual)

Level: CAT II

Configure the System level symbolic resources to be defined to the FACILITY resource
class and protected. UPDATE access to the System level symbolic resources are
limited to System Programmers, DASD Administrators, and/or Tape Library personnel.
All access is logged. Ensure the guidelines for the resources and/or generic equivalent
are followed.
Limit access to the IEASYMUP resources to the above personnel with LOG and
SERVICE(UPDATE) and/or greater access.
The following commands are provided as a sample for implementing resource controls:
$KEY(IEASYMUP) TYPE(FAC)
• UID() SERVICE(UPDATE) LOG
• UID() SERVICE(UPDATE) LOG
• UID() SERVICE(UPDATE) LOG
• UID(*) PREVENT
SET R(FAC)
COMPILE 'ACF2.FAC(IEASYMUP)' STORE
F ACF2,REBUILD(FAC)

## 1.39 ACF2-ES-000380 CA-ACF2 must limit Update and Allocate access to system backup files to system programmers and/or batch jobs that perform DASD backups. (Manual)

Level: CAT II

Obtain the high level indexes to backup data sets names define their access to be
restricted by the System's ESM to System Programmers and batch jobs that perform
the backups. Define READ Access to system backup data sets to be limited to auditors
and others approved by the ISSM.

## 1.40 ACF2-ES-000390 ACF2 PPGM GSO record value must specify protected programs that are only executed by privileged users. (Manual)

Level: CAT II

Configure the PPGM GSO value indicating protected programs that are only executed
by privileged users in the table below.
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
Define protected programs that can only be executed by privileged users.
PGM MASK(pgm mask1, ...,pgm-mask255)
Example:
SET C(GSO)
INSERT PPGM PGM-MASK()
F ACF2,REFRESH(PPGM)

## 1.41 ACF2-ES-000430 The CA-ACF2 PSWD GSO record values for MAXTRY and PASSLMT must be properly set. (Manual)

Level: CAT II

Configure the GSO option "MAXTRY" to equal "3".
Configure the GSO option "PASSLMT" to equal "3".

## 1.42 ACF2-ES-000440 IBM z/OS SYS1.PARMLIB must be properly protected. (Manual)

Level: CAT I

Configure access rules for SYS1.PARMLIB concatenation as follows:
Systems programming personnel will be authorized to update and alter the
SYS1.PARMLIB concatenation.
Domain-level security administrators can be authorized to update the SYS1.PARMLIB
concatenation.
System-Level Started Tasks, authorized Data Center personnel, and auditor can be
authorized read access by the information system security officer (ISSO).
All update and alter access is logged.

## 1.43 ACF2-ES-000450 CA-ACF2 must be installed, functional, and properly configured. (Manual)

Level: CAT I

Assure that CA-ACF2 is active on the system.

## 1.44 ACF2-ES-000480 CA-ACF2 must limit Write or greater access to libraries that contain PPT modules to system programmers only. (Manual)

Level: CAT III

Configure the Update and Allocate access to libraries containing PPT modules to be
limited to system programmers only and all Update and Allocate access is logged.

## 1.45 ACF2-ES-000490 The EXITS GSO record value must specify the module names of site written ACF2 exit routines. (Manual)

Level: CAT II

Configure the EXITS GSO value to specify the module names of site written ACF2 exit
routines.
Specifies the module names of site written ACF2 exit routines.
NOTE: The DSNPOST exit is optional and is not required to be specified in the GSO
EXITS record.
DSNPOST(module) SEVPRE(SEVPRE01) SEVPOST(SEVPST01)
Example:
SET C(GSO)
INSERT EXITS DSNPOST(module) SEVPRE(SEVPRE01) SEVPOST(SEVPST01)
F ACF2,REFRESH(EXITS)
NOTE: No other exits are authorized at this time.
NOTE: Local changes will be justified in writing with supporting documentation.

## 1.46 ACF2-ES-000470 CA-ACF2 must limit Write and allocate access to the JES2 System data sets (e.g., Spool, Checkpoint, and Initialization parameters) to system programmers only. (Manual)

Level: CAT II

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect System-level product installation libraries.
Configure allocate access to all system-level product execution libraries to be limited to
system programmers only.
Access other than this should be documented and approved by the ISSO.

## 1.47 ACF2-ES-000500 The CA-ACF2 LOGONID with the REFRESH attribute must have procedures for utilization. (Manual)

Level: CAT II

Review security procedures for defining LOGONIDs and develop documentation of
requirements for the LOGONID associated with the REFRESH attribute.
Example of a suggested procedure follows:
When the ISSO determines it necessary to refresh the ACF2 global options, the ISSO
will do the following:
-Activate the required REFRESH ID with the following setting(s):
NOSUSPEND
NOPSWD EXP
PASSWORD(new password)
-Instruct Operations to perform the REFRESH using the newly activated REFRESH ID.
-After refresh is completed.
-Deactivate the REFRESH ID with the following setting:
SUSPEND
This procedure should be documented in the Site Security Plan.

## 1.48 ACF2-ES-000510 IBM z/OS TSO GSO record values must be set to the values specified. (Manual)

Level: CAT II

Configure the GSO TSO record values to conform to the following requirements.
ACCOUNT(1)
BYPASS(#)
CHAR(BS)
CMDLIST()
NOIKJEFLD1
LINE(ATTN)
LOGONCK
PERFORM(0)
PROC(site defined)
NOQLOGON
REGION(site defined)
SUBCLSS()
SUBHOLD()
SUBMSGC()
TIME(0)
TSOSOUT(A)
UNIT(SYSDA)
WAITIME(1-60)
Example:
SET C(GSO)
INSERT TSO ACCOUNT(1) BYPASS(#) CHAR(BS) CMDLIST() NOIKJEFLD1
LINE(ATTN) LOGONCK PERFORM(0) PROC(IKJACCNT) NOQLOGON
REGION(4,096) SUBCLSS() SUBHOLD() SUBMSGC() TIME(0) TSOGNAME()
TSOSOUT(A) UNIT(SYSDA) WAITIME(60)
F ACF2,REFRESH(TSO)

## 1.49 ACF2-ES-000520 IBM z/OS procedures must restrict ACF2 LOGONIDs with the READALL attribute to auditors and/or authorized users. (Manual)

Level: CAT II

Develop procedures to control Logonids with the READALL attribute.
The READALL privilege is available for actual auditing of system data. It gives the
capability of looking at every data set on the system despite the data set rules. Its use is
strongly discouraged. Always grant access through the use of standard data set access
rules. Under no circumstances will the privilege be used as a convenience to the person
maintaining the rule sets. Only use this privilege when absolutely necessary, and only
give it to auditors. Remove the privilege once the audit is complete. Fully document the
granting and revoking of the access.

## 1.50 ACF2-ES-000530 IBM z/OS must have the RULEVLD and RSRCVLD attributes specified for LOGONIDs with the SECURITY attribute. (Manual)

Level: CAT II

Configure Logonids with the SECURITY attribute to have the RULEVLD and RSRCVLD
attributes specified.
If a logonid is granted the SECURITY privilege, it is mandatory that RULEVLD and
RSRCVLD attributes will also be specified for the logonid.
Example:
SET LID
CHANGE logonid RULEVLD RSRCVLD

## 1.51 ACF2-ES-000540 IBM z/OS LOGONIDs with the AUDIT or CONSULT attribute must be properly scoped. (Manual)

Level: CAT II

Configure logonids with the AUDIT or CONSULT attributes are restricted by a SCPLIST
attribute that restricts authority based on job function and area of responsibility.
The following user attributes allow viewing of the ACF2 databases for the purpose of
inspecting users, data set access rules, and Infostorage records. When granted to a
logonid, restrict the scope of the following attributes using an associated SCPLIST
(scope list) record:
AUDIT
CONSULT
NOTE: SCPLST attributes are not required for Logonids with the attributes AUDIT or
CONSULT if the security ISSM/ISSO determines it requires ability to view the entire
ACF2 environment. SCPLST attributes are not required for Auditors, Domain Level
Security Admin Logonids, and BATCH Logonids that review the entire ACF2
environment to include GSO records, data set and resource rules, etc. or run audit
reports.

## 1.52 ACF2-ES-000550 IBM z/OS LOGONID with the ACCTPRIV attribute must be restricted to the ISSO. (Manual)

Level: CAT II

Configure logonids with the ACCTPRIV attribute to be only reserved for use by the
Security manager.
The ACCTPRIV attribute cannot be scoped, and will be restricted exclusively to a site
security administrator:
Example:
SET LID
CHANGE logonid ACCTPRIV

## 1.53 ACF2-ES-000560 IBM z/OS batch jobs with restricted ACF2 LOGONIDs must have the PGM(xxxxxxxx) and SUBAUTH attributes or the SOURCE(xxxxxxxx) attribute assigned to the corresponding LOGONIDs. (Manual)

Level: CAT II

All batch jobs scheduled via an automation process will use the //*LOGONID xxxxxxxx
card in the JCL stream to identify the userid. Use restricted logonids with the following
parameter coded:
RESTRICT
One or both of the following will also be specified:
PGM(xxxxxxxx) and SUBAUTH
SOURCE(xxxxxxxx)
The use of default IDs prevents the identification of tasks with individual users as
mandated by policy, and prevents adequate accountability. Default IDs for batch
processing will not be used.
The use of USER= can also be used in the jobcard to identify the userid to be used for a
job's processing.

## 1.54 ACF2-ES-000570 CA-ACF2 RULEOPTS GSO record values must be set to the values specified. (Manual)

Level: CAT II

Configure the GSO RULEOPTS record values to conform to the following requirements.
NO$NOSORT
CENTRAL
CHANGE
DECOMP(AUDIT SECURITY) | DECOMP(AUDIT) | DECOMP(SECURITY)
The other RULEOPTS values should be assigned carefully as they affect the Rules and
Infostorage databases.
Example:
SET C(GSO)
INSERT RULEOPTS NO$NOSORT CENTRAL CHANGE NOCOMPDYN
DECOMP(AUDIT SECURITY)
F ACF2,REFRESH(RULEOPTS)

## 1.55 ACF2-ES-000580 The CA-ACF2 GSO OPTS record value must be properly specified. (Manual)

Level: CAT II

Define the global options available to the system.
BLPLOG
NOCMDREC
CONSOLE(NOROLL)
CPUTIME(LOCAL)
DATE(MDY)
NODDB
DFTLID()
DFTSTC()
INFOLIST(none | AUDIT | SECURITY | SECURITY, AUDIT)
JOBCK
MAXVIO(10)
NOTIFY
RPTSCOPE
SHRDASD
STAMPSMF
STC
TAPEDSN
TEMPDSN
NOUADS
NOVTAMOPEN
Example:
SET C(GSO)
INSERT OPTS BLPLOG NOCMDREC CONSOLE(NOROLL) CPUTIME(LOCAL)
DATE(MDY) NODDB DFTLID() DFTSTC() INFOLIST(SECURITY, AUDIT) JOBCK
MAXVIO(10)
MODE(ABORT) NOTIFY RPTSCOPE SHRDASD STAMPSMF STC TAPEDSN
TEMPDSN NOUADS NOVTAMOPEN
F ACF2,REFRESH(OPTS)

## 1.56 ACF2-ES-000590 CA-ACF2 must prevent the use of dictionary words for passwords. (Manual)

Level: CAT II

Configure the GSO record to include PSWDRSV and PSWDRSVW.

## 1.57 ACF2-ES-000600 CA-ACF2 database must be on a separate physical volume from its backup and recovery data sets. (Manual)

Level: CAT II

Configure the placement of ACF2 files are on a separate volume from its backup and
recovery data sets to provide backup and recovery in the event of physical damage to a
volume.
Identify the ACF2 database(s), backup database(s), and recovery data set(s). Develop
a plan to keep these data sets on different physical volumes. Implement the movement
of these critical ACF2 files.
File location is an often overlooked factor in system integrity. It is important to ensure
that the effects of hardware failures on system integrity and availability are minimized.
Avoid collocation of files such as primary and alternate databases. For example, the
loss of the physical volume containing the ACF2 database should not also cause the
loss of the ACF2 backup database as a result of their collocation. Files that will be
segregated from each other on separate physical volumes include, but are not limited
to, the ACF2 database and its alternate or backup file.

## 1.58 ACF2-ES-000610 CA-ACF2 database must be backed up on a scheduled basis. (Manual)

Level: CAT II

Configure ACF2 GSO option to ensure that procedures are in place to back up all ACP
files needed for recovery on a scheduled basis.
At a minimum, this means nightly backup of the ACP databases and of other critical
security files (such as the ACP parameter file). More frequent backups (two or three
times daily) will reduce the time necessary to effect recovery. The ISSO will verify that
the backup job(s) run successfully.

## 1.59 ACF2-ES-000620 ACF2 REFRESH attribute must be restricted to security administrators' LOGON ID only. (Manual)

Level: CAT II

Define any logonid with the REFRESH attribute to be assigned to a site security
administrator only.
Example:
SET LID
CHANGE logonid REFRESH

## 1.60 ACF2-ES-000630 ACF2 maintenance LOGONIDs must have corresponding GSO MAINT records. (Manual)

Level: CAT II

Ensure that an associated GSO maintenance record exists for each special user
logonid identifying the program(s) that it is permitted to access and the library where the
program(s) resides.
Define associated GSO MAINT record for each special user logonid, identifying the
program(s) that it is permitted to access and the library where the program(s) resides.
Every maintenance logonid has a corresponding GSO MAINT record.
Example:
SET C(GSO)
INSERT MAINT.DFSMSHSM LIBRARY(SYS1.LINKLIB) LID(HSMDFDSS)
PGM(ADRDSSU)
F ACF2,REFRESH(MAINT)

## 1.61 ACF2-ES-000640 ACF2 LOGONIDs with the NON-CNCL attribute specified in the associated LOGONID record must be listed as trusted and must be specifically approved. (Manual)

Level: CAT II

Review all LOGONIDs with the NON-CNCL attribute. Ensure that only STCs in the
trusted list in the IBM z/OS MVS Initialization and Tuning Reference have been granted
this authority. Evaluate the impact of correcting the deficiency. Develop a plan of action
and implement the changes.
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
started tasks not listed or not covered by the guidelines are a finding unless approval by
the Authorizing Official AO.
These STCs will be given the following attribute to facilitate access while logging any
accesses they would not ordinarily be granted by the access rule sets:
NON-CNCL
Example:
SET LID
CHANGE logonid STC NON-CNCL

## 1.62 ACF2-ES-000650 ACF2 LOGONIDs with the ACCOUNT, LEADER, or SECURITY attribute must be properly scoped. (Manual)

Level: CAT II

The following user attributes allow update of the ACF2 databases for administering
users, data set access rules, and Infostorage records. When granted to a logonid,
restrict the scope of the following attributes using an associated SCPLIST (scope list)
record:
ACCOUNT
LEADER
SECURITY
NOTE: SCPLST attributes are not required for Domain Level Security Admin Logonids
and BATCH Logonids that administer and modify the entire ACF2 environment to
include GSO records, data set and resource rules, etc. or run audit reports.

## 1.63 ACF2-ES-000660 ACF2 LOGONIDs associated with started tasks that have the MUSASS attribute and the requirement to submit jobs on behalf of its users must have the JOBFROM attribute as required. (Manual)

Level: CAT II

Ensure that if MUSASS has the requirement to submit jobs on behalf of its users, the
STC logonid has the JOBFROM attribute specified.
If the MUSASS has the requirement to submit jobs on behalf of its users, the STC
logonid will also have the following attribute:
JOBFROM
Example:
SET LID
CHANGE logonid STC JOBFROM

## 1.64 ACF2-ES-000670 IBM z/OS Started Tasks must be properly identified and defined to ACF2. (Manual)

Level: CAT II

All started tasks will be assigned an individual logonid. The logonid for a Started Task
Control (STC) will be granted the minimum privileges necessary for the STC to function.
In addition to the default LID field settings, all STC logonids will have the following field
setting:
STC
Example:
SET LID
INSERT logonid STC

## 1.65 ACF2-ES-000680 ACF2 emergency LOGONIDS with the REFRESH attribute must have the SUSPEND attribute specified. (Manual)

Level: CAT II

The emergency logonids with the REFRESH attribute must be in SUSPEND status
unless actually in use.
Example:
SET LID
CHANGE logonid SUSPEND

## 1.66 ACF2-ES-000690 ACF2 BACKUP GSO record must be defined with a TIME value specifies greater than 00 unless the database is shared and backed up on another system. (Manual)

Level: CAT II

Configure the BACKUP GSO value to specify a time field and Time(00:00 ) is not
specified unless the database is shared and backed up on another system.
CPUID() PRISPACE(5) SECSPACE(5) STRING(S ACFBKUP) TIME(00:01)
WORKUNIT(VIO)
Example:
SET C(GSO)
INSERT BACKUP CPUID() PRISPACE(5) SECSPACE(5) STRING(S ACFBKUP)
TIME(00:01) WORKUNIT(VIO)
F ACF2,REFRESH(BACKUP)

## 1.67 ACF2-ES-000700 ACF2 APPLDEF GSO record if used must have supporting documentation indicating the reason it was used. (Manual)

Level: CAT III

For any APPLDEF GSO record used, it must have supporting documentation indicating
the reason it was used.
The APPLDEF record is optional.

## 1.68 ACF2-ES-000710 ACF2 MAINT GSO record value if specified must be restricted to production storage management user. (Manual)

Level: CAT II

Configure the MAINT GSO value to be specified as restricted to production storage
management user accounts and programs.
Specifies the logonid, program, and library combinations used for system maintenance
functions.
NOTE: For logonids that match environments described in records, no SMF logging
records will be created.
NOTE: Entries will be restricted to production storage management user accounts and
programs.

## 1.69 ACF2-ES-000720 ACF2 LINKLST GSO record if specified must only contains trusted system data sets. (Manual)

Level: CAT II

Configure the LINKLIST GSO value if specified only contains trusted system data sets.
Specifies one or more partitioned data sets considered part of the system link
(SYS1.LINKLIB) during data set access validation.
Only trusted system data sets will be listed. Application libraries will never be included.
Example:
SET C(GSO)
INSERT LINKLST LIBRARY(SYS1.LINKLIB SYS2A.FDR.LOADLIB)
F ACF2,REFRESH(LINKLST)

## 1.70 ACF2-ES-000730 IBM z/OS must properly protect MCS console userid(s). (Manual)

Level: CAT II

Define all consoles identified in the currently active CONSOLxx parmlib member in
EXAM.RPT(PARMLIB) to be defined to the ESM.
Review the MCS console resources defined to z/OS and the ESM and ensure they
conform to those outlined below.
Each console defined in the currently active CONSOLxx parmlib member is associated
with a valid ACF2 logonid.
Each console logonid has no special privileges and/or attributes (e.g., ACCOUNT,
SECURITY, etc., excluding VTAM SMCS consoles).
Each console logonid has no accesses to interactive online facilities (e.g., TSO, CICS,
etc.).
Each console logonid will be restricted from accessing all data sets and resources
except MVS.MCSOPER.consolename in the OPERCMDS resource class and
consolename in the CONSOLE resource class.
NOTE: If LOGON(AUTO) is specified in the currently active CONSOLxx parmlib
member, additional access may be required. Permissions for the console logonids may
be given with SERVICE(READ) to MVS.CONTROL, MVS.DISPLAY, MVS.MONITOR,
and MVS.STOPMN OPERCMDS resources.
NOTE: If LOGON(AUTO) is specified in the currently active CONSOLxx parmlib
member, additional access may be required. Permissions for the console logonids may
be given with SERVICE(READ) to MVS.CONTROL, MVS.DISPLAY, MVS.MONITOR,
and MVS.STOPMN OPERCMDS resources.
Example:
INSERT MVAC20 NAME(MVA CONSOLE C20) PASSWORD(xxxxxxxx)
$KEY(MVS) TYPE(OPR)
MCSOPER.- UID(MVAC20) SERVICE(READ) ALLOW
CONTROL.- UID(MVAC20) SERVICE(READ) ALLOW DATA(FOR LOGON(AUTO))
MONITOR.- UID(MVAC20) SERVICE(READ) ALLOW DATA(FOR LOGON(AUTO))
STOPMN.- UID(MVAC20) SERVICE(READ) ALLOW DATA(FOR LOGON(AUTO))
DISPLAY.- UID(*) SERVICE(READ) ALLOW
• UID(*) PREVENT
SET R(OPR)
COMPILE ' ACF2.MVA.OPR(MVS)' STORE
F ACF2,REBUILD(OPR)
$KEY(consname) TYPE(CON)
UID(MVAC20) SERVICE(READ) ALLOW
SET R(CON)
COMPILE ' ACF2.MVA.CON(consname)' STORE
F ACF2,REBUILD(CON)

## 1.71 ACF2-ES-000740 ACF2 BLPPGM GSO record must not be defined. (Manual)

Level: CAT II

The BLPPGM GSO value indicates that ACF2 does not control the programs authorized
to use tape bypass label processing (BLP).
Delete the BLPPGM from GSO options.

## 1.72 ACF2-ES-000750 IBM z/OS UID(0) must be properly assigned. (Manual)

Level: CAT I

Assure that UID(0) is defined as specified below:
UID(0) is assigned only to system tasks such as the z/OS UNIX kernel (i.e., OMVS),
z/OS UNIX daemons (e.g., inetd, syslogd, ftpd), and other system software daemons.
UID(0) is assigned to security administrators who create or maintain user account
definitions; and to systems programming accounts dedicated to maintenance (e.g.,
SMP/E) of HFS-based components.
NOTE: The assignment of UID(0) confers full time superuser privileges, this is not
appropriate for personal user accounts. Access to the BPX.SUPERUSER resource is
used to allow personal user accounts to gain short-term access to superuser privileges.

## 1.73 ACF2-ES-000760 IBM z/OS user account for the UNIX kernel (OMVS) must be properly defined to the security database. (Manual)

Level: CAT II

Define the OMVS (IBM default name for USS Kernel), as specified below:
No access to interactive on-line facilities (e.g., TSO, CICS, etc.)
Default group specified as OMVSGRP or STCOMVS
UID(0)
HOME directory specified as "/"
Shell program specified as "/bin/sh"

## 1.74 ACF2-ES-000770 IBM z/OS user account for the UNIX (RMFGAT) must be properly defined. (Manual)

Level: CAT II

Define the RMFGAT user account as specified below:
Default group specified as OMVSGRP or STCOMVS
A unique, non-zero UID
HOME directory specified as "/"
Shell program specified as "/bin/sh"

## 1.75 ACF2-ES-000780 ACF2 LOGONIDs must be defined with the required fields completed. (Manual)

Level: CAT II

Define every user to ACF2 with a unique userid. (ACF2 calls this a logonid.) To ACF2, a
user is an individual, a started task, or a batch job.
Every user will be fully identified within ACF2. Complete the following fields for every
logonid:
NAME - User's name
UID-String - All fields defined in the ACFFDR @UID macro
All fields that comprise the standard UID string will be filled out for each user as a
logonid is added.
Example:
SET LID
INSERT logonid UID(uid string) NAME(user name)

## 1.76 ACF2-ES-000790 CA-ACF2 defined user accounts must uniquely identify system users. (Manual)

Level: CAT II

Identify user accounts defined to the ESM that are being shared among multiple users.
This may require interviews with appropriate system-level support personnel. Remove
the shared user accounts from the ESM.

## 1.77 ACF2-ES-000800 CA-ACF2 userids found inactive for more than 35 days must be suspended. (Manual)

Level: CAT II

Develop a procedure to check all userids for inactivity more than 35 days. If found, the
information system security officer (ISSO) must suspend an account, but not delete it
until it is verified by the local ISSO that the user no longer requires access. If verification
is not received within 60 days, the account may be deleted.

## 1.78 ACF2-ES-000810 CA-ACF2 PWPHRASE GSO record must be properly defined. (Manual)

Level: CAT II

Configure the PWPHRASE GSO values to be set to the values specified.
Ensure the GSO PWPHRASE record values conform to the following requirements:
ALPHA(1 or greater)
HISTORY(10-32)
MAXDAYS(1-60)
MINDAYS(1)
MINLEN(15-100)
NUMERIC(1 or greater)
SPECIAL(1 or greater)
SPECLIST(character list)
WARNDAYS(1-10)
Note: The SPECLIST special characters will be specified at a minimum. Characters will
conform to the allowable list defined in CA ACF2 for z/OS Administration Guide.
Example:
SET C(GSO)
INSERT PWPHRASE NOALLOW ALPHA(1) HISTORY(10) MAXDAYS(60)
MINDAYS(1) MINLEN(15) NUMERIC(1) SPECIAL(1) SPECLIST(& * =)
WARNDAYS(10)
F ACF2,REFRESH(PWPHRASE)

## 1.79 ACF2-ES-000820 CA-ACF2 must enforce password complexity by requiring that at least one special character be used. (Manual)

Level: CAT II

Configure Password option PSWDPLST as defined in CA ACF2 for z/OS Administration
Guide.

## 1.80 ACF2-ES-000840 ACF2 PSWD GSO record value must be set to require at least one uppercase character be used. (Manual)

Level: CAT II

Configure the GSO option "PSWDUC" to "YES".

## 1.81 ACF2-ES-000850 ACF2 PSWD GSO record value must be set to require at least one numeric character be used. (Manual)

Level: CAT II

Configure the Password options to include "PSWDALPH".

## 1.82 ACF2-ES-000860 ACF2 PSWD GSO record value must be set to require at least one lowercase character be used. (Manual)

Level: CAT II

Configure the GSO option "PSWDLC" to "YES".

## 1.83 ACF2-ES-000870 ACF2 PSWD GSO record value must be set to require the change of at least 50 percent of the total number of characters when passwords are changed. (Manual)

Level: CAT II

Configure the Password option "PSWDSIM" to "4".

## 1.84 ACF2-ES-000880 ACF2 must use NIST FIPS-validated cryptography to protect passwords in the security database. (Manual)

Level: CAT I

Evaluate the impact associated with implementation of the control option.
Develop a plan of action to implement the control option as specified below:
Configure the "GSO PSWD" record option "PSWDENCT" to "AES1".
For CA-ACF2 Release16 and above:
Configure "GSO PSWD" record option "PSWDENCT" to "AES1" or "AES2".
Configure the "GSO PSWD" to "ONEPWALG".
Note: If you are using VM Database Synchronization you cannot use "ONEPWALG".
VM does not support the AES algorithms.
Develop a transition plan with a definite completion date for z/VM; file with the ISSM.
If all systems that are sharing the logonid or infostorage databases are not running with
the same "PSWDENCT" value you cannot use "ONEPWALG".
Develop a transition plan that contains a definite completion date to migrate all logonid
and infostorage databases to one "PSWDENCT" value; file with the ISSM.
Consult the CA-ACF2 administration guide for converting to "AES1" or "AES2" and
using "ONEPWALG".

## 1.85 ACF2-ES-000890 ACF2 PSWD GSO record value must be set to require a 60-day maximum password lifetime restriction. (Manual)

Level: CAT II

Configure Password option "PSWDMAX" to "60" days.

## 1.86 ACF2-ES-000900 ACF2 PSWD GSO record value must be set to require 24 hours/one day as the minimum password lifetime. (Manual)

Level: CAT II

Configure Password option "PSWDMIN" to minimum of "1" day.

## 1.87 ACF2-ES-000910 ACF2 PSWD GSO record value must be set to prohibit password reuse for a minimum of five generations or more. (Manual)

Level: CAT II

Configure Password option "PSWXHST" is coded and "PSWXHST#" is "5" or greater.

## 1.88 ACF2-ES-000920 ACF2 TSOTWX GSO record values must be set to obliterate the logon password on TWX devices. (Manual)

Level: CAT II

Define a cross out mask to obliterate the logon password on TWX devices.
CR(15)
IDLE(17)
LENGTH(8)
M1(X)
M2(N)
M3(Z)
M4(M)
STRING()
Example:
SET C(GSO)
INSERT TSOTWX CR(15) IDLE(17) LENGTH(8) M1(X) M2(N) M3(Z) M4(M) STRING()
F ACF2,REFRESH(TSOTWX)

## 1.89 ACF2-ES-000930 ACF2 TSOCRT GSO record values must be set to obliterate the logon to ASCII CRT devices. (Manual)

Level: CAT II

Define a clear string used to obliterate the logon to ASCII CRT devices.
STRING(A12FA11C1A270C0D)
Example:
SET C(GSO)
INSERT TSOCRT STRING(A12FA11C1A270C0D)
F ACF2,REFRESH(TSOCRT)

## 1.90 ACF2-ES-000940 ACF2 TSO2741 GSO record values must be set to obliterate the logon password on 2741 devices. (Manual)

Level: CAT II

Define a cross out string used to obliterate the logon password on 2741 devices.
Ensure the GSO TSO2741 record values conform to the following requirements.
BS(16)
LENGTH(8)
M1(X)
M2(N)
M3(Z)
M4(M)
STRING()
Example:
SET C(GSO)
INSERT TSO2741 BS(16) LENGTH(8) M1(X) M2(N) M3(Z) M4(M) STRING()
F ACF2,REFRESH(TSO2741)

## 1.91 ACF2-ES-000950 ACF2 SECVOLS GSO record value must be set to VOLMASK(). Any local changes are justified and documented with the ISSO. (Manual)

Level: CAT II

Define the GSO SECVOLS record values to conform to the following requirements.
VOLMASK()
Example:
SET C(GSO)
INSERT SECVOLS VOLMASK()
F ACF2,REFRESH(SECVOLS)

## 1.92 ACF2-ES-000960 ACF2 RESVOLS GSO record value must be set to Volmask(-). Any other setting requires documentation justifying the change. (Manual)

Level: CAT II

Define the GSO RESVOLS record values to conform to the following requirements.
VOLMASK(-)
Example:
SET C(GSO)
INSERT RESVOLS VOLMASK(-)
F ACF2,REFRESH(SECVOLS)

## 1.93 ACF2-ES-000970 ACF2 security data sets and/or databases must be properly protected. (Manual)

Level: CAT I

Configure ACF2 READ and/or greater access rules for ACF2 files and/or databases as
limited to system programmers and/or security personnel, and/or batch jobs that
perform ACP maintenance.
READ access can be given to auditors and DASD batch. All accesses to ACP files
and/or databases are logged.

## 1.94 ACF2-ES-000980 ACF2 AUTOERAS GSO record value must be set to indicate that ACF2 is controlling the automatic physical erasure of VSAM or non VSAM data sets. (Manual)

Level: CAT II

Configure the AUTOERASE GSO value to indicate that ACF2 is controlling the
automatic physical erasure of VSAM or non-VSAM data sets.
Example:
SET C(GSO)
INSERT AUTOERAS PROCESS(ACF2 NON-VSAM VSAM VOLS(-)
F ACF2,REFRESH(AUTOERAS)

## 1.95 ACF2-ES-000990 IBM z/OS must enforce a minimum eight character password length. (Manual)

Level: CAT II

Configure the Password option "MINPSWD" to "8".

## 1.96 ACF2-FT-000010 IBM z/OS SMF recording options for the FTP Server must be configured to write SMF records for all eligible events. (Manual)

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

## 1.97 ACF2-FT-000020 IBM z/OS data sets for the FTP Server must be properly protected. (Manual)

Level: CAT II

Review the data set access authorizations defined to the ESM for the FTP.DATA and
FTP.BANNER files. Configure these data sets to be protected as follows:
The data set containing the FTP.DATA configuration file allows read access to all
authenticated users and all other access is restricted to systems programming
personnel.
All write and allocate access to the data set containing the FTP.DATA configuration file
is logged.
The data set containing the FTP banner file allows read access to all authenticated
users and all other access is restricted to systems programming personnel.

## 1.98 ACF2-FT-000030 IBM z/OS permission bits and user audit bits for HFS objects that are part of the FTP Server component must be properly configured. (Manual)

Level: CAT II

Ensure the UNIX permission bits and user audit bits on the HFS directories and files for
the FTP Server conform to the specifications in the table below:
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

## 1.99 ACF2-FT-000040 IBM z/OS FTP.DATA configuration statements must have a proper BANNER statement with the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Ensure the BANNER statement in the FTP Data configuration file specifies an HFS file
or z/OS data set that contains a logon banner. The below banner is mandatory and
deviations are not permitted except as authorized in writing by the DoD Chief
Information Officer. The thrust of this new policy is to make it clear that there is no
expectation of privacy when using DoD information systems and all use of DoD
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

## 1.100 ACF2-FT-000060 IBM z/OS FTP.DATA configuration statements for the FTP Server must specify the BANNER statement. (Manual)

Level: CAT II

Configure the FTP.DATA CONFIGURATION STATEMENT to include the following:
BANNER [An HFS file, e.g., /etc/ftp.banner]

## 1.101 ACF2-FT-000070 IBM z/OS FTP Control cards must be properly stored in a secure PDS file. (Manual)

Level: CAT II

Create a list or spreadsheet of the locations where FTP control cards are stored, who
should have access to those libraries, and which applications the FTP control cards are
for.
Add Columns for all people permitted access to the secured PDS.
Make sure that the FTP control Cards for each FTP are stored in a secure PDS and that
they are not placed in the JCL libraries or in the in-stream JCL for each FTP.

## 1.102 ACF2-FT-000080 The IBM z/OS TFTP Server program must be properly protected. (Manual)

Level: CAT II

Configure the resource controls for the TFTP Server programs TFTPD and EZATD and
ensure all access is restricted.
Evaluate the impact of implementing the following change. Develop a plan of action and
implement the change as required.
Configure the resource controls for the TFTP Server programs TFTPD and EZATD and
ensure all access is restricted.
Examples:
SET CONTROL(GSO)
CHANGE PPGM PGM-MASK(TFTPD EZATD) ADD
F ACF2,REFRESH(PPGM)
$KEY(TFTPD) TYPE(PGM)
UID(*) PREVENT
SET R(PGM)
COMPILE 'ACF2.MVA.PGM(TFTPD)' STORE
F ACF2,REBUILD(PGM)
$KEY(EZATD) TYPE(PGM)
UID(*) PREVENT
SET R(PGM)
COMPILE 'ACF2.MVA.PGM(EZATD)' STORE
F ACF2,REBUILD(PGM)

## 1.103 ACF2-FT-000090 IBM z/OS FTP Server daemon must be defined with proper security parameters. (Manual)

Level: CAT II

Define the FTP daemon to run under its own user account. Specifically, it does not
share the account defined for the z/OS UNIX kernel.
Define the FTP Server daemon account, privileges, and access authorizations to the
ACP using the requirements below.
The following commands can be used to create the user account that is required for the
FTP daemon:
SET LID
INSERT FTPD NAME(FTPD) GROUP(STCTCPX) STC
SET PROFILE(USER) DIVISION(OMVS)
INSERT FTPD UID(0) HOME(/) PROGRAM(/bin/sh)
F ACF2,REBUILD(USR),CLASS(P)

## 1.104 ACF2-FT-000100 IBM z/OS startup parameters for the FTP Server must be defined in the SYSTCPD and SYSFTPD DD statements for configuration files. (Manual)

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

## 1.105 ACF2-FT-000110 IBM z/OS FTP.DATA configuration for the FTP Server must have INACTIVE statement properly set. (Manual)

Level: CAT II

Configure the FTP.DATA CONFIGURATION STATEMENT to include the following:
INACTIVE [A value between 1 and 900]

## 1.106 ACF2-FT-000120 IBM z/OS FTP.DATA configuration statements for the FTP Server must be specified in accordance with requirements. (Manual)

Level: CAT II

Configure the FTP configuration to include the UMASK statement with a value of "077".
If the FTP Server requires a UMASK value less restrictive than "077", requirements
should be justified and documented with the ISSO.

## 1.107 ACF2-IC-000010 IBM Integrated Crypto Service Facility (ICSF) Configuration parameters must be correctly specified. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control options. Develop a
plan of action to implement the control options for CSFPRMxx as specified below:
REASONCODES(ICSF)
COMPAT(NO)
SSM(NO)
SSM can be dynamically set by defining the CSF.SSM.ENABLE SAF profile within the
XFACILIT resource class. This profile must limited to authorized personnel.
CHECKAUTH(YES)
FIPSMODE(YES,FAIL(YES))
AUDITKEYLIFECKDS (TOKEN(YES),LABEL(YES)).
AUDITKEYLIFEPKDS (TOKEN(YES),LABEL(YES)).
AUDITKEYLIFETKDS (TOKENOBJ(YES),SESSIONOBJ(YES)).
AUDITKEYUSGCKDS (TOKEN(YES),LABEL(YES),INTERVAL(n)).
AUDITKEYUSGPKDS (TOKEN(YES),LABEL(YES),INTERVAL(n)).
AUDITPKCS11USG
(TOKENOBJ(YES),SESSIONOBJ(YES),NOKEY(YES),INTERVAL(n)).
DEFAULTWRAP - This parameter can be determined by the site. ENHANCED
wrapping specifies the new X9.24 compliant CBC wrapping is used.
If DEFAULTWRAP is not specified, the default wrapping method will be ORIGINAL for
both internal and external tokens. Starting with ICSF FMID HCR77C0, the value for this
option can be updated without restarting ICSF by using either the SETICSF command
or the ICSF Multi-Purpose service. This access must be restricted to appropriate
personnel.
Note: Other options may be site-defined.

## 1.108 ACF2-IC-000020 IBM Integrated Crypto Service Facility (ICSF) install data sets must be properly protected. (Manual)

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
$KEY(SYS1)
CSF.- UID(syspaudt) R(A) W(L) A(L) E(A)
CSF.- UID(tstcaudt) R(A) W(L) A(L) E(A)
CSF.- UID(icsfusrs) R(A) E(A)

## 1.109 ACF2-IC-000030 IBM Integrated Crypto Service Facility (ICSF) STC data sets must be properly protected. (Manual)

Level: CAT II

Ensure that WRITE and/or greater access to IBM Integrated Crypto Service Facility
(ICSF) STC data sets are limited to system programmers and ICSF STC and/or batch
jobs only. READ access can be given to auditors at the ISSOs discretion.
The installing Systems Programmer will identify and document the product data sets
and categorize them according to who will have what type of access and if required
which type of access is logged. The installing systems programmer will identify any
additional groups requiring access to specific data sets, and once documented the
installing systems programmer will work with the ISSO to see that they are properly
restricted to the ACP (Access Control Program) active on the system.
(Note: The data sets and/or data set prefixes identified below are examples of a
possible installation. The actual data sets and/or prefixes are determined when the
product is actually installed on a system through the product's installation guide and can
be site specific.)
The data sets to be protected are identified in the data set referenced in the CSFPARM
DD statement of the ICSF started task(s) and/or batch job(s), the entries for CKDSN
and PKDSN specify the data sets.
Note: Currently on most CSD systems the CKDSN specifies SYS3.CSF.CKDS and
PKDSN specifies SYS3.CSF.PKDS.
The following commands are provided as a sample for implementing data set controls:
$KEY(SYS3)
CSF.- UID(syspaudt) R(A) W(A) A(A) E(A)
CSF.- UID(tstcaudt) R(A) W(A) A(A) E(A)
CSF.- UID(icsfstc) R(A) W(A) A(A) E(A)
CSF.- UID(audtaudt) R(A) E(A)

## 1.110 ACF2-IC-000040 IBM Integrated Crypto Service Facility (ICSF) Started Task name must be properly identified / defined to the system ACP. (Manual)

Level: CAT II

Ensure that the started task for IBM Integrated Crypto Service Facility (ICSF) Started
Task(s) is properly Identified / defined to the System ACP.
If the product requires a Started Task, verify that it is properly defined to the System
ACP with the proper attributes.
Most installation manuals will indicate how the Started Task is identified and any
additional attributes that must be specified. Define the started task userid CSFSTART
for IBM Integrated Crypto Service Facility (ICSF).
Example:
INSERT CSFSTART NAME(STC, ICSF) NO-SMC STC

## 1.111 ACF2-IC-000050 ICSF resource class(es) must be defined to the ACF2 GSO CLASMAP record in accordance with security requirements. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below.
Define the GSO CLASMAP records to include CRYPTOZ, CSFKEYS, CSFSERV,
GCSFKEYS , GXCSFKEY, and XCSFKEY classes. Ensure resource classes are
uniquely defined.
Example:
ACF
SET CONTROL (GSO)
INSERT CLASMAP.EJBROLE RESOURCE(EJBROLE) RSRCTYPE(EJB)
ENTITYLN(nn)
F ACF2,REFRESH(ALL)

## 1.112 ACF2-IC-000060 ICSF resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below.
Define the GSO CLASMAP records to include the EJBROLE, LOGSTRM, SERVER,
TSOPROC, ZMFAPLA AND ZMFCLOUD classes. Ensure resource classes are
uniquely defined.
Example:
ACF
SET CONTROL (GSO)
INSERT CLASMAP.EJBROLE RESOURCE(EJBROLE) RSRCTYPE(EJB)
ENTITYLN(nn)
F ACF2,REFRESH(ALL)

## 1.113 ACF2-JS-000010 IBM z/OS JESTRACE and/or SYSLOG resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

NOTE: If CLASMAP defines JESSPOOL as anything other than TYPE(SPL), replace
SPL below with the appropriate three letters.
Configure the following resources in the JESSPOOL resource class (i.e., TYPE(SPL)):
localnodeid.JES2.$TRCLOG.taskid.-.JESTRACE
localnodeid.+MASTER+.SYSLOG.jobid.-.SYSLOG or
localnodeid.+BYPASS+.SYSLOG.jobid.-.SYSLOG
NOTE: These resource rules may be more generic as long as they pertain directly to the
JESTRACE and SYSLOG data sets. For example:
localnodeid.JES2.-.-.-.JESTRACE
localnodeid.+MASTER+.-.-.-.- or
localnodeid.+BYPASS+.-.-.-.-
NOTE: To determine the localnodeid by searching for OWNNODE in the NJEDEF
statement, and then searching for NODE(nnnn) (where nnnn is the value specified by
OWNNODE). The NAME parameter value specified on this NODE statement is the
localnodeid. Another method is to issue the JES2 command $D
NODE,NAME,OWNNODE=YES to obtain the NAME of the OWNNODE.
Configure access authorization for the resources mentioned above is restricted to the
following:
Logonid(s) associated with external writer(s) can have complete access.
NOTE: An external writer is a STC that removes data sets from the JES spool. In this
case, it is responsible for archiving the JESTRACE and SYSLOG data sets. The STC
default name is XWTR and the external writer program is called IASXWR00.
Systems personnel and security administrators responsible for diagnosing JES2 and
z/OS problems can have complete access.
Application Development and Application Support personnel responsible for diagnosing
application problems can have READ access to the SYSLOG resource.
Example:
SET R(SPL)
$KEY(localnodeid) TYPE(SPL)
-.SYSLOG.-.-.- UID(sysprgmr) ALLOW
-.SYSLOG.-.-.- UID(seca) ALLOW
-.SYSLOG.-.-.- UID(appdudt) SERVICE(READ) ALLOW
-.SYSLOG.-.-.- UID(apps) SERVICE(READ) ALLOW
-.$TRCLOG.-.-.- UID(sysprgmr) ALLOW
-.$TRCLOG.-.-.- UID(seca) ALLOW
• UID(*) PREVENT

## 1.114 ACF2-JS-000020 IBM z/OS JESSPOOL resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

NOTE: If CLASMAP defines JESSPOOL as anything other than TYPE(SPL), replace
SPL below with the appropriate three letters.
Configure the CLASMAP record to define the JESSPOOL resource class.
Example:
SHOW CLASMAP
The following resources are defined to the JESSPOOL resource class (i.e., TYPE(SPL))
with a default access of PREVENT:
localnodeid.-
localnodeid.JES2.$TRCLOG.taskid.-.JESTRACE
localnodeid.+MASTER+.SYSLOG.jobid.-.SYSLOG
Example:
$KEY(localnodeid) TYPE(SPL)
• UID(*) PREVENT
These resource rules may be more generic as long as they pertain directly to the
JESTRACE and SYSLOG data sets. For example:
localnodeid.JES2.-.-.-.JESTRACE
localnodeid.+MASTER+.-.-.-.-
Review the JES2 parameters to determine the localnodeid by searching for OWNNODE
in the NJEDEF statement, and then searching for NODE(nnnn) (where nnnn is the
value specified by OWNNODE). The NAME parameter value specified on this NODE
statement is the localnodeid.
The following resource is defined to the JESSPOOL resource class (i.e., TYPE(SPL))
with a default access of READ:
localnodeid.jesid.$JESNEWS.taskid.Dnewslvl.JESNEWS
jesid The logonid associated with your JES2 system.
This resource rule may be more generic as long as it pertains directly to the JESNEWS
data set. For example:
localnodeid.jesid.$JESNEWS.-.-.JESNEWS

## 1.115 ACF2-JS-000030 IBM z/OS JESNEWS resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure the resource rules for the OPERCMDS resource class (i.e., TYPE(OPR)) and
ensure the following items are in effect:
1. The JES2.UPDATE.JESNEWS resource is defined to the OPERCMDS resource
class with a default access of PREVENT.
2. Access authorization to the JES2.UPDATE.JESNEWS resource in the
OPERCMDS class restricts DELETE service to the appropriate personnel (i.e.,
users responsible for maintaining the JES News data set) and all access is
logged.
Example:
$KEY(JES2) TYPE(OPR)
UPDATE.JESNEWS UID(SYSPROG) SERVICE(READ,UPDATE) LOG
UPDATE.JESNEWS UID(*) PREVENT

## 1.116 ACF2-JS-000040 IBM z/OS JES2 system commands must be protected in accordance with security requirements. (Manual)

Level: CAT II

Review the GSO definitions. If CLASMAP defines OPERCMDS as anything other than
TYPE(OPR), replace OPR below with the appropriate three letters.
Review resource rules for TYPE(OPR).
Define the JES2.- resource is defined to the OPERCMDS class with a default access of
PREVENT and all access is logged.
Define access to JES2 system commands defined in the JES2 system commands
defined in the table in the IBM JES2 Initialization and Tuning Guide entitled 'JES2
commands with profile names and minimum required authority' is restricted to the
appropriate personnel (e.g., operations staff, systems programming personnel, general
users).
Define access to specific JES2 system commands is logged as indicated in the table
JES2 system commands defined in the table in the IBM JES2 Initialization and Tuning
Guide titled "JES2 commands with profile names and minimum required authority".
Assure that elevated access is logged.
Some ACF2 Examples:
$KEY(JES2) TYPE(OPR)
CANCEL.BAT UID(oper) SERVICE(READ,UPDATE) LOG
DISPLAY.JOB UID(*) SERVICE(READ) LOG
START.INITIATOR UID(oper) SERVICE(DELETE) LOG
START.LINE UID(oper) SERVICE(DELETE) LOG
STOP.INITIATOR UID(oper) SERVICE(DELETE) LOG
STOP.LINE UID(oper) SERVICE(DELETE) LOG
• UID(*) PREVENT

## 1.117 ACF2-JS-000050 IBM z/OS JES2 spool resources must be controlled in accordance with security requirements. (Manual)

Level: CAT II

Configure JESSPOOL resources as defined below.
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
The CLASMAP defines JESSPOOL as TYPE(SPL).
Example:
SHOW CLASMAP
By default a user has access only to that user's own JESSPOOL resources. However,
situations exist where a user legitimately requires access to jobs that run under another
user's userid. In particular, if a user routes SYSOUT to an external writer, the external
writer should have access to that user's SYSOUT.
The localnodeid. resource will be restricted to only system programmers, operators, and
automated operations personnel with access to allow all SERVICEs or any combination
of SERVICE(READ, UPDATE, DELETE, ADD). All access will be logged. (localnodeid.
resource includes all generic and/or masked permissions, example: localnodeid.-.-,
localnodeid.-, etc)
Example:
SET R(SPL)
$KEY(localnode) TYPE(SPL)
• UID(sysprgmr) SERVICE(UPDATE,READ) LOG
• UID(*) PREVENT
The JESSPOOL localnodeid.userid.jobname.jobid.dsnumber.name, whether generic
and/or masked, can be made available to users, when approved by the ISSO. Access
will be identified at the minimum access for the user to accomplish the users function,
SERVICE(READ, UPDATE, DELETE, ADD). All access will be logged. An example is
team members within a team, providing the capability to view, help, and/or debug other
team member jobs/processes. If frequent situations occur where users working on a
common project require selective access to each other's jobs, then the installation may
delegate to the individual users the authority to grant access, but only with the approval
of the ISSO.
Example:
SET R(SPL)
$KEY(localnode) TYPE(SPL)
UMO- UID(UML03IGUSRZSS***UMO) SERVICE(UPDATE,READ) LOG
• UID(*) PREVENT
If IBM's SDSF product is installed on the system, resources defined to the JESSPOOL
resource class control functions related to jobs, output groups, and SYSIN/SYSOUT
data sets on various SDSF panels.
CSSMTP will not be granted to the JESSPOOL resource of the high level "node." or
"localnodeid.". CSSMTP can have access to the specific approved JESSPOOL
resources, minimally qualified to the node.userid. and all access will be logged. This will
ensure system records who (userid) sent traffic to CSSMTP, when and what
job/process.
Spooling products users (CA-SPOOL, CA View, etc) will be restricted to
localnodeid.userid.jobname.jobid.dsnumber.name, whether generic and/or masked
when approved by the ISSO. Logging of access is not required.
The ISSO will review JESSPOOL resource rules. If a rule has been determined not to
have been used within the last two years, the rule must be removed.

## 1.118 ACF2-JS-000060 IBM z/OS JES2 output devices must be properly controlled for Classified Systems. (Manual)

Level: CAT II

Configure the access authorization for resources defined to the WRITER resource class
to be restricted to the operators and system programmers on a classified system only.
Define resources in the ACP's respective WRITER class for each of the following output
destinations:
JES2.LOCAL.devicename
JES2.LOCAL.OFFn.*
JES2.LOCAL.OFFn.JT
JES2.LOCAL.OFFn.ST
JES2.LOCAL.PRTn
JES2.LOCAL.PUNn
JES2.NJE.nodename
JES2.RJE.devicename
The resource definition will be generic if all of the resources of the same type have
identical access controls (e.g., if all off load transmitters are equivalent). If all users are
permitted to route output to a specific destination, the resource controlling it may be
defined with a default access of either NONE or READ. Otherwise it will be defined with
a default access of NONE.

## 1.119 ACF2-JS-000070 IBM z/OS JES2 output devices must be controlled in accordance with the proper security requirements. (Manual)

Level: CAT II

NOTE: If CLASMAP defines WRITER as anything other than TYPE(WTR), replace
WTR below with the appropriate three letters.
Configure the WRITER resource class (i.e., TYPE(WTR)) as follows with:
JES2.- (backstop profile)
JES2.LOCAL.OFFn.- (spool offload transmitter)
JES2.LOCAL.OFFn.ST (spool offload SYSOUT transmitter)
JES2.LOCAL.OFFn.JT (spool offload job transmitter)
JES2.LOCAL.PRTn (local printer)
JES2.LOCAL.PUNn (local punch)
JES2.NJE.nodename (NJE node)
JES2.RJE.Rnnnn.PRm (remote printer)
JES2.RJE.Rnnnn.PUm (remote punch)
Ensure the following items are in effect:
The JES2.- resource is defined to the WRITER resource class with a default access of
PREVENT.
The other resources mentioned above are protected by generic and/or fully qualified
rules defined to the WRITER resource class with a default access of PREVENT.
NOTE: A default access of READ is allowed for output destinations that are permitted to
route output for all users. Currently, there is no guidance on which output destinations
are appropriate for a default access of READ. However, common sense should prevail
during the analysis. For example, a default access of READ would typically be
inappropriate for RJE, NJE, and offload output destinations.
Examples:
$KEY(JES2) TYPE(WTR)
LOCAL.OFF- UID() PREVENT
LOCAL.OFF-.JT UID() PREVENT
LOCAL.OFF-.ST UID(oper) SERVICE(READ) ALLOW
LOCAL.OFF-.ST UID(sysprgmr) SERVICE(READ) ALLOW
LOCAL.OFF-.ST UID(seca) SERVICE(READ) ALLOW
LOCAL.OFF-.ST UID() PREVENT
LOCAL.PRT- UID() SERVICE(READ) ALLOW
LOCAL.PUN- UID() PREVENT
NJE.- UID() SERVICE(READ) ALLOW
RJE.- UID(sysprgmr) SERVICE(READ) ALLOW
RJE.- UID(*) PREVENT
• UID(*) PREVENT

## 1.120 ACF2-JS-000080 IBM z/OS JES2 input sources must be controlled in accordance with the proper security requirements. (Manual)

Level: CAT II

NOTE: If CLASMAP defines JESINPUT as anything other than TYPE(INP), replace INP
below with the appropriate three letters.
Configure resources in the JESINPUT resource class (i.e., TYPE(INP)) granting read
access to authorized users for each of the following input resources:
INTRDR (internal reader for batch jobs)
nodename (NJE node)
OFFn.- (spool offload receiver)
OFFn.JR (spool offload job receiver)
OFFn.SR (spool offload SYSOUT receiver)
Rnnnn.RDm (RJE workstation)
RDRnn (local card reader)
STCINRDR (internal reader for started tasks)
TSUINRDR (internal reader for TSO logons)
The resource definition will be generic if all of the resources of the same type have
identical access controls (e.g., if all off load receivers are equivalent). The default
access will be NONE except for sources that are permitted to submit jobs for all users.
Those resources may be defined as either NONE or READ.
Nodename is the NAME parameter value specified on the NODE statement. Review the
JES2 parameters for NJE node definitions by searching for NODE( in the JES2
parameters.
OFFn, where n is the number of the offload receiver. Determine the numbers by
searching for OFF( in the JES2 parameters.
Rnnnn.RDm, where nnnn is the number of the remote workstation and m is the number
of the reader. Determine the numbers by searching for .RD in the JES2 parameters.
RDRnn, where nn is the number of the reader. Determine the numbers by searching for
RDR( in the JES2 parameters.
Ensure the following items are in effect:
The CLASMAP record defines the JESINPUT resource class.
Example:
SHOW CLASMAP
The resources mentioned in (b) are protected by generic and/or fully qualified rules
defined to the JESINPUT resource class.
A default access of PREVENT is specified for all resources.
NOTE: A default access of READ is allowed for input sources that are permitted to
submit jobs for all users. Currently, there is no guidance on which input sources are
appropriate for a default access of READ. However, common sense should prevail
during the analysis. For example, a default access of READ would typically be
inappropriate for RJE, NJE, offload, and STC input sources.
Examples:
$KEY(STCINRDR) TYPE(INP)
• UID(*) PREVENT
$KEY(TSUINRDR) TYPE(INP)
• UID(*) PREVENT
$KEY(RDR*****) TYPE(INP)
$MEMBER(RDR#####)
• UID(*) PREVENT
$KEY(OFF*****) TYPE(INP)
$MEMBER(OFF#####)
JR UID(oper) SERVICE(READ)
JR UID() PREVENT
SR UID(oper) SERVICE(READ)
SR UID() PREVENT
• UID(oper) SERVICE(READ)
• UID(*) PREVENT

## 1.121 ACF2-JS-000090 IBM z/OS Surrogate users must be controlled in accordance with proper security requirements. (Manual)

Level: CAT II

All executionuserid.SUBMIT resources defined to the SURROGAT resource class
specify a default of no access; all resource access is logged (at the discretion of the
ISSM/ISSO scheduling tasks may be exempted) and access authorization is restricted
to the minimum number of personnel required for running production jobs.
Ensure the CLASMAP defines SURROGAT as TYPE(SUR).
NOTE: If CLASMAP defines SURROGAT as anything other than TYPE(SUR), replace
SUR below with the appropriate three letters.
Ensure the following items are in effect:
All executionlogonid.SUBMIT resources defined to the SURROGAT class specify a
default access of PREVENT.
All resource access is logged except for scheduling tasks.
Access authorization is restricted to scheduling tools, started tasks, or other system
applications required for running production jobs.
Other users may have minimal access required for running production jobs with
documentation properly approved and filed with the site security official (ISSM or
equivalent).
Consider the following recommendations when implementing security for
Executionuserid.SUBMIT resources:
Keep the use of Executionuserid.SUBMIT resources outside of those granted to the
scheduling software to a minimum number of individuals.
The simplest configuration is to only use Executionuserid.SUBMIT for the appropriate
Scheduling task/software for production scheduling purposes as documented.
Temporary Cross Authorization of the production batch ACID to the scheduling tasks
may be allowed for a period for testing by the appropriate specific production Support
Team members. Authorization, eligibility, and test period is determined by site policy.
Access authorization is restricted to the minimum number of personnel required for
running production jobs. However, Executionuserid.SUBMIT usage should not become
the default for all jobs submitted by individual userids (i.e., system programmer must
use their assigned individual userids for software installation, duties, whereas using a
Executionuserid.SUBMIT resource would normally be for scheduled batch production
only and as such must normally be limited to the scheduling task such as CONTROLM)
and not granted as a normal daily basis to individual users.
Example:
$KEY(SRR) TYPE(SUR)
SUBMIT UID(*STCCONTROLM) ALLOW
• UID(*) PREVENT

## 1.122 ACF2-JS-000100 IBM z/OS RJE workstations and NJE nodes must be defined to the FACILITY resource class. (Manual)

Level: CAT II

Ensure associate LOGONIDs exist for all RJE/NJE sources and review the
authorizations for these remote facilities. Develop a plan of action and implement the
changes as required by the z/OS STIG.

## 1.123 ACF2-OS-000010 The IBM z/OS BPX.SMF resource must be properly configured. (Manual)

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

## 1.124 ACF2-OS-000030 IBM z/OS Inapplicable PPT entries must be invalidated. (Manual)

Level: CAT II

Review the PPT and define all entries associated with non-existent or inapplicable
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
• The product and release for which the PPT entry was made
• The last date this entry was reviewed to authenticate status
• The reason the module's privileges are being revoked

## 1.125 ACF2-OS-000040 The IBM z/OS system administrator (SA) must develop a process notify appropriate personnel when accounts are removed. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
removed.

## 1.126 ACF2-OS-000050 The IBM z/OS system administrator (SA) must develop a process notify appropriate personnel when accounts are modified. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
modified.

## 1.127 ACF2-OS-000060 The IBM z/OS system administrator (SA) must develop a process notify appropriate personnel when accounts are deleted. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
deleted.

## 1.128 ACF2-OS-000070 The IBM z/OS system administrator (SA) must develop a process notify appropriate personnel when accounts are created. (Manual)

Level: CAT II

Develop a documented process to notify appropriate personnel when accounts are
created.

## 1.129 ACF2-OS-000080 IBM z/OS Required SMF data record types must be collected. (Manual)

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

## 1.130 ACF2-OS-000090 IBM z/OS special privileges must be assigned on an as-needed basis to LOGONIDs associated with STCs and LOGONIDs that need to execute TSO in batch. (Manual)

Level: CAT II

Review all Logonids for the following and ensure that only authorized users with
justification are given access to the privileges.
The ACCTPRIV privilege is restricted for used to the domain level security personnel
(ISSO/ISSM).
The CONSOLE and OPERATOR privileges are restricted to authorized systems
personnel (e.g., systems programming personnel, operations staff, etc).
The MOUNT privilege is restricted to DASD batch users only on an as-needed basis to
execute TSO in batch.
Ensure that all privileges are kept to a minimum and are controlled and documented.

## 1.131 ACF2-OS-000100 IBM z/OS must specify SMF data options to assure appropriate activation. (Manual)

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
to specify SMF record type collection. However, at a minimum all record types listed.

## 1.132 ACF2-OS-000110 IBM z/OS SMF collection files (system MANx data sets or LOGSTREAM DASD) must have storage capacity to store at least one weeks worth of audit data. (Manual)

Level: CAT II

Make sure output file and dump procedures allow storage capacity to store one week's
worth of audit data.

## 1.133 ACF2-OS-000120 IBM z/OS system administrators must develop an automated process to collect and retain SMF data. (Manual)

Level: CAT II

The ISSO will ensure that an automated process is in place to collect SMF data.
Review SMF data collection and retention processes. Verify processes are
automatically started to dump SMF collection files immediately upon their becoming full.
To ensure that all SMF data is collected in a timely manner, and to reduce the risk of
data loss, the site will ensure that automated mechanisms are in place to collect and
retain all SMF data produced on the system. Dump the SMF files (MANx) in systems
based on the following guidelines:
Dump each SMF file as it fills up during the normal course of daily processing.
• Dump all remaining SMF data at the end of each processing day, or
• Establish a process using Audit logging.

## 1.134 ACF2-OS-000130 IBM z/OS BUFUSEWARN in the SMFPRMxx must be properly set. (Manual)

Level: CAT II

Configure the BUFUSEWARN statement in SMFPRMxx to 75 (75%) or less.

## 1.135 ACF2-OS-000140 IBM z/OS NOBUFFS in SMFPRMxx must be properly set (Default is MSG). (Manual)

Level: CAT II

Configure NOBUFFS to HALT unless availability is an overriding concern then
NOBUFFS can be set to MSG.

## 1.136 ACF2-OS-000150 IBM z/OS SNTP daemon (SNTPD) permission bits must be properly configured. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
configure the UNIX permission bits and user audit bits on the SNTPD to conform to the
specifications below:
/usr/sbin/sntpd 1740 faf

## 1.137 ACF2-OS-000160 IBM z/OS SNTP daemon (SNTPD) must be active. (Manual)

Level: CAT II

Obtain a copy of this sample procedure from SEZAINST and store it in one of the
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

## 1.138 ACF2-OS-000170 IBM z/OS PARMLIB CLOCKxx must have the Accuracy PARM coded properly. (Manual)

Level: CAT II

Define the CLOCKxx statement to include the ACCURACY parm set to "1000".

## 1.139 ACF2-OS-000180 IBM z/OS SMF collection files (i.e., SYS1.MANx) access must be limited to appropriate users and/or batch jobs that perform SMF dump processing. (Manual)

Level: CAT II

Ensure that WRITE or greater authority to SMF collection files is limited to only systems
programming staff and and/or batch jobs that perform SMF dump processing, access
can be granted to others as determined by ISSM.
Ensure that read access is limited to auditors.
READ access may be granted to others as determined by the ISSM.
Ensure the accesses are being logged.
Ensure that all (i.e., failures and successes) WRITE and/or ALLOCATE access are
logged.
Ensure read access failures are logged.

## 1.140 ACF2-OS-000200 IBM z/OS PASSWORD data set and OS passwords must not be used. (Manual)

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

## 1.141 ACF2-OS-000210 IBM z/OS must configure system waittimes to protect resource availability based on site priorities. (Manual)

Level: CAT II

Configure the SMFPRMxx JWT to "15" minutes for classified systems.
The JWT parameter can be greater than 15 minutes if the system is processing
unclassified information and the following items are reviewed.
If a session is not terminated, but instead is locked out after 15 minutes of inactivity, a
process must be in place that requires user identification and authentication before the
session is unlocked. Session lock-out will be implemented through system controls or
terminal screen protections.
A system's default time for terminal lock-out or session termination may be lengthened
to 30 minutes at the discretion of the ISSM or ISSO. The ISSM and/or ISSO will
maintain the documentation for each system with a time-out adjusted beyond the 15-
minute recommendation to explain the basis for this decision.
The ISSM and/or ISSO may set selected userids to have a time-out of up to 60 minutes
in order to complete critical reports or transactions without timing out. Each exception
must meet the following criteria:
The time-out exception cannot exceed 60 minutes. A letter of justification fully
documenting the user requirement(s) must be submitted and approved by the site ISSM
or ISSO. In addition, this letter must identify an alternate means of access control for the
terminal(s) involved (e.g., a room that is locked at all times, a room with a cipher lock to
limit access, a password protected screen saver set to 30 minutes or less, etc). The
requirement must be revalidated on an annual basis.
Configure any TWT and or SWT to be equal or less than the JWT.

## 1.142 ACF2-OS-000220 IBM z/OS Emergency LOGONIDs must be properly defined. (Manual)

Level: CAT II

Ensure that Emergency Logonids use these fields to enforce restrictions for Emergency
logonids.
Two classes of emergency logonids may exist. The following privileges and
specifications will be used for these logonids:
Note: Only the emergency logonid with the security administration logonid attributes is
required.
(1) For emergency IDs with the ability to access and update all system data sets, but
which do not have security administration privileges:
NOFSRETAIN
JCL
JOB
MONITOR
NON CNCL (Will force logging of all activity.)
TSO
TSOPROC(xxxxxxxx)
TSOACCT(none)
Example:
SET LID
INSERT logonid NOFSRETAIN JCL JOB MONITOR NON-CNCL TSO
TSOPRC(xxxxxxxx) TSOACCT(none)
(2) For emergency IDs with security administration privileges, but which cannot access
and update system data sets:
ACCOUNT
NOFSRETAIN
JCL
JOB
MONITOR
NONON CNCL
RULEVLD
RSRCVLD
SECURITY
TSO
TSOPROC(xxxxxxxx)
TSOACCT(none)
Example:
SET LID
INSERT logonid ACCOUNT NOFSRETAIN JCL JOB MONITOR RULEVLD RSRCVLD
NONON-CNCL SECURITY TSO TSOPRC(xxxxxxxx) TSOACCT(none)
If no emergency logonids are in use on the system, develop and document a procedure
to manage emergencies access to the system.

## 1.143 ACF2-OS-000240 IBM z/OS Policy Agent must employ a deny-all, allow-by-exception firewall policy for allowing connections to other systems. (Manual)

Level: CAT II

Develop a policy application and policy agent to employ a deny-all, allow-by-exception
firewall policy for allowing connections to other systems.

## 1.144 ACF2-OS-000250 Unsupported IBM z/OS system software must not be installed and/or active on the system. (Manual)

Level: CAT I

For all products that meet the following criteria:
• Uses authorized and restricted z/OS interfaces by utilizing Authorized Program
Facility (APF) authorized modules or libraries.
• Require access to system data sets or sensitive information or requires special or
privileged authority to run.
The ISSO will ensure that unsupported system software for the products in the above
category is removed or upgraded prior to a vendor dropping support.
Authorized software which is NO longer supported is a CAT I vulnerability. The
customer and site will be given six months to mitigate the risk, come up with a
supported solution, or obtain a formal letter approving such risk/software.

## 1.145 ACF2-OS-000260 IBM z/OS must not allow non-existent or inaccessible LINKLIST libraries. (Manual)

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
Support will remove all non-existent libraries. The ISSO should modify and/or delete the
rules associated with these libraries.

## 1.146 ACF2-OS-000270 IBM z/OS must not allow non-existent or inaccessible Link Pack Area (LPA) libraries. (Manual)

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
On a semiannual basis, Software Support should review the volume serial numbers,
and should verify them in accordance with the system catalog. Software Support will
remove all non-existent libraries. The ISSO should modify and/or delete the rules
associated with these libraries.

## 1.147 ACF2-OS-000280 IBM z/OS must not have inaccessible APF libraries defined. (Manual)

Level: CAT II

Review the entire list of APF authorized libraries and remove those that are no longer
valid designations.

## 1.148 ACF2-OS-000290 IBM z/OS LNKAUTH=APFTAB must be specified in the IEASYSxx member(s) in the currently active parmlib data set(s). (Manual)

Level: CAT II

Configure LNKAUTH=APFTAB in the IEASYS00 member of PARMLIB.

## 1.149 ACF2-OS-000310 Duplicated IBM z/OS sensitive utilities and/or programs must not exist in APF libraries. (Manual)

Level: CAT II

Review and ensure that duplicate sensitive utility(ies) and/or program(s) do not exist in
APF-authorized libraries. Identify all versions of the sensitive utilities contained in APF-
authorized libraries listed in the above check. In cases where duplicates exist, ensure
no exposure has been created and written justification has been filed with the ISSO.
Comparisons among all the APF libraries will be done to ensure that an exposure is not
created by the existence of identically named modules. Address any sensitive utility
concerns so that the function can be restricted as required.

## 1.150 ACF2-OS-000320 IBM z/OS must properly configure CONSOLxx members. (Manual)

Level: CAT II

Configure the "DEFAULT" statement to specify "LOGON(REQUIRED)" so that all
operators are required to log on prior to entering z/OS system commands. At the
discretion of the ISSO, "LOGON(AUTO)" may be used. If "LOGON(AUTO)" is used
assure that the console userids are defined with minimal access.
Configure each "CONSOLE" statement to specify an explicit console NAME. And that
"AUTH(INFO)" is specified, this also including extended MCS consoles.
"AUTH(MASTER)" may be specified for systems console.
Note: The site should be able to determine the system consoles. However, it is
imperative that the site adhere to the "DEFAULT" statement requirement.

## 1.151 ACF2-OS-000330 IBM z/OS must use ICSF or SAF Key Rings for key management. (Manual)

Level: CAT II

Define all Keys/Certificates to ICSF or the security database. Remove any .kdb and .jks
files.

## 1.152 ACF2-OS-000340 The IBM z/OS systems requiring data at rest protection must properly employ IBM DS8880 or equivalent hardware solutions for full disk encryption. (Manual)

Level: CAT I

Employ IBM's DS8880 hardware or equivalent hardware solutions to ensure full disk
encryption.

## 1.153 ACF2-OS-000350 IBM z/OS sensitive and critical system data sets must not exist on shared DASD. (Manual)

Level: CAT II

Configure all identified volumes of shared DASD to bel valid within the following.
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
access to the shared volume(s), thereby protecting the data set(s) whether the data
set(s) are used or not used on the systems that have the shared volume(s) available to
them.

## 1.154 ACF2-OS-000360 IBM z/OS Policy agent must contain a policy that protects against or limits the effects of Denial of Service (DoS) attacks by ensuring the operating system is implementing rate-limiting measures on impacted network interfaces. (Manual)

Level: CAT II

Develop Policy application and policy agent to protect against or limit the effects of
denial-of-service (DoS) attacks by ensuring the operating system is implementing rate-
limiting measures on impacted network interfaces.

## 1.155 ACF2-OS-000370 IBM z/OS Policy agent must contain a policy that manages excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of Denial of Service (DoS) attacks. (Manual)

Level: CAT II

Develop Policy application and Policy agent to manage excess capacity.

## 1.156 ACF2-OS-002240 IBM z/OS must employ a session manager to manage retaining a users session lock until that user reestablishes access using established identification and authentication procedures. (Manual)

Level: CAT II

Configure the session manager to retain a user's session lock until that user
reestablishes access using established identification and authentication procedures.

## 1.157 ACF2-OS-002330 IBM z/OS system administrator must develop a procedure to notify designated personnel if baseline configurations are changed in an unauthorized manner. (Manual)

Level: CAT II

Develop a procedure to notify designated personnel if baseline configurations are
changed in an unauthorized manner.

## 1.158 ACF2-OS-002350 IBM z/OS must employ a session manager that conceal, via the session lock, information previously visible on the display with a publicly viewable image. (Manual)

Level: CAT II

Configure the session manager to conceal, via the session lock, information previously
visible on the display with a publicly viewable image.

## 1.159 ACF2-OS-002360 IBM z/OS must employ a session manager to manage session lock after a 15-minute period of inactivity. (Manual)

Level: CAT II

Configure the session manager to initiate a session lock after a 15-minute period of
inactivity.

## 1.160 ACF2-OS-002370 The IBM z/OS system administrator (SA) must develop a procedure to automatically remove or disable temporary user accounts after 72 hours. (Manual)

Level: CAT II

Develop a procedure to automatically remove or disable temporary user accounts after
72 hours.

## 1.161 ACF2-OS-002380 IBM z/OS system administrator must develop a procedure to automatically remove or disable emergency accounts after the crisis is resolved or 72 hours. (Manual)

Level: CAT II

Develop a procedure to remove or disable emergency user accounts after the crisis is
resolved or 72 hours.

## 1.162 ACF2-OS-002390 IBM z/OS system administrator must develop a procedure to notify system administrators (SAs) and information system security officers (ISSOs) of account enabling actions. (Manual)

Level: CAT II

Develop and document a procedure to notify SAs and ISSOs of account enabling
actions.

## 1.163 ACF2-OS-002420 IBM z/OS system administrator must develop a procedure to remove all software components after updated versions have been installed. (Manual)

Level: CAT II

Develop a procedure to remove all software components after updated versions have
been installed.

## 1.164 ACF2-OS-002430 IBM z/OS system administrator must develop a procedure to shut down the information system, restart the information system, and/or notify the system administrator when anomalies in the operation of any security functions are discovered. (Manual)

Level: CAT II

Develop a procedure to shut down the information system, restart the information
system, and/or notify the system administrator when anomalies occur.

## 1.165 ACF2-OS-002440 IBM z/OS must employ a session manager configured for users to directly initiate a session lock for all connection types. (Manual)

Level: CAT II

Configure the session manage to allow users to directly initiate a session lock for all
connection types.

## 1.166 ACF2-OS-002470 ACF2 system administrator must develop a procedure to disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Manual)

Level: CAT II

Develop a procedure to disable account identifiers (individuals, groups, roles, and
devices) after 35 days of inactivity.

## 1.167 ACF2-OS-003430 IBM z/OS system administrator must develop a procedure to offload SMF files to a different system or media than the system being audited. (Manual)

Level: CAT II

Develop a procedure to offload SMF files to a different system or media than the system
being audited.

## 1.168 ACF2-SH-000010 IBM z/OS SMF recording options for the SSH daemon must be configured to write SMF records for all eligible events. (Manual)

Level: CAT II

Configure the SERVERSMF statement in the SSH Daemon configuration file to
TYPE119_U83.

## 1.169 ACF2-SH-000030 IBM z/OS SSH daemon must be configured with the Department of Defense (DoD) logon banner. (Manual)

Level: CAT II

Configure the banner statement to a file that contains the Department of Defense (DoD)
logon banner.
Ensure that the contents of the file specified on the banner statement contain a logon
banner.
The banner below is mandatory and deviations are not permitted except as authorized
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
product are private and confidential. See User Agreement for details."

## 1.170 ACF2-SH-000040 IBM z/OS SSH daemon must be configured to only use the SSHv2 protocol. (Manual)

Level: CAT I

Edit the sshd_config file and set the "Protocol" setting to "2".

## 1.171 ACF2-SH-000050 IBM z/OS SSH daemon must be configured to use a FIPS 140-2 compliant cryptographic algorithm. (Manual)

Level: CAT I

Edit the SSH daemon configuration and remove any ciphers not starting with "aes". If
necessary, add a "Ciphers" line using FIPS 140-2 compliant algorithms.
Configure for message authentication to MACs "hmac-sha1" or greater.
Edit the z/OS-specific sshd server system-wide configuration file configuration as
follows:
FIPSMODE=YES
CiphersSource=ICSF
MACsSource=ICSF

## 1.172 ACF2-SL-000010 IBM z/OS permission bits and user audit bits for HFS objects that are part of the Syslog daemon component must be configured properly. (Manual)

Level: CAT II

With the assistance of a systems programmer with UID(0) and/or SUPERUSER access,
review the UNIX permission bits and user audit bits on the HFS directories and files for
the Syslog daemon. Ensure they conform to the specifications in the SYSLOG Daemon
HFS Object Security Settings table below.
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
//SYSLOGD EXEC PGM=SYSLOGD,REGION=30M,TIME=NOLIMIT
//PARM='POSIX(ON) ALL31(ON)/ -f /etc/syslogd.conf'
//SYSLOGD EXEC PGM=SYSLOGD,REGION=30M,TIME=NOLIMIT
//PARM='POSIX(ON) ALL31(ON) /-f //''SYS1.TCPPARMS(SYSLOG)'''
The following commands can be used (from a user account with an effective UID(0)) to
update the permission bits and audit bits:
chmod 1740 /usr/lpp/tcpip/sbin/syslogd
chaudit rwx=f /usr/lpp/tcpip/sbin/syslogd
chmod 0744 /etc/syslog.conf
chaudit w=sf,rx+f /etc/syslog.conf
chmod 0744 /log_dir/log_file
chaudit rwx=f /log_dir/log_file

## 1.173 ACF2-SL-000020 IBM z/OS Syslog daemon must be started at z/OS initialization. (Manual)

Level: CAT II

Review the files used to initialize tasks during system IPL (e.g., /etc/rc, SYS1.PARMLIB,
any Job scheduler definitions) to ensure the Syslog daemon is automatically started
during z/OS system initialization.
It is important that syslogd be started during the initialization phase of the z/OS system
to ensure that significant messages are not lost. As with other z/OS UNIX daemons,
there is more than one way to start SYSLOGD. It can be started as a process in the
/etc/rc file or as a z/OS started task.

## 1.174 ACF2-SL-000030 IBM z/OS Syslog daemon must be properly defined and secured. (Manual)

Level: CAT II

Define the Syslog daemon logonid as SYSLOGD with the STC attribute.
To set up and use as an MVS Started Proc, the following sample commands are
provided:
SET LID
INSERT SYSLOGD NAME(SYSLOGD STC) GROUP(stctcpx) STC
The SYSLOGD userid has UID(0), HOME('/'), and PROGRAM('/bin/sh') specified in the
OMVS segment.
SET PROFILE(USER) DIVISION(OMVS)
INSERT SYSLOGD UID(0) HOME(/) PROGRAM(/bin/sh)
F ACF2,REBUILD(USR),CLASS(P)
If /etc/rc is used to start the Syslog daemon ensure that the _BPX_JOBNAME and BPX
USERID environment variables are assigned a value of SYSLOGD.

## 1.175 ACF2-SM-000010 IBM z/OS DFSMS resource class(es) must be defined to the GSO CLASMAP record in accordance with security requirements. (Manual)

Level: CAT II

Define the GSO CLASMAP record with the following definitions:
MGMTCLAS
STORCLAS
Ensure both resource classes above are defined uniquely.
Example:
SHOW SAFDEF
SET CONTROL(GSO)
INSERT CLASMAP.MGMTCLAS RESOURCE(MGMTCLAS) RSRCTYPE(MGM)
ENTITYTLN(8)
INSERT CLASMAP.STORCLAS RESOURCE(STORCLAS) RSRCTYPE(STR)
ENTITYTLN(8
F ACF2,REFRESH(ALL)

## 1.176 ACF2-SM-000020 IBM z/OS DFSMS Program Resources must be properly defined and protected. (Manual)

Level: CAT II

Note: The resource type, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource type, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.
Refer to the chapter titled "Protecting the Storage Management Subsystem" in the IBM
z/OS DFSMSdfp Storage Administration Guide.
Use SMS Program Resources tables to determine the resources, access requirements
for SMS Program Resources. Ensure the guidelines for the resource type, resources,
and/or generic equivalent specified.
The ACF2 resources as designated in the above table are defined with a default access
of PREVENT.
The ACF2 resource access authorizations restrict access to the appropriate personnel
as designated in the above tables.
The following commands are provided as a sample for implementing resource controls:
$KEY(ACBFUTO2) TYPE(PGM)
UID(********) ALLOW
UID(*) PREVENT
F ACF2,REBUILD(PGM)

## 1.177 ACF2-SM-000030 IBM z/OS DFSMS control data sets must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure DFSMS control data sets to restrict UPDATE or ALLOCATE access to
system programmers responsible for DASD management. Justification is required for
any additional access.
Review the SYS1.PARMLIB(IGDSMSxx) data set to identify the fully qualified file
names for the following SMS data sets:
Source Control Data Set (SCDS)
Active Control Data Set (ACDS)
Communications Data Set (COMMDS)
Automatic Class Selection Routine Source Data Sets (ACS)
ACDS Backup
COMMDS Backup
Define ACF2 data set rules for the SCDS, ACDS, COMMDS, and ACS data sets to
restrict UPDATE and ALLOCATE access to only systems programming personnel.
Note: At the discretion of the ISSM, DASD administrators are allowed UPDATE access
to the control data sets.
Example:
$KEY(S3D)
$PREFIX(SYS3)
DFSMS.MVA.ACDS UID(uuuuuuuu) R(A) W(L) A(L) E(A)

## 1.178 ACF2-SM-000040 IBM z/OS DFMSM resource class(es)must be defined to the GSO SAFDEF record in accordance with security requirements. (Manual)

Level: CAT II

Define the GSO SAFDEF record with the following definitions:
FACILITY
PROGRAM
Ensure both resource classes above are defined.
Example:
SHOW SAFDEF
SET C(GSO)
INSERT SAFDEF.FAC FUNCRET(4) FUNCRSN(0) ID(FACILITY) MODE(GLOBAL)
RACROUTE(REQUEST=AUTH CLASS=FACILITY) RETCODE(4)
F ACF2,REFRESH(ALL)

## 1.179 ACF2-SM-000050 IBM z/OS DFSMS resources must be protected in accordance with the proper security requirements. (Manual)

Level: CAT II

Configure access requirements for SMS Resources as follows. Define the guidelines to
ensure the resource type, resources, and/or generic equivalent are followed.
(Note: The resource type, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource type, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.)
The ACF2 resources are defined with a default access of PREVENT.
Ensure that the following items are in effect:
Ensure that no access is given to the high-level STGADMIN resource.
Example:
$KEY(STGADMIN) TYPE(FAC)
• UID(*) PREVENT
Ensure no access is given to resource
STGADMIN.IGG.CATALOG.SECURITY.CHANGE.
Example:
$KEY(STGADMIN) TYPE(FAC)
IGG.STGADMIN.IGG.CATALOG.SECURITY.CHANGE-UID(*) PREVENT
Note: the resource STGADMIN.IGG.CATALOG.SECURITY.CHANGE can be defined
with read access for migration purposes. If it is a detailed migration plan must be
documented and filed with the ISSM that determines a definite migration period. All
access must be logged. At the completion of migration this resource must be configured
with access = PREVENT
The STGADMIN.DPDSRN.olddsname is restricted to System Programmers and all
access is logged.
Example:
$KEY(STGADMIN) TYPE(FAC)
DPDSRN.- UID(sysprgmr) SERVICE(READ) LOG
DPDSRN.- UID(*) PREVENT
The STGADMIN.IGD.ACTIVATE.CONFIGURATION is restricted to System
Programmers and all access is logged.
Example:
$KEY(STGADMIN) TYPE(FAC)
IGD.ACTIVATE.CONFIGURATION UID(sysprgmr) SERVICE(READ) LOG
IGD.ACTIVATE.CONFIGURATION UID(*) PREVENT
The STGADMIN.IGG.DEFDEL.UALIAS is restricted to System Programmers and
Security personnel and all access is logged.
Example:
$KEY(STGADMIN) TYPE(FAC)
IGG.DEFDEL.UALIAS UID(seca) SERVICE(READ) LOG
IGG.DEFDEL.UALIAS UID(secd) SERVICE(READ) LOG
IGG.DEFDEL.UALIAS UID(sysprgmr) SERVICE(READ) LOG
IGG.DEFDEL.UALIAS UID(*) PREVENT
The following resources and prefixes may be available to the end-user.
STGADMIN.ADR.COPY.CNCURRNT
STGADMIN.ADR.COPY.FLASHCPY
STGADMIN.ADR.COPY.TOLERATE.ENQF
STGADMIN.ADR.DUMP.CNCURRNT
STGADMIN.ADR.DUMP.TOLERATE.ENQF
STGADMIN.ADR.RESTORE.TOLERATE.ENQF
STGADMIN.ARC.ENDUSER.
STGADMIN.IGG.ALTER.SMS
Example:
$KEY(STGADMIN) TYPE(FAC)
ADR.COPY.CNCURRNT.- UID(endusers) SERVICE(READ)
The following resource is restricted to Application Production Support Team members,
Automated Operations, DASD managers, and System programmers.
STGADMIN.IDC.DCOLLECT
Example:
$KEY(STGADMIN) TYPE(FAC)
IDC.DCOLLECT.- UID(apps) SERVICE(READ)
IDC.DCOLLECT.- UID(auto) SERVICE(READ)
IDC.DCOLLECT.- UID(dasb) SERVICE(READ)
IDC.DCOLLECT.- UID(dasd) SERVICE(READ)
IDC.DCOLLECT.- UID(sysprgmr) SERVICE(READ)
IDC.DCOLLECT.- UID(*) PREVENT
The following resources are restricted to Application Production Support Team
members, DASD managers, and System programmers.
STGADMIN.ARC.CANCEL
STGADMIN.ARC.LIST
STGADMIN.ARC.QUERY
STGADMIN.ARC.REPORT
STGADMIN.DMO.CONFIG
STGADMIN.IFG.READVTOC
STGADMIN.IGG.DELGDG.FORCE
Example:
$KEY(STGADMIN) TYPE(FAC)
ARC.CANCEL.- UID(apps) SERVICE(READ)
ARC.CANCEL.- UID(dasb) SERVICE(READ)
ARC.CANCEL.- UID(dasd) SERVICE(READ)
ARC.CANCEL.- UID(sysprgmr) SERVICE(READ)
ARC.CANCEL.- UID(*) PREVENT
The following resource prefixes, at a minimum, are restricted to DASD managers and
System programmers.
STGADMIN.ADR
STGADMIN.ANT
STGADMIN.ARC
STGADMIN.DMO
STGADMIN.ICK
STGADMIN.IDC
STGADMIN.IFG
STGADMIN.IGG
STGADMIN.IGWSHCDS
Example:
$KEY(STGADMIN) TYPE(FAC)
ADR. - UID(dasb) SERVICE(READ)
ADR.- UID(dasd) SERVICE(READ)
ADR.- UID(sysprgmr) SERVICE(READ)
ADR.- UID(*) PREVENT
The following Storage Administrator functions prefix is restricted to DASD managers
and System programmers and all access is logged.
STGADMIN.ADR.STGADMIN.
Example:
$KEY(STGADMIN) TYPE(FAC)
ADR.STGADMIN.- UID(dasb) SERVICE(READ) LOG
ADR.STGADMIN.- UID(dasd) SERVICE(READ) LOG
ADR.STGADMIN.- UID(sysprgmr) SERVICE(READ) LOG
ADR.STGADMIN.- UID(*) PREVENT

## 1.180 ACF2-SM-000060 IBM z/OS using DFSMS must properly specify SYS(x).PARMLIB(IGDSMSxx), SMS parameter settings. (Manual)

Level: CAT II

Configure the DFSMS-related PDS members and statements specified in the system
parmlib concatenation as outlined below:
Parameter Key
SMS
ACDS(ACDS data set name)
COMMDS(COMMDS data set name)

## 1.181 ACF2-SM-000070 IBM z/OS DFSMS control data sets must reside on separate storage volumes. (Manual)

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

## 1.182 ACF2-TC-000010 IBM z/OS PROFILE.TCPIP configuration statements for the TCP/IP stack must be coded properly. (Manual)

Level: CAT II

Configure the statements in the PROFILE.TCPIP file to conform to the specifications
below:
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
The SMFPARMS statement is not coded or commented out.
The DELETE statement is not coded or commented out for production systems.
The SMFCONFIG statement is coded with (at least) the FTPCLIENT and
TN3270CLIENT operands.
The TCPCONFIG and UDPCONFIG statements are coded with (at least) the
RESTRICTLOWPORTS operand.
TCPCONFIG coded with TTLS - Specifies that the AT-TLS function is activated for the
TCP/IP stack. The AT-TLS function provides invocation of System SSL in the TCP
transport layer of the stack.
Note: If AT-TLS is enabled, you must activate the SERVAUTH class, define the
INITSTACK resource profile, and permit users to it.
NOTE: If the INCLUDE statement is coded, the data set specified will be checked for
access authorization compliance.

## 1.183 ACF2-TC-000020 IBM z//OS must be configured to restrict all TCP/IP ports to ports, protocols, and/or services as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Configure TCP/IP PROFILE port definitions to adhere to ports, protocols, and/or
services, as defined in the Ports, Protocols, and Services Management (PPSM)
Category Assurance List (CAL) and vulnerability assessments.

## 1.184 ACF2-TC-000030 IBM z/OS TCP/IP resources must be properly protected. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for TCP/IP resources.
(Note: The resource class, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource class, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product's installation guide and can be site specific.)
The SERVAUTH resource class is mapped to the required resource type SER.
Ensure that the EZA, EZB, and IST resources are defined to the SERVAUTH resource
class with a default access of PREVENT.
If the product CSSMTP is on the system, no access is given to EZB.CSSMTP of the
SERVAUTH resource class. EZB.CSSMTP.sysname.writername.JESnode will be
specified and made available to the CSSMTP started task and authenticated users that
require access to use CSSMTP for email services.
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
$KEY(EZB) TYPE(SER)
• UID() PREVENT
CSSMTP. - UID() PREVENT
CSSMTP.sysname.writername.JESnode UID(authusers) SERVICE(READ)
ALLOW
FTP.- UID(authusers) SERVICE(READ) ALLOW
FTP.sysname.ftpstc.ACCESS.HFS UID(ftpprofile) SERVICE(READ) ALLOW
NETACCESS.- UID(authusers) SERVICE(READ) ALLOW
PORTACCESS.- UID(authusers) SERVICE(READ) ALLOW
STACKACCESS.- UID(authusers) SERVICE(READ) ALLOW
STACKACCESS.sysname.TCPIP UID(ftpprofile) SERVICE(READ) ALLOW
INITSTACK.- UID(authusers) SERVICE(READ) ALLOW
COMPILE 'ACF2.MVA.SER(EZB)' STORE
F ACF2,REBUILD(SER)

## 1.185 ACF2-TC-000040 IBM z/OS permission bits and user audit bits for HFS objects that are part of the Base TCP/IP component must be configured properly. (Manual)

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

## 1.186 ACF2-TC-000050 IBM z/OS data sets for the Base TCP/IP component must be properly protected. (Manual)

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

## 1.187 ACF2-TC-000060 IBM z/OS Configuration files for the TCP/IP stack must be properly specified. (Manual)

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
The systems programmer responsible for supporting ICS will ensure that the TCP/IP
started task's JCL specifies the PROFILE and SYSTCPD DD statements for the
PROFILE.TCPIP and TCPIP.DATA configuration files and TCP/IP started task's JCL
includes the RESOLVER_CONFIG variable, set to the name of the file specified on the
SYSTCPD DD statement.
Note:
If GLOBALTCPIPDATA is specified, any TCPIP.DATA statements contained in the
specified file or data set take precedence over any TCPIP.DATA statements found
using the appropriate environment's (native MVS or z/OS UNIX) search order.
If GLOBALTCPIPDATA is not specified, the appropriate environment's (Native MVS or
z/OS UNIX) search order is used to locate TCPIP.DATA.

## 1.188 ACF2-TC-000070 IBM z/OS Started tasks for the Base TCP/IP component must be defined in accordance with security requirements. (Manual)

Level: CAT II

Define the Started tasks for the Base TCP/IP component user accounts with the
following characteristics:
Named TCPIP or, in the case of multiple instances, prefixed with TCPIP
Defined with the STC, MUSASS, and NO-SMC attributes
z/OS UNIX attributes: UID(0), HOME directory '/', shell program /bin/sh
Named EZAZSSI
Defined with the STC attribute
z/OS UNIX attributes: UID(non-zero), HOME directory '/', shell program /bin/sh
Review the TCP/IP started task accounts, privileges, and access authorizations defined
to the ACP. Ensure they conform to the requirements as outlined below.
The following commands can be used to create the user accounts that are required for
the TCP/IP address space and the EZAZSSI started task:
SET LID
INSERT TCPIP NAME(TCPIP) GROUP(STCTCPX) STC MUSASS NO-SMC
INSERT EZAZSSI NAME(EZAZSSI) GROUP(STCTCPX) STC
SET PROFILE(USER) DIVISION(OMVS)
INSERT TCPIP UID(0) HOME(/) OMVSPGM(/bin/sh)
INSERT EZAZSSI UID(non-zero) HOME(/) OMVSPGM(/bin/sh)
F ACF2,REBUILD(USR),CLASS(P)
NOTE: At eTrust CA-ACF2 6.4 and above, the PROGRAM field in the user profile
record has been renamed to OMVSPGM.
The following additions to the indicated rule sets can be used to assign the privileges
that are required for the TCP/IP address space:
$KEY(BPX) TYPE(FAC)
...
DAEMON UID(TCPIP-uid) SERVICE(READ) ALLOW
If the z/OS host machine has hardware encryption installed and enabled, resources
owned by the Integrated Cryptographic Service Facility (ICSF) component have been
defined. The following rule set additions are required to allow the TN3270 Telnet Server
process to access the ICSF resources.
• $KEY(CSFCKI) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFCKM) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFDEC) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFENC) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFOWH) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFRNG) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFPKB) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFPKX) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFPKE) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFPKD) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFPKI) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFDSG) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
• $KEY(CSFDSV) TYPE(CSF)
• UID(TCPIP-uid) SERVICE(READ) ALLOW
The following operator commands are required to complete the updates:
F ACF2,REBUILD(FAC)
F ACF2,REBUILD(CSF)
These commands and definitions assume that the default type code for CSFSERV
resources is CSF.

## 1.189 ACF2-TC-000090 IBM z/OS TCPIP.DATA configuration statement must contain the DOMAINORIGIN or DOMAIN specified for each TCP/IP defined. (Manual)

Level: CAT II

Configure the TCPIP.DATA file to include the following:
DOMAINORIGIN/DOMAIN - Specifies the default domain name used for DNS searches.
Note:
If GLOBALTCPIPDATA is specified, any TCPIP.DATA statements contained in the
specified file or data set take precedence over any TCPIP.DATA statements found
using the appropriate environment's (native MVS or z/OS UNIX) search order.
If GLOBALTCPIPDATA is not specified, the appropriate environment's (Native MVS or
z/OS UNIX) search order is used to locate TCPIP.DATA.

## 1.190 ACF2-TC-000100 IBM z/OS TCP/IP AT-TLS policy must be properly configured in Policy Agent. (Manual)

Level: CAT II

Develop a plan of action to implement the required changes. Ensure the following items
are in effect for TCP/IP resources.
Develop AT-TLS policy. Install in the policy agent.
Ensure the statements specify a FIPS 140-2 compliant value of the following:
ECDHE_ECDSA_AES_256_CBC_SHA384
ECDHE_RSA_AES_128_CBC_SHA256
ECDHE_RSA_AES_256_CBC_SHA384
TLS_RSA_WITH_3DES_EDE_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA256
TLS_RSA_WITH_AES_256_CBC_SHA
TLS_RSA_WITH_AES_256_CBC_SHA256

## 1.191 ACF2-TN-000010 IBM z/OS PROFILE.TCPIP configuration INACTIVITY statement must be configured to 900 seconds. (Manual)

Level: CAT II

Configure the PROFILE.TCPIP file as specified below:
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
TELNETPARMS Block (one defined for each port the server is listening to, typically
ports 23 and 992)
The TELNETPARMS INACTIVE statement is coded within each TELNETPARMS
statement block and specifies a value between 1 and 900.
INACTIVE statements should not be coded with a value greater than 900 or 0. 0
disables the inactivity timer check.
NOTE: Effective in z/OS release 1.2, the INACTIVE statement can appear in both
TELNETGLOBAL and TELNETPARM statement blocks.

## 1.192 ACF2-TN-000020 IBM z/OS SMF recording options for the TN3270 Telnet Server must be properly specified. (Manual)

Level: CAT II

Configure the TELNETPARMS SMFINIT and SMFTERM statements in the
PROFILE.TCPIP file to conform to the requirements specified below.
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
The TELNETPARMS SMFINIT statement is coded with the TYPE119 operand within
each TELNETPARMS statement block.
The TELNETPARMS SMFTERM statement is coded with the TYPE119 operand within
each TELNETPARMS statement block.
NOTE: Effective in z/OS release 1.2, the SMFINIT and SMFTERM statement can
appear in both TELNETGLOBAL and TELNETPARM statement blocks.

## 1.193 ACF2-TN-000030 IBM z/OS SSL encryption options for the TN3270 Telnet Server must be specified properly for each statement that defines a SECUREPORT or within the TELNETGLOBALS. (Manual)

Level: CAT II

Configure the SECUREPORT and TELNETPARMS ENCRYPTION statements and/or
the TELNETGLOBALS statement in the PROFILE.TCPIP file to conform to the
requirements specified below.
The TELNETGLOBALS block may specify an ENCRYPTION statement that specifies
one or more of the below cipher specifications.
Each TELNETPARMS block that specifies the SECUREPORT statement, an
ENCRYPTION statement is coded with one or more of the below cipher specifications,
and the TELNETGLOBALS block does or does not specify an ENCRYPTION
statement.
To prevent the use of non FIPS 140-2 encryption, the TELNETGLOBALS block and/or
each TELNETPARMS block that specifies an ENCRYPTION statement will specify one
or more of the following cipher specifications:
Cipher Specifications
SSL_3DES_SHA
SSL_AES_256_SHA
SSL_AES_128_SHA
Note: Always check for the minimum allowed in FIPS 140-2.

## 1.194 ACF2-TN-000040 IBM z/OS TN3270 Telnet Server configuration statement MSG10 text must have the Standard Mandatory DoD Notice and Consent Banner. (Manual)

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

## 1.195 ACF2-TN-000060 IBM z/OS VTAM session setup controls for the TN3270 Telnet Server must be properly specified. (Manual)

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
coded to allow access only to session manager applications and NC PASS applications
Within each BEGINVTAM statement block, additional BEGINVTAM USSTCP
statements that specify a USS table that allows access to other applications may be
coded only if the statements include a client identifier operand that references only
secure terminals.
Any BEGINVTAM DEFAULTAPPL statement that does not specify a client identifier, or
specifies any type of client identifier that would apply to unsecured terminals, specifies a
session manager application or an NC PASS application as the application name.

## 1.196 ACF2-TS-000010 IBM z/OS TSOAUTH resources must be restricted to authorized users. (Manual)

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
systems programming personnel, operations staff, etc) and READ access may be given
to all user when SDSF in install at the ISSOs discretion.
The MOUNT authorization is restricted to DASD batch users only.
The OPER authorization is restricted to authorized systems personnel (e.g., systems
programming personnel, operations staff, etc).
The PARMLIB authorization is restricted to only z/OS systems programming personnel
and READ access may be given to audit users.
The TESTAUTH authorization is restricted to only z/OS systems programming
personnel.

## 1.197 ACF2-US-000010 IBM z/OS UNIX SUPERUSER resource must be protected in accordance with guidelines. (Manual)

Level: CAT I

Configure ACF2 SUPERUSER resources for the UNIXPRIV resource class to restrict to
appropriate system tasks and/or system programming personnel.
Configure the ACF2 rules for the SUPERUSER resource to specify a default access of
NONE.
Configure no ACF2 rules that allow access to the SUPERUSER resource.
Configure no ACF2 rule for CHOWN.UNRESTRICTED defined.
Configure the ACF2 rules for each of the SUPERUSER resources listed in the
UNIXPRIV CLASS RESOURCES Table in the z/OS UNIX System Services Planning,
Establishing UNIX security to specify a default access of NONE.
Configure the ACF2 rules for each of the SUPERUSER resources listed in the
UNIXPRIV CLASS RESOURCES Table in the z/OS UNIX System Services Planning,
Establishing UNIX security to restrict access to appropriate system tasks or systems
programming personnel.
Example:
SET R(UNI)
$KEY(SUPERUSER) TYPE(UNI)
$MEMBER(SUPRUSER)
FILESYS UID(sysprgmr LOG
FILESYS.CHOWN UID(sysprgmr) LOG
FILESYS.MOUNT UID(sysprog) LOG
FILESYS.PFSCTL UID(sysprgmr) LOG
FILESYS.VREGISTER UID(sysprgmr) LOG
IPC.RMID UID(sysprgmr) LOG
PROCESS.GETPSENT UID(sysprgmr) LOG
PROCESS.KILL UID(sysprgmr) LOG
PROCESS.PTRACE UID(sysprgmr) LOG
SETPRIORITY UID(sysprgmr) LOG
• UID(*) PREVENT

## 1.198 ACF2-US-000020 IBM z/OS UNIX security parameters in etc/profile must be properly specified. (Manual)

Level: CAT II

Configure the etc/profile to specify the UMASK command is executed with a value of
077 and the LOGNAME variable is marked read-only for the /etc/profile file, exceptions
are documented with the ISSO.

## 1.199 ACF2-US-000030 IBM z/OS UNIX security parameters in /etc/rc must be properly specified. (Manual)

Level: CAT II

Review the settings in the /etc/rc. The /etc/rcfile is the system initialization shell script.
When z/OS UNIX kernel services start, /etc/rc is executed to set file permissions and
ownership for dynamic system files and to perform other system startup functions such
as starting daemons. There can be many commands in /etc/rc.
There are two specific guidelines that must be followed:
-Verify that the CHMOD or CHAUDIT command does not result in less restrictive
security than what is specified in the table below.
-Immediately prior to each command that starts a daemon, the _BPX_JOBNAME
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

## 1.200 ACF2-US-000040 IBM z/OS UNIX resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure BPX. SRV.userid resources to be properly protected and access restricted to
appropriate system tasks or systems programming personnel.
SURROGAT class BPX resources are used in conjunction with server applications that
are performing tasks on behalf of client users that may not supply an authenticator to
the server. This can be the case when clients are otherwise validated or when the
requested service is performed from userids representing groups.
The default access for each BPX.SRV.userid resource must be no access. Access can
be permitted only to system software processes that act as servers under OS/390 UNIX
(e.g., web servers) and users whose access an approval are identified in the Site
Security Plan.
Example:
SET R(SUR)
$KEY(BPX) TYPE(SUR)
SRV.INTERNAL UID(FJBSTCIMWEBSRV) SERVICE(READ) LOG
SRV.PRIVATE UID(FJBSTCIMWEBSRV) SERVICE(READ) LOG
SRV.PUBLIC UID(FJBSTCIMWEBSRV) SERVICE(READ) LOG
SRV.WEBADM UID(FJBSTC****IMWEBSRV) SERVICE(READ) LOG
• UID(*) PREVENT

## 1.201 ACF2-US-000050 IBM z/OS UNIX MVS HFS directory(s) with other write permission bit set must be properly defined. (Manual)

Level: CAT II

Configure directory permissions as follows:
There are no directories that have the other Write permission bit set on without the
sticky bit set on.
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

## 1.202 ACF2-US-000060 IBM z/OS BPX resource(s) must be protected in accordance with security requirements. (Manual)

Level: CAT II

Configure BPX. Resources to be properly protected and access is restricted to
appropriate system tasks or systems programming personnel.
Configure the following items for the FACILITY resource class, TYPE(FAC):
The ACF2 rules for the BPX resource specify a default access of NONE.
Example:
$KEY(BPX) TYPE(FAC)
• UID(*) PREVENT
There are no ACF2 rules that allow access to the BPX resource.
Example:
$KEY(BPX) TYPE(FAC)
• UID(*) PREVENT
There is no ACF2 rule for BPX.SAFFASTPATH defined.
Example:
$KEY(BPX) TYPE(FAC)
SAFFASTPATH UID(*) PREVENT
The ACF2 rules for each of the BPX resources listed in the General Facility Class BPX
Resources Table, in the z/OS UNIX System Services Planning, Establishing UNIX
security, specify a default access of NONE.
Example:
$KEY(BPX) TYPE(FAC)
DAEMON UID() PREVENT
DEBUG UID() PREVENT
FILEATTR.APF UID() PREVENT
FILEATTR.PROGCTL UID() PREVENT
JOBNAME UID() PREVENT
SAFFASTPATH UID() PREVENT
SERVER UID() PREVENT
SMF UID() PREVENT
STOR.SWAP UID() PREVENT
SUPERUSER UID() PREVENT
WLMSERVER UID(*) PREVENT
The ACF2 rules for each of the BPX resources listed in the General Facility Class BPX
Resources Table, in the z/OS UNIX System Services Planning, Establishing UNIX
security, restrict access to appropriate system tasks or systems programming personnel
as specified.
Example:
$KEY(BPX) TYPE(FAC)
DAEMON UID(*STCFTPD) SERVICE(READ) LOG
DAEMON UID(*STCINETD) SERVICE(READ) LOG
DAEMON UID(*STCNAMED) SERVICE(READ) LOG
DAEMON UID(*STCOMVSKERN) SERVICE(READ) LOG
DAEMON UID(*STCOMVS) SERVICE(READ) LOG
DAEMON UID(*STCOROUTED) SERVICE(READ) LOG
DAEMON UID(*STCOSNMPD) SERVICE(READ) LOG

## 1.203 ACF2-US-000070 IBM z/OS UNIX SYSTEM FILE SECURITY SETTINGS must be properly protected or specified. (Manual)

Level: CAT II

Define the UNIX permission bits and user audit bits on the HFS files as listed in the
table below:
SYSTEM FILE SECURITY SETTINGS
FILE PERMISSION BITS USER AUDIT BITS FUNCTION
/bin/sh 1755 faf z/OS UNIX shell
Note: /bin/sh has the sticky bit on to improve performance.
/dev/console 740 fff The system console file receives messages that may require
System Administrator (SA) attention.
/dev/null 666 fff A null file; data written to it is discarded.
/etc/auto.master
any mapname files 740 faf Configuration files for automount facility
/etc/inetd.conf 740 faf Configuration file for network services
/etc/init.options 740 faf Kernel initialization options file for z/OS UNIX environment
/etc/log 744 fff Kernel initialization output file
/etc/profile 755 faf Environment setup script executed for each user
/etc/rc 744 faf Kernel initialization script for z/OS UNIX environment
/etc/steplib 740 faf List of MVS data sets valid for set user ID and set group ID
executables
/etc/tablename 740 faf List of z/OS userids and group names with corresponding alias
names
/usr/lib/cron/at.allow
/usr/lib/cron/at.deny 700 faf Configuration files for the at and batch commands
/usr/lib/cron/cron.allow
/usr/lib/cron/cron.deny 700 faf Configuration files for the crontab command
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
chmod 1755 /bin/sh
chaudit w=sf,rx+f /bin/sh
chmod 0740 /dev/console
chaudit rwx=f /dev/console

## 1.204 ACF2-US-000080 IBM z/OS UNIX MVS data sets with z/OS UNIX components must be properly protected. (Manual)

Level: CAT II

Define ESM data set rules for each of the data sets listed in the table below restrict
UPDATE and ALLOCATE access to systems programming personnel.
The data sets designated as distribution data sets should have all access restricted to
systems programming personnel. TSO/E users who also use z/OS UNIX should have
read access to the SYS1.SBPX* data sets. Read access for all users to the remaining
target data sets is at the site's discretion. All other access must be restricted to systems
programming personnel.
MVS DATA SETS WITH z/OS UNIX COMPONENTS
DATA SET NAME/MASK MAINTENANCE TYPE FUNCTION
SYS1.ABPX* Distribution IBM z/OS UNIX ISPF panels, messages, tables, clists
SYS1.AFOM* Distribution IBM z/OS UNIX Application Services
SYS1.BPA.ABPA* Distribution IBM z/OS UNIX Connection Scaling Process Mgr.
SYS1.CMX.ACMX* Distribution IBM z/OS UNIX Connection Scaling Connection Mgr.
SYS1.SBPX* Target IBM z/OS UNIX ISPF panels, messages, tables, clists
SYS1.SFOM* Target IBM z/OS UNIX Application Services
SYS1.CMX.SCMX* Target IBM z/OS UNIX Connection Scaling Connection Mgr.

## 1.205 ACF2-US-000090 IBM z/OS UNIX MVS data sets or HFS objects must be properly protected. (Manual)

Level: CAT II

Review the access authorizations defined in the ACP for the MVS data sets that contain
operating system components and for the MVS data sets that contain HFS file systems
and ensure that they conform to the specifications below Review the UNIX permission
bits on the HFS directories and files and ensure that they conform to the specifications
below:
Define ESM data set rules for the data sets referenced in the ROOT and the MOUNT
statements in BPXPRMxx to restrict update access to the z/OS UNIX kernel (i.e., OMVS
or OMVSKERN).
Define ESM data set rules for the data sets referenced in the ROOT and the MOUNT
statements in BPXPRMxx to restrict update and/or allocate access to systems
programming personnel.

## 1.206 ACF2-US-000100 IBM z/OS UNIX HFS permission bits and audit bits for each directory must be properly protected. (Manual)

Level: CAT II

Define the UNIX permission bits and user audit bits on each of the HFS directory in the
table below to be equal or more restrictive.
SYSTEM DIRECTORY SECURITY SETTINGS
DIRECTORY PERMISSION BITS USER AUDIT BITS FUNCTION
/ [root] 755 faf Root level of all file systems. Holds critical mount points.
/bin 1755 fff Shell scripts and executables for basic functions
/dev 1755 fff Character-special files used when logging into the OMVS shell and during
C language program compilation.
Files are created during system IPL and on a per-demand basis.
/etc 1755 faf Configuration programs and files (usually with locally customized data)
used by z/OS UNIX and other product initialization processes
/lib 1755 fff System libraries including dynamic link libraries and files for static linking
/samples 1755 fff Sample configuration and other files
/tmp 1777 fff Temporary data used by daemons, servers, and users.
Note: /tmp must have the sticky bit on to restrict file renames and deletions.
/u 1755 fff Mount point for user home directories and optionally for third-party software
and other local site files
/usr 1755 fff Shell scripts, executables, help (man) files and other data.
Contains sub-directories (e.g., lpp) and mount points used by program products that
may be in separate file systems.
/var 1775 fff Dynamic data used internally by products and by elements and features of
z/OS UNIX.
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
chmod 0755 /
chaudit w=sf,rx+f /
chmod 0755 /bin
chaudit rwx=f /bin

## 1.207 ACF2-US-000110 IBM z/OS UNIX MVS data sets used as step libraries in /etc/steplib must be properly protected. (Manual)

Level: CAT II

Define the STEPLIBLIST with update and allocate access to libraries residing in the
/etc/steplib limited to systems programmers only.
The STEPLIBLIST parameter specifies the pathname of the HFS file that contains the
list of MVS data sets used as step libraries for programs that have the set-user-id or set
group id permission bit set.
The use of STEPLIBLIST is at the site's discretion, but if used, the value of
STEPLIBLIST will be /etc/steplib. All WRITE and ALLOCATE access to the MVS data
sets in the list will be logged and only systems programming personnel will be
authorized to update the data sets.

## 1.208 ACF2-US-000140 IBM z/OS UNIX OMVS parameters in PARMLIB must be properly specified. (Manual)

Level: CAT II

Configure the settings in PARMLIB and /etc for z/OS UNIX security parameters with
values that conform to the specifications below:
The parameter is specified as OMVS=xx or OMVS=(xx,xx,...) in the IEASYSxx member.
Note: If the OMVS statement is not specified, OMVS=DEFAULT is used. In minimum
mode there is no access to permanent file systems or to the shell, and IBM's
Communication Server TCP/IP will not run.

## 1.209 ACF2-US-000150 IBM z/OS UNIX HFS MapName files security parameters must be properly specified. (Manual)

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
Security NO disables security checking for file access. Security NO is only allowed on
test and development domains.
Setuid YES allows a user to run under a different UID/GID identity. Justification
documentation is required to validate the use of setuid YES.

## 1.210 ACF2-US-000160 IBM z/OS UNIX BPXPRMxx security parameters in PARMLIB must be properly specified. (Manual)

Level: CAT II

Define the settings in PARMLIB member BPXPRMxx for z/OS UNIX security
parameters values to conform to the specifications below:
Parameter Keyword Value
SUPERUSER BPXROOT
TTYGROUP TTY
STEPLIBLIST /etc/steplib
USERIDALIASTABLE will not be specified.
ROOT SETUID will be specified.
MOUNT NOSETUID
SETUID (for Vendor-provided files)
SECURITY
STARTUP_PROC OMVS

## 1.211 ACF2-US-000170 IBM z/OS User exits for the FTP Server must not be used without proper approval and documentation. (Manual)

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

## 1.212 ACF2-US-000180 IBM z/OS UNIX security parameters for restricted network service(s) in /etc/inetd.conf must be properly specified. (Manual)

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
to execute. This userid is defined to the ESM and it may require a UID(0) (i.e.,
superuser authority) value.

## 1.213 ACF2-US-000190 IBM z/OS user account for the z/OS UNIX SUPERSUSER userid must be properly defined. (Manual)

Level: CAT II

Define the user ID identified in the BPXPRM00 SUPERUSER parameter as specified
below:
No access to interactive on-line facilities (e.g., TSO, CICS, etc)
Default group specified as OMVSGRP or STCOMVS
UID(0)
HOME directory specified as "/"
Shell program specified as "/bin/sh"

## 1.214 ACF2-US-000200 IBM z/OS UNIX user accounts must be properly defined. (Manual)

Level: CAT II

Define users of z/OS UNIX (i.e., users with an OMVS profile defined) as follows:
-A unique UID number (except for UID(0) users).
-A unique HOME directory (UID(0), other system task accounts, and tasks approved by
the ISSM are excluded from this rule).
-Shell program specified as "/bin/sh", "/bin/tcsh", "/bin/echo", or "/bin/false".
NOTE: The shell program must have one of the specified values. The HOME directory
must have a value (i.e., not be allowed to default; this does not include tasks that are
excluded from above).

## 1.215 ACF2-US-000210 IBM z/OS UNIX groups must be defined with a unique GID. (Manual)

Level: CAT II

Define each UNIX group with a unique GID.

## 1.216 ACF2-US-000220 IBM z/OS Attributes of z/OS UNIX user accounts must have a unique GID in the range of 1-99. (Manual)

Level: CAT II

Define the OMVSGRP group and / or the STCOMVS group to the security database
with a unique GID in the range of 1-99.
OMVSGRP is the name suggested by IBM for all the required userids. STCOMVS is the
standard name used at some sites for the userids that are associated with z/OS UNIX
started tasks and daemons. These groups can be combined at the site's discretion.

## 1.217 ACF2-US-000230 IBM z/OS Attributes of UNIX user accounts used for account modeling must be defined in accordance with security requirements. (Manual)

Level: CAT II

Define DFTUSER or MODLUSER or BPX.UNIQUE.USER user account to be defined
as follows:
A non-writable HOME directory:
Shell program specified as "/bin/echo" or "/bin/false"
Note: The shell program must have one of the specified values. The HOME directory
must have a value (i.e., not be allowed to default).
Example:
SET PROFILE(USER) DIV(OMVS)
LIST OMVS
INSERT OMVS HOME(/) OMVSPGM(/bin/false) UID(0)

## 1.218 ACF2-UT-000010 IBM z/OS startup user account for the z/OS UNIX Telnet Server must be defined properly. (Manual)

Level: CAT II

Configure the otelnetd startup command in the inetd.conf file to be defined for the z/OS
UNIX kernel.

## 1.219 ACF2-UT-000020 IBM z/OS HFS objects for the z/OS UNIX Telnet Server must be properly protected. (Manual)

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
chmod 1740 /usr/lpp/tcpip/sbin/otelnetd
chaudit rwx=f /usr/lpp/tcpip/sbin/otelnetd
chmod 0744 /etc/banner
chaudit w=sf,rx+f /etc/banner

## 1.220 ACF2-UT-000030 IBM z/OS UNIX Telnet Server etc/banner file must have the Standard Mandatory DoD Notice and Consent Banner. (Manual)

Level: CAT II

Preferably configure the /etc/otelnet/banner file and ensure the text specifies a logon
banner in accordance with DISA requirements.
Alternately the /etc/banner file may be used in accordance with DISA requirements
below.STANDARD MANDATORY DOD NOTICE AND CONSENT BANNER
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

## 1.221 ACF2-UT-000040 IBM z/OS UNIX Telnet Server warning banner must be properly specified. (Manual)

Level: CAT II

Configure the startup parameters in the inetd.conf file for otelnetd to conform to the
specifications below.
The otelnetd startup command includes the options -D login and -c 900, where:
-D login indicates that messages should be written to the syslogd facility for login and
logout activity.
-c 900 indicates that the Telnet session should be terminated after "15" minutes of
inactivity.
NOTE: "900" is the maximum value; any value between "1" and "900" is acceptable.

## 1.222 ACF2-UT-000050 IBM z/OS UNIX Telnet Server Startup parameters must be properly specified to display the banner. (Manual)

Level: CAT II

Configure the startup parameters in the inetd.conf file for otelnetd to exclude option -h.
Note: -h indicates that the logon banner should not be displayed.

## 1.223 ACF2-VT-000010 IBM z/OS System data sets used to support the VTAM network must be properly secured. (Manual)

Level: CAT II

Define ACF2 data set rules for all VTAM system data sets to restrict access to only
network systems programming staff.
Auditors may have READ access as documented and approved by ISSM.
These data sets include libraries containing VTAM load modules and exit routines, and
VTAM start options and definition statements.
Example:
$KEY(SYS1)
VTAM-.- UID(sysprgmr) R(A) W(L) A(L) E(A)
$KEY(S3V)
$PREFIX(SYS3)
VTAM-.- UID(sysprgmr) R(A) W(L) A(L) E(A)

## 1.224 ACF2-VT-000020 IBM z/OS VTAM USSTAB definitions must not be used for unsecured terminals. (Manual)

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

## 1.225 ACF2-ZO-000010 zOSMF resource class(es) must be defined to the ACF2 GSO CLASMAP record in accordance with security requirements. (Manual)

Level: CAT II

Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below.
Define the GSO CLASMAP records to include the EJBROLE, LOGSTRM, SERVER,
TSOPROC, ZMFAPLA, and ZMFCLOUD classes. Ensure resource classes are
uniquely defined.
Example:
ACF
SET CONTROL (GSO)
INSERT CLASMAP.EJBROLE RESOURCE(EJBROLE) RSRCTYPE(EJB)
ENTITYLN(nn)
F ACF2,REFRESH(ALL)

## 1.226 ACF2-ZO-000020 zOSMF resources must be protected in accordance with security requirements. (Manual)

Level: CAT II

Review the requirements for Security setup requirements for the Security Configuration
Assistant service and Security setup requirements for the Security Configuration
Assistant service in the zOSMF Configuration Guide.
Configure access for resources in accordance.
