# Remediation steps - CIS IBM z OS V2R5 with RACF Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure that the PASSWORD(INTERVAL) SETROPTS value is set to no longer than 90 days (Automated)

Level: L1

Setting the password interval to 90 days is activated by issuing the TSO command:

```text
SETROPTS PASSWORD(INTERVAL(90))
```

## 1.1.2 Ensure that the PASSWORD(HISTORY) SETROPTS value is set to at least 4 (Automated)

Level: L1

Setting the password history to 4 generations is activated by issuing the TSO command:

```text
SETROPTS PASSWORD(HISTORY(4))
```

## 1.1.3 Ensure that the PASSWORD(RULEn) SETROPTS value(s) is set (Automated)

Level: L1

Setting the password syntax to require a length of 8 and a mix of character types is
activated by issuing the TSO command:

```text
SETROPTS PASSWORD(RULE1(LENGTH(8) MIXEDALL(1:8))
```

## 1.1.4 Ensure that the SETROPTS PASSWORD(MINCHANGE(n)) value will specified a value greater the zero (0) (Automated)

Level: L1

Issue the TSO command:

```text
SETROPTS PASSWORD(MINCHANGE(1))
```

## 1.1.5 Ensure that the PASSWORD(REVOKE) SETROPTS value is specified (Automated)

Level: L1

Issue TSO command:

```text
SETROPTS PASSWORD(REVOKE(6))
```

## 1.1.6 Ensure that the KDFAES algorithm is used to protect passwords in the security database (Automated)

Level: L2

KDFAES is enabled using the SETROPTS command exit:

```text
SETROPTS PASSWORD(ALGORITHM(KDFAES))
```

When KDFAES is enabled, existing DES passwords will continue to be evaluated by
RACF. User passwords do not need to be changed. When the user next changes his
password, it will be encrypted using the KDFAES algorithm. The PWCONVERT operand of the
ALTUSER command can be used to transform a DES password (but not a password
phrase) into a KDFAES password without requiring the password to be changed.

```text
ALTUSER <user-id> PWCONVERT
```

The installation can create a command list (CLIST) which converts the passwords of all
users with the RACF SEARCH by issuing the TSO command:

```text
SEARCH CLASS(USER) CLIST('ALTUSER ' ' PWCONVERT')
```

The command list that is created is placed in the data set \<user-id\>.EXEC.RACF.CLIST.
It will contain ALTUSER commands for user IDs which don’t have passwords, such as
PROTECTED users and anchor user IDs like irrcerta, irrmulti, and irrcertc.

## 1.1.7 Ensure that the PASSWORD(WARNING) SETROPTS value is set (Automated)

Level: L1

It is a common industry practice to notify users that a password change will be required
in no less than 5 days. This time interval may be increased but should not be less than
5 days. WARNING is activated with the command:

```text
SETR PASSWORD(WARNING(5))
```

## 1.2.1 Ensure that Inactive users are revoked (Automated)

Level: L1

Issue TSO command:

```text
SETROPTS PASSWORD(INACTIVE(90))
```

## 1.2.2 Ensure that STARTED class is used to assign users to Started Tasks (Automated)

Level: L1

Default user should not be usable.

```text
RDEFINE STARTED procedure.*
RALTER  STARTED procedure.* STDATA(USER(userid))
```

## 1.2.3 Ensure user propagation is protected with the PROPCNTL class (Automated)

Level: L1

Activate the PROPCNTL class and define the users that should not be propagated

```text
SETROPTS CLASSACT(PROPCNTL)
SETROPTS RACLIST(PROPCNTL)
RDEFINE PROPCNTL userid
```

## 1.2.4 Ensure that Job wait time option is set (Automated)

Level: L1

The parameter JWT(0015) must be coded in the SMFPRMxx member of parmlib.

## 1.2.5 Ensure that started tasks defined with the trusted attribute are justified (Manual)

Level: L1

The trusted attribute can be removed with the following command:

```text
ralter STARTED startedtask.** STDATA(NOTRUSTED)
```

## 1.2.6 Ensure that the OPERCMDS resource class is ACTIVE and RACLISTed (Automated)

Level: L1

Activate and RACLIST the OPERCMDS class.
Issue the command:

```text
SETROPTS CLASSACT(OPERCMDS)RACLIST(OPERCMDS)
```

## 1.2.7 Ensure that CONSOLE resource class is ACTIVE (Manual)

Level: L1

Issue the SETROPTS command to activate and RACLIST the CONSOLE class with this
command:

```text
SETROTPS CLASSACT(CONSOLE) RACLIST(CONSOLE)
```

## 1.2.8 Ensure that FACILITY resource class is ACTIVE and RACLISTED (Automated)

Level: L1

Issue the command:

```text
SETROPTS CLASSACT(FACILITY)RACLIST(FACILITY)
```

## 1.2.9 Ensure that inapplicable PPT entries have been invalidated (Manual)

Level: L1

The attributes must be set accordingly to the vendor recommendation in the SCHEDxx
parmlib member.
Review the modifications with the following z/OS command:

```text
SET SCH=XX
```

## 1.2.10 Ensure that LNKAUTH=APFTAB is specified in the IEASYSxx member(s) currently active parmlib data set(s) (Automated)

Level: L1

Change LNKAUTH=LNKLST to LNKAUTH=APFTAB and re-ipl the system when possible.

## 1.2.11 Ensure that the CONSOLxx members are configured (Manual)

Level: L1

Ensure that the DEFAULT statement specifies LOGON(REQUIRED) so that all operators are
required to log on prior to entering z/OS system commands. At the discretion of the
ISSO, LOGON(AUTO) may be used. If LOGON(AUTO) is used assure that the console user
IDs are defined with minimal access.
Ensure that each CONSOLE statement specifies an explicit console NAME and that
AUTH(INFO) is specified, this also including extended MCS consoles. AUTH(MASTER) may
be specified for systems console.
Note: The site should be able to determine the system consoles. However, it is
imperative that the site adhere to the DEFAULT statement requirement.

## 1.2.12 Ensure that no expired digital certificates are used (Automated)

Level: L1

If the certificate is a user or device certificate with a status of TRUST follow procedures to
obtain a new certificate or re-key certificate. If it is an expired CA certificate remove it.
NOTE: Certificates used for password enveloping can continue to be used after
expiring, and it should not be removed if password enveloping is still active.

## 1.2.13 Ensure that RACF RVARYPW are set to non-default values (Automated)

Level: L1

Issue the command:

```text
RVARYPW([SWITCH(switch-pw)][STATUS(status-pw)])
```

## 1.3.1 Ensure that the use of RACF SPECIAL Attribute is justified (Manual)

Level: L1

Use the ALTUSER command or the CONNECT command to remove the attribute from the
user.

## 1.3.2 Ensure that SYS1.UADS contains only emergency use user IDs (Manual)

Level: L1

Move all non-emergency user IDs into RACF. Delete all non-emergency user IDs from
SYS1.UADS.

## 1.3.3 Ensure that MCS console user ID(s) is protected (Manual)

Level: L1

If any resource or dataset is permitted to the console user (or group) they must be
removed.

## 1.3.4 Ensure that all STARTED class profiles specify PROTECTED user IDs (Automated)

Level: L1

If the user is not PROTECTED, remove the password/passphrase attributes to make it
PROTECTED with this command:

```text
CALTUSER userid NOPASSWORD NOPHRASE
```

## 2.1.1 Ensure that Maintenance user IDs are protected (Manual)

Level: L1

Ensure that DASDVOL and STGADMIN profiles reflect the needs of storage management
personnel. Non-storage management personnel should not have this access.

## 2.1.2 Ensure that access to active SMF collection files is controlled (Automated)

Level: L1

Change dataset access from ALTER to UPDATE for users and groups on the ACL.

## 2.1.3 Ensure that the WHEN(PROGRAM) SETROPTS value is active (Automated)

Level: L1

Issue the command:

```text
SETROPTS WHEN(PROGRAM)
```

## 2.1.4 Ensure that the ICHDSM00 program is protected (Automated)

Level: L1

Define a PROGRAM profile named ICHDSM00 with the following attributes:
 UACC(NONE)
 No ID(*) on the access list
 READ access is restricted to system programmers and/or security personnel with
a need to know, who do not already have the AUDITOR or ROAUDIT attributes
 All accesses are being logged

## 2.1.5 Ensure that the IRRDPI00 program is protected (Automated)

Level: L1

1. Define a PROGRAM profile named IRRDPI00 with the following attributes:
o UACC(NONE)
o No ID(*) on the access list
2. If you have non-SPECIAL users with a need to issue the IRRDPI00 command, use
the IRRDPI00 profile in the FACILITY class to grant access. This profile should
have the following attributes:
o UACC(NONE)
o No ID(*)on the access list
o Not in WARNING mode
o READ access is restricted to system programmers and security personnel
with a need to use the IRRDPI00 command
o All accesses are being logged

## 2.1.6 Ensure that the SETROPTS ERASE value is set to ERASE(ALL) on all systems (Automated)

Level: L1

To show the status of RACF Controls including the status of the ERASE options issue
Command:

```text
SETR LIST
```

To enable Erase On Scratch for all datasets issue the command:

```text
SETR ERASE(ALL)
```

## 2.1.7 Ensure that the TEMPDSN class is active (Automated)

Level: L1

Issue the command:

```text
SETROPTS CLASSACT(TEMPDSN)
```

## 2.1.8 Ensure the RACF security data sets and all copies are protected (Automated)

Level: L1

Review access authorization to critical security database files. Evaluate the impact of
correcting the deficiency. Develop a plan of action and implement the changes required
to protect RACF Files.
Ensure that READ and/or greater access to all RACF files and/or databases are limited to
system programmers and/or security personnel, and/or batch jobs that perform RACF
maintenance. READ access can be given to auditors and DASD batch. All accesses to
RACF files and/or databases are logged.

## 2.1.9 Ensure the RACF remote sharing facility files are protected (Automated)

Level: L1

Update the DATASET profile as necessary to restrict UPDATE access to the RACF
subsystem identity (if not running TRUSTED) and READ access to system programmers
who require it.
Encrypting the files requires the standard data set encryption setup (see Additional
Information below). Because the RACF subsystem always holds serialization on these
files, there is an additional step to perform after the data set encryption setup is
complete. The NEWWORKSPACE keyword of the TARGET command can be used to change
the files being used to new ones that are set up for encryption. The same command can
be used to restore use of the original files after their encryption setup has been
performed.

## 2.1.10 Ensure the RACF parameter library file is protected (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above.

## 2.1.11 Ensure that RACF remote sharing connections use the TCP/IP protocol (Automated)

Level: L1

Establish a plan by which to configure AT-TLS protection for RRSF connections and
convert your APPC connections to TCP/IP. RACF provides a mechanism by which to
seamlessly convert protocols while RRSF is in use.

## 2.1.12 Ensure that memory and privileged program dumps are protected (Automated)

Level: L1

Define or alter the RACF resource rules for the resources to specify UACC(NONE) and
NOWARNING.
Example:

```text
RDEF FACILITY IEAABD.DMPAUTH UACC(NONE) OWNER(owner group) AUDIT(ALL(READ))
```

IEAABD.DMPAUTH.READ access is limited to authorized users that have a valid job duties
requirement for access. UPDATE access will be restricted to system programming
personnel and access will be logged.
Example:

```text
RDEF FACILITY IEAABD.DMPAUTH UACC(NONE) OWNER(owner group) AUDIT(ALL(UPDATE)) PERMIT IEAABD.DMPAUTH CLASS(FACILITY) ID(authusers) ACCESS(READ)
PERMIT IEAABD.DMPAUTH CLASS(FACILITY) ID(syspaudt) ACCESS(UPDATE)
```

IEAABD.DMPAKEY. access will be restricted to system programming personnel and
access will be logged.
Example:

```text
RDEF FACILITY IEAABD.DMPAKEY.** UACC(NONE) OWNER(owner group) AUDIT(ALL(READ))
PERMIT IEAABD.DMPAKEY.** CLASS(FACILITY) ID(syspaudt) ACCESS(READ)
```

## 2.1.13 Ensure that access to system trace datasets is controlled (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above.

## 2.1.14 Ensure that access to system backup datasets is controlled (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above.

## 2.1.15 Ensure that access to SYSTEM DUMP data sets is controlled (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above.

## 2.1.16 Ensure that access to SMF collection offload datasets is controlled (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above.

## 2.1.17 ENSURE that Temporary Data Sets are protected (Automated)

Level: L1

Issue the TSO command:

```text
SETROPTS CLASSACT(TEMPDSN)
```

## 2.2.1 Ensure that the ability to update system dynamic lists are protected (Automated)

Level: L1

Create RACF profiles with the appropriate universal access (UACC) and access list.

## 2.2.2 Ensure that the GENERIC SETROPTS value is enabled for ACTIVE classes (Automated)

Level: L1

Generic profile processing is activated for the required classes by issuing the command:

```text
SETR GENERIC(<classname>)
```

## 2.2.3 Ensure that IEASYMUP resource is protected (Manual)

Level: L1

Ensure that the System level symbolic resources are defined to the FACILITY resource
class and protected. UPDATE access to the System level symbolic resources is limited to
System Programmers, DASD Administrators, and/or Tape Library personnel. All access
is logged. Ensure the guidelines for the resources and/or generic equivalent are
followed.
Limit access to the IEASYMUP resources to above personnel with UPDATE and/or greater
access.

## 2.2.4 Ensure that PASSWORD protection for data sets is not used (Manual)

Level: L1

Ensure that system PASSWORD data set and OS passwords are not used anymore and
deleted. All protection must be provided by RACF.

## 2.2.5 Ensure that access to datasets in the PARMLIB concatenation is controlled (Automated)

Level: L1

Implement controls to specify the valid users authorized to update the SYS1.PARMLIB
concatenation. All update and alter access to libraries in the concatenation will be
logged using RACF's facilities.
 That systems programming and other required personnel will be authorized to
update and alter the PARMLIB concatenation.
 That System Level Started Tasks, authorized Data Center personnel, and auditor
can be authorized read access by {The Client}.
 That all update and alter access is logged.

## 2.2.6 Ensure that access to all LPA libraries is controlled (Manual)

Level: L1

Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes required to protect
LPA libraries.
{The Client} will ensure that update and allocate access to LPA libraries is controlled
and all update and allocate access is logged.

## 2.2.7 Ensure that access to the System Master Catalog is controlled (Manual)

Level: L1

Ensure that greater than READ access to MASTER CATALOG is limited to system
programmers only and all greater than READ access is logged.

## 2.2.8 Ensure that access to all APF-authorized objects is controlled (Manual)

Level: L1

Ensure that update and allocate access to all APF-authorized libraries are controlled
and all update and allocate access is logged.

## 2.2.9 Ensure that access to SYS1.SVCLIB is controlled (Automated)

Level: L1

The IAO must ensure that update and allocate access to SYS1.SVCLIB is limited to
system programmers only and all update and allocate access is logged and reviewed.
Periodic reviews of access authorization to critical system files must be performed.
SYS1.

## 2.2.10 Ensure that access to SYS1.IMAGELIB is controlled (Manual)

Level: L1

{The Client} must ensure that UPDATE and/or ALLOCATE access to SYS1.IMAGELIB is
controlled and all update and allocate access is logged.
Review access authorization to critical system files. Evaluate the impact of correcting
the deficiency. Develop a plan of action and implement the changes as required to
protect SYS1.IMAGELIB.
SYS1.IMAGELIB is automatically APF-authorized. This data set contains modules,
images, tables, and character sets which are essential to system print services.

## 2.2.11 Ensure that access to libraries that contain PPT modules is controlled (Automated)

Level: L1

Ensure that update and allocate access to libraries containing PPT modules is limited to
required personnel only and all update and allocate access is logged.

## 2.2.12 Ensure that access to SYS1.NUCLEUS is controlled (Manual)

Level: L1

Ensure that update and allocate access to SYS1.NUCLEUS is limited to system
programmers only and all update and allocate access is logged.

## 2.2.13 Ensure that access to all system PROCLIB data sets is controlled (Automated)

Level: L1

Obtain only the PROCLIB data sets that contain STC and TSO procedures. The data sets to
be reviewed are obtained using the following steps:
 All data sets contained in the MSTJCLxx member in the DD statement
concatenation for IEFPDSI and IEFJOBS.
 The data set in the PROCxx DD statement concatenation that are within the JES2
procedure or identified in the JES2 dynamic PROCLIB definitions. The specific
PROCxx DD statement that is used is obtained from the PROCLIB entry for the
JOBCLASSes of STC and TSU.

## 2.2.14 Ensure that System REXX data set is protected (Automated)

Level: L1

Ensure that there is a procedure documented with the ISSM that defines a change
management process to provide mechanism for granting Update access to security
administrators on an exception basis. The process should contain procedures to revoke
access when documented update is completed.
Ensure all failures and successes data set access authorities for RACF data set that
contains the Password exit is logged.

## 2.2.15 Ensure that Access to SYS1.LINKLIB is protected (Automated)

Level: L1

Ensure that update and allocate access to SYS1.LINKLIB is limited to system
programmers only and all update and allocate access is logged.

## 2.2.16 Ensure that access to all system-level product installation libraries is controlled (Automated)

Level: L1

Ensure that update and allocate access to product libraries is limited to system
programmer and other authorized users and all update and allocate access is logged.

## 2.3.1 Ensure that the TERMINAL SETROPTS value is set to NONE (Automated)

Level: L1

Issue the command:

```text
SETROPTS TERMINAL(NONE)
```

## 2.3.2 Ensure that the GENCMD SETROPTS value is enabled for ACTIVE classes (Automated)

Level: L1

Issue TSO command:

```text
PASSWORD(INACTIVE(180))
```

## 2.3.3 Ensure that the PROTECTALL SETROPTS value is set to FAIL (Automated)

Level: L1

Issue the command:

```text
SETROPTS PROTECTALL(FAILURES)
```

## 2.4.1 Ensure that the assignment of the RACF OPERATIONS attribute is tightly controlled (Automated)

Level: L1

If OPERATIONS is not justified, remove it, and grant permissions to only those resources
the user requires in order to perform his/her job duties.

## 2.4.2 Ensure that TSOAUTH resources are restricted to authorized users (Automated)

Level: L1

Alter any covering profile to adhere to the rules specified above.

## 2.4.3 Ensure that access for Surrogate users is controlled (Automated)

Level: L1

Alter any \<userID\>.SUBMIT profile as required to confirm to the rules specified above.

## 2.4.4 Ensure that UID 0 is only assigned to PROTECTED STC IDs (Automated)

Level: L1

Assign unique UIDs to all users that require Unix access. Use UNIXPRIV profiles to
provision users with the appropriate Unix access.

## 2.4.5 Ensure that started tasks requiring exceptional access rights use the TRUSTED attribute and (Automated)

Level: L1

If the use of PRIVILEGED cannot be justified, change it to TRUSTED:

```text
RALTER STARTED <profile-name> STDATA(TRUSTED(YES) PRIVILEGED(NO))
```

(The change is activated the next time the task is started.)

## 2.4.6 Ensure that access to Libraries containing EXIT modules is controlled (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above. Issue command:

```text
SETROPTS PROTECTALL(FAILURES)
```

## 2.4.7 Ensure that access to LINKLIST libraries is controlled (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above.

## 2.4.8 Ensure that access to SYS1.UADS is maintained (Automated)

Level: L1

Define a covering DATASET profile or alter an existing one to adhere to the rules specified
above.

## 2.4.9 Ensure that Access to System page data sets (i.e., PLPA, COMMON, and LOCALx) is controlled (Automated)

Level: L1

Create dataset profiles protecting the paging datasets.

## 2.4.10 Ensure that MCS consoles access is protected through CONSOLE CLASS profile (Manual)

Level: L1

Define the console console-name to the CONSOLE class and permit the authorized users

```text
RDEFINE CONSOLE console-name UACC(NON)
PERMIT console-name CLASS(CONSOLE) ID(user1 user2...usern) ACCESS(READ)
```

## 2.4.11 Ensure that access to CONSOLE resources for users in TSOAUTH resource class is restricted (Automated)

Level: L1

Permit the authorized users only by issuing the command:

```text
PERMIT CONSOLE CLASS(TSOAUTH) ID(user1...usern) ACCESS(READ)
```

Or remove the non authorized users by issuing the command:

```text
PERMIT CONSOLE CLASS(TSOAUTH) ID(user) DELETE
```

## 2.4.12 Ensure that access to system user catalogs is controlled (Automated)

Level: L1

The users not part of the system group should be prevented to access the catalog in
more than READ, issue command:

```text
PERMIT ‘user-catalog-profile' ID(user) access(READ)
```

## 3.1 Ensure that the command violations are being logged (Automated)

Level: L1

To activate RACF command violation logging issue the command:

```text
SETROPTS CMDVIOL
```

## 3.2 Ensure that activity of SPECIAL users are being logged (Automated)

Level: L1

Issue the command:

```text
SETROPTS SAUDIT
```

## 3.3 Ensure that the AUDIT SETROPTS value is set for all classes (Automated)

Level: L1

Issue the command:

```text
SETROPTS AUDIT(xx)
```

Where xx is the class that needs to be audited.
To activate logging for all RACF Classes issue the command:

```text
SETR AUDIT(*)
```

## 3.4 Ensure that activities of users with the OPERATIONS attribute are logged (Automated)

Level: L1

Issue the command:

```text
SETROPTS OPERAUDIT
```

## 3.5 Ensure that Logon statistics are recorded (Automated)

Level: L1

Active INITSTATS by issuing the command:

```text
SETR INITSTATS
```

## 3.6 Ensure RACF AUDITOR or ROAUDIT privilege is assigned only to users with auditing mission. (Automated)

Level: L1

Remove the AUDIT or ROAUDIT attribute to users who are not responsible for auditing
RACF. Replace the AUDIT attribute by the ROAUDIT attribute for users who are
responsible for auditing RACF but who are not responsible for setting up or changing
the auditing options/controls.

## 3.7 Ensure that effective SMF records collection options are set (Automated)

Level: L1

Modify the SMFPRMxx parmlib member to include the recommended options.

## 3.8 Ensure that an automated process is in place to collect and retain SMF data (Manual)

Level: L1

Ensure that automated mechanisms are in place to collect and retain all SMF data
produced on the system. Dump the SMF files (MANx) in systems based on the following
guidelines:
1. Dump each SMF file as it fills up during the normal course of daily processing.
2. Dump all remaining SMF data at the end of each processing day.
The same procedure applies if you use LOGSTREAMS.

## 3.9 Ensure that Required SMF data record types is collected (Automated)

Level: L1

Change the SMFPRMxx member of the SYS1.PARMLIB to collect the necessary record
types, then dynamically activates it by issuing the command SET SMF=xx where xx is the
last two characters of the member name.

## 3.10 Ensure that RACF audit logs is reviewed on a regular basis (Manual)

Level: L1

## 3.11 Ensure regular audit of AC=1 modules in APF authorized libraries are conducted (Manual)

Level: L1

Any discrepancy must be fixed: documentation updated and/or libraries/modules
removed.

## 3.12 Ensure that only supported (vendor) system software is installed and active on the system (Manual)

Level: L1

Upgrade the software found at a version less than the current supported version.
Replace any product out of support.

## 3.13 Ensure all software on your system is supported (Manual)

Level: L1

Implement a formal migration plan for removing or upgrading OS systems software prior
to the date the vendor drops security patch support.

## 3.14 Implement sensitive z/OS datasets monitoring (Manual)

Level: L1

Implement a z/OS sensitive dataset monitoring tool like the File Inventory Monitor in
IBM Security z/Secure Audit.

## 4.1 Ensure that RACF database is backed up on a scheduled basis (Manual)

Level: L1

Implement a daily backup

## 4.2 Ensure that RACF primary and backup databases are isolated (Manual)

Level: L1

If the alternate database is on the same volume as the primary, it should be re-allocated
on another volume.
Copy the active RACF database using IRRUT200 or IRRUT400. The new dataset must be
created on a separate volume than the current active database.
Depending upon your configuration, modify the ICHRDSNT load module table or the
IRRPRMxx parmlib member and plan an IPL of the system (or the entire sysplex if in
DATASHARING mode).

## 4.3 Ensure sensitive data is encrypted (Manual)

Level: L1

Implement z/OS dataset encryption.

## 5.1 Ensure that DFSMS is configured (Manual)

Level: L1

Configure IGDSMSxx according to your policy

## 5.2 Ensure that a very limited number of users can use the Tape Bypass Label Processing (BLP) (Manual)

Level: L1

Remove any unwanted user.
BLP is controlled thru the FACILITY class profile ICHBLP
Access is removed with the following command:

```text
PE ICHBLP CL(FACILITY) id(<userid>) DELETE
```

## 5.3 Ensure that Automatic Data Set Protection (ADSP) SETROPTS value is set to NOADSP (Manual)

Level: L1

Issue the command:

```text
SETROPTS NOADSP
```

## 5.4 Ensure that DFSMS control data sets are protected (Manual)

Level: L1

Review the SYS1.PARMLIB(IGDSMS00) data set to identify the fully qualified file names for
the following SMS data sets:
 Source Control Data Set (SCDS)
 Active Control Data Set (ACDS)
 Communications Data Set (COMMDS)
 Automatic Class Selection Routine Source Data Sets (ACS)
 ACDS Backup
 COMMDS Backup
RACF data set rules for the SCDS, ACDS, COMMDS, and ACS data sets must restrict UPDATE
and ALTER access to only required z/OS personnel.

## 6.1.1 Ensure CSSMTP Started Task name is configured (Manual)

Level: L1

The IBM CSSMTP system programmer will ensure that a product's Started Task(s)
is(are) properly identified and/or defined to the system SAF.
If the product requires a Started Task, verify that it is properly defined to the System
SAF with the proper attributes.
A sample is provided here:

```text
adduserCSSMTP name('IBM CSSMTP') owner(stc) dfltgrp(stc) nopass
```

## 6.1.2 Ensure CSSMTP Started task(s) is defined to the STARTED resource class. (Manual)

Level: L1

The IBM CSSMTP system programmer will ensure that a product's started task(s) is
(are) properly identified and/or defined to the System ACP.
A unique user ID must be assigned for the IBM CSSMTP started task(s) through a
corresponding STARTED class entry.
The following sample set of commands is shown here as a guideline:

```text
rdef started CSSMTP.** uacc(none) owner(admin) audit(all(read)) stdata(user(CSSMTP) group(stc))
setr racl(started) ref
```

## 6.1.3 Ensure AT-TLS protection is enabled for CSSMTP (Manual)

Level: L1

Review the configuration statements in the CSSMTP configuration file and ensure they
conform to the specifications below:
TargetServer statement is coded with the SECURE YES parameter
For any TargetServer statement that is not coded with the SECURE YES parameter, check
each JES batch job that sends mail through CSSMTP to ensure it uses the STARTTLS
command before sending its outbound mail to the target Message Transfer Agent
(MTA).
NOTE: To identify CSSMTP traffic that is not protected by TLS, you can use the z/OS
Communications Server z/OS Encryption Readiness Technology (zERT) function.
Use local procedures to configured AT-TLS policy rules for each of the endpoints to
which CSSMTP connects. While the specific requirements of each rule must
accommodate the capabilities of the communication partners (the Mail Transfer Agents)
to which CSSMTP connects, you should strive for the use of strong protection. If
possible, use settings that require the following:
 TLSv1.2 or a later version of the TLS protocol
 Cipher suites that use:
o Ephemeral Diffie-Hellman key exchange (ECDHE (preferred) or DHE)
o AES encryption (AES-GCM preferred)
o SHA256 or stronger hashes

## 6.1.4 Ensure CSSMTP STC data sets are protected. (Manual)

Level: L1

Ensure that WRITE and/or greater access to the IBM Communications Server Simple
Mail Transfer Protocol (CSSMTP) STC data sets are limited to system programmers
and CSSMTP STC and/or batch jobs only. READ access can be given to auditors at the
ISSOs discretion.
The installing Systems Programmer will identify and document the product data sets
and categorize them according to who will have what type of access and if required
which type of access is logged. The installing systems programmer will identify any
additional groups requiring access to specific data sets, and once documented the
installing systems programmer will work with the ISSO to see that they are properly
restricted to the ACP (Access Control Program) active on the system.
Note: The data sets and/or data set prefixes identified below are examples of a possible
installation. The actual data sets and/or prefixes are determined when the product is
actually installed on a system through the product’s installation guide and can be site
specific.
The following commands are provided as an example for implementing data set
controls:

```text
ad 'sys3.cssmtp.**' uacc(none) owner(sys3) -
audit(failures(read)) -
data('CSSMTP Output Data')
pe 'sys3.cssmtp.**' id(syspaudt) acc(a)
pe 'sys3.cssmtp.**' id(tstcaudt) acc(a)
pe 'sys3.cssmtp.**' id(smptstc) acc(a)
pe 'sys3.cssmtp.**' id(audtaudt) acc(r)
```

## 6.2.1 Ensure FTP Server daemon is configured with proper security parameters (Manual)

Level: L1

Sample commands to accomplish these requirements are shown here:
Add the FTPD user ID:

```text
AU FTPD NAME('STC, FTP Daemon') NOPASSWORD NOOIDCARD DFLTGRP(STCTCPX) OWNER(STCTCPX) OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
RDEF STARTED FTPD.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) STDATA(USER(=MEMBER) GROUP(STCTCPX) TRACE(YES))
```

Additional permissions may be required. See SYS1.TCPIP.SEZAINST(EZARACF) or IBM
Communications Server: IP Config Guide.

## 6.2.2 Ensure startup parameters for the FTP daemon do not allow ANONYMOUS or INACTIVE keywords (Manual)

Level: L1

Review the FTP daemon’s started task JCL. Ensure that the ANONYMOUS and INACTIVE
startup parameters are not specified, and configuration file names are specified on the
appropriate DD statements.
The FTP daemon program can accept parameters in the JCL procedure that is used to
start the daemon. The ANONYMOUS and ANONYMOUS= keywords are designed to allow
anonymous FTP connections. The INACTIVE keyword is designed to set the timeout
value for inactive connections. Control of these options is recommended through the
configuration file statements rather than the startup parameters.
The systems programmer will ensure that the startup parameters for the FTP daemon
does not include the ANONYMOUS, ANONYMOUS=, or INACTIVE keywords.
During initialization the FTP daemon searches multiple locations for the TCPIP.DATA and
FTP.DATA files according to fixed sequences. In the daemon’s started task JCL, Data
Definition (DD) statements will be used to specify the locations of the files. The SYSTCPD
DD statement identifies the TCPIP.DATA file and the SYSFTPD DD statement identifies the
FTP.DATA file.
The systems programmer will ensure that the FTP daemon’s started task JCL specifies
the SYSTCPD and SYSFTPD DD statements for configuration files.
It is recommended TCP/IP configuration files reside in TCPPARMS datasets or HFS files
with restricted access.

## 6.2.3 Ensure FTP.DATA configuration statements enforce secure configuration (Manual)

Level: L1

Review the configuration statements in the FTP.DATA file and ensure they conform to the
specifications in the FTP.DATA CONFIGURATION STATEMENTS below:

```text
STATEMENT NOT CODED,
CODED WITHOUT VALUE,
OR PARAMETER VALUE
ANONYMOUS [Not Coded]
BANNER [An HFS file, e.g., /etc/ftp.banner]
INACTIVE [A value between 1 and 900]
UMASK 077 [See Note 1]
ACCESSERRORMSGS [not coded or coded with a value of FALSE]
The REPLYSECURITYLEVEL [coded with a value of 1]
PASSIVEDATACONN [coded with a value of NOREDIRECT]
```

NOTE: If the FTP Server requires a UMASK value less restrictive than 077,
requirements should be justified and documented.

## 6.2.4 Ensure AT-TLS protection is enabled for the FTP daemon (Manual)

Level: L1

Review the configuration statements in the FTP.DATA file and ensure they conform to the
specifications in the FTP.DATA CONFIGURATION STATEMENTS below:

```text
EXTENSIONS [coded with a value of AUTH_TLS]
SECURE_FTP statement is coded with the REQUIRED value
SECURE_CTRLCONN statement is coded with the PRIVATE value
SECURE_DATACONN statement is coded with the PRIVATE or SAFE value TLSCERTCROSSCHECK [ not coded or coded with a value of TRUE]
TLSRFCLEVEL [coded with a value of RFC4217]
TLSMECHANISM
```

 If the z/OS version is V2R4 or earlier [coded with a value of ATTLS]
 If the z/OS version is V2R5 or higher [not coded or coded with a value of ATTLS].
Use local procedures to configured AT-TLS policy rules for each of the FTP server
ports. While the specific requirements of each rule must accommodate the capabilities
of the communication partners (the FTP clients) that connect to the server, you should
strive for the use of strong protection. If possible, use settings that require the following:
 TLSv1.2 or a later version of the TLS protocol
 Cipher suites that use:
o Ephemeral Diffie-Hellman key exchange exchange (ECDHE (preferred) or
DHE)
o AES encryption (AES-GCM preferred)
o SHA256 or stronger hashes

## 6.2.5 Ensure User exits for the FTP Server are not used without approval (Manual)

Level: L1

Review the configuration statements in the FTP.DATA file. Review the FTP daemon
STEPLIB, system LINKLIST, and Link Pack Area libraries. If FTP Server exits are enabled
or present and have not been approved by the site IAM and not securely written and
implemented by the site systems programmer, they should not be installed. Verify that
none of the following exits are installed unless they have met the requirements listed
above:
 FTCHKCMD
 FTCHKIP
 FTCHKJES
 FTCHKPWD
 FTPOSTPR
 FTPSMFEX

## 6.2.6 Ensure warning banner for the FTP Server is specified (Manual)

Level: L1

Review the file specified by the FTP.DATA BANNER parameter. Ensure the text in this file
specifies a logon banner in accordance with the company requirements.
Ensure the BANNER statement in the FTP Data configuration file specifies a file or z/OS
data set that contains the logon banner.

## 6.2.7 Ensure SMF recording options for the FTP Server are configured (Manual)

Level: L1

Refer to the Data configuration file specified on the SYSFTPD DD statement in the FTP
started task JCL.
Ensure the following configuration statement settings are in effect in the FTP Data
configuration data set.
Ensure the following items are in effect for the configuration statements specified in the
FTP Data configuration file:

```text
The SMF statement is coded with a value of TYPE119.
The SMFJES and SMFSQL statements are coded without any additional values.
The SMFAPPE, SMFDEL, SMFEXIT, SMFLOGN, SMFREN, SMFRETR, and SMFSTOR statements are not coded or commented out.
```

FTP.DATA Configuration Statements

```text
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
```

Note: SMF, SMFJES, and SMFSQL may be duplicated in configuration, but one of the entries
must specify TYPE119.

## 6.2.8 Ensure permission and user audit bits for FTP Server are configured. (Manual)

Level: L1

A systems programmer with UID(0) and/or SUPERUSER access, will review the UNIX
permission bits and user audit bits on the directories and files for the FTP Server.
Ensure they conform to the specifications below:

```text
FTP Server HFS Object Security Settings
File Permission Bits User Audit Bits
/usr/sbin/ftpd 1740 fff
/usr/sbin/ftpdns 1755 fff
/etc/ftp.data 0744 faf
/etc/ftp.banner 0744 faf
```

The /usr/sbin/ftpd and /usr/sbin/ftpdns objects are symbolic links to
/usr/lpp/tcpip/sbin/ftpd and /usr/lpp/tcpip/sbin/ftpdns respectively. The
permission and user audit bits on the targets of the symbolic links must have the
required settings.
The /etc/ftp.data file may not be the configuration file the server uses. It is necessary
to check the SYSFTPD DD statement in the FTP started task JCL to determine the actual
file.
The /etc/ftp.banner file may not be the banner file the server uses. It is necessary to
check the BANNER statement in the FTP Data configuration file to determine the actual
file.
The following represents a hierarchy for permission bits from least restrictive to most
restrictive:

```text
7 rwx (least restrictive)
6 rw-
3 -wx
2 -w-
5 r-x
4 r—
1 –x
0 --- (most restrictive)
```

The possible audit bits settings are as follows:
 "f log" for failed access attempts
 "a log" for failed and successful access
 no auditing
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

## 6.2.9 Ensure MVS data sets for the FTP Server are protected. (Manual)

Level: L1

Review the data set access authorizations defined to the ACP for the FTP.DATA and
FTP.BANNER files. Ensure these data sets are protected as follows:
The data set containing the FTP.DATA configuration file allows read access to all
authenticated users and all other access is restricted to systems programming
personnel.
All write and allocate access to the data set containing the FTP.DATA configuration file is
logged.
The data set containing the FTP banner file allows read access to all authenticated
users and all other access is restricted to systems programming personnel.

## 6.2.10 Ensure FTP Control cards are stored in a secure PDS file (Manual)

Level: L1

Create a list or spreadsheet of the locations where FTP control cards are stored, who
should have access to those libraries and which applications the FTP control cards are
for.
Add Columns for all people permitted access to the secured PDS.
Make sure that the FTP control Cards for each FTP are stored in a secure PDS and that
they are not placed in the JCL libraries or in the in-stream JCL for each FTP.

## 6.3.1 Ensure SSH daemon is configured to only use the SSHv2 protocol (Manual)

Level: L1

Edit the sshd_config file and set the "Protocol" setting to "2". If any communication
partners were using SSHv1, you may need to work with them to coordinate their
upgrade to the SSHv2 protocol for accessing your z/OS SSH server.

## 6.3.2 (Optional) Ensure SSH daemon is configured to use FIPS 140-2 compliant cryptographic provider where required (Manual)

Level: L1

Edit the SSH daemon configuration and remove any ciphers not starting with aes and
any with the openssh.com suffix. If necessary, add a Ciphers line using FIPS 140-2
compliant algorithms.
Configure for message authentication to MACs hmac-sha-256 or greater.
Store the host keys in a SAF keyring.
Edit the z/OS-specific sshd server system-wide configuration file configuration as
follows:

```text
FIPSMODE YES
CiphersSource ICSF
MACsSource ICSF
```

## 6.3.3 Ensure SSH daemon is configured with the logon banner (Manual)

Level: L1

Configure the banner statement to a file that contains your company’s logon banner.
Ensure that the contents of the file specified on the banner statement contain a logon
banner.

## 6.3.4 Ensure SMF recording options for the SSH daemon are configured (Manual)

Level: L1

Configure the SERVERSMF statement in the SSH Daemon configuration file to
TYPE119_U83.

## 6.3.5 Ensure SSH daemon is configured to use SAF keyrings for key storage (Manual)

Level: L1

Configure the SSH Daemon configuration file with the following statements
Ensure that the following is either not coded or comment out.

```text
#HostKey for protocol version 1
#HostKey /etc/ssh/ssh_host_key
#HostKeys for protocol version 2
#HostKey /etc/ssh/ssh_host_rsa_key
#HostKey /etc/ssh/ssh_host_dsa_key
```

Configure the zos_sshd_config with the HostKeyRingLabel Statement.
Example:

```text
HostKeyRingLabel="SSHDAEM/SSHDring my label"
```

## 6.4.1 Ensure Syslog daemon is started at z/OS initialization (Manual)

Level: L1

Review the files used to initialize tasks during system IPL (e.g., /etc/rc, SYS1.PARMLIB,
CONTROL-O definitions) to ensure the Syslog daemon is automatically started during z/OS
system initialization.
It is important that syslogd be started during the initialization phase of the z/OS system
to ensure that significant messages are not lost. As with other z/OS UNIX daemons,
there is more than one way to start SYSLOGD. It can be started as a process in the
/etc/rc file or as a z/OS started task.
Permit the user ID under which syslogd executes to the BPX.STOR.SWAP profile in the
FACILITY class.
Add syslogd to the same WLM service class or one that is close in dispatching priority.

## 6.4.2 Ensure Syslog daemon is secured (Manual)

Level: L1

The systems programmer responsible for supporting IBM Communications Server will
ensure that Syslog daemon runs under its own user account. Specifically, it does not
share the account defined for the z/OS UNIX kernel.
 The Syslog daemon user ID is SYSLOGD.
 The SYSLOGD user ID is defined as a PROTECTED user ID.
 The SYSLOGD user ID has UID(0), HOME(‘/’), and PROGRAM(‘/bin/sh’) specified
in the OMVS segment.
To set up and use as an MVS Started Proc, the following sample commands are
provided:

```text
AU SYSLOGD NAME('stc, tcpip') NOPASSWORD NOOIDCARD DFLTGRP(STC) –
OWNER(STC) DATA('Reference ISLG0020 for proper setup ')
ALU SYSLOGD DFLTGRP(stctcpx)
ALU SYSLOGD OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
CO SYSLOGD GROUP(stctcpx) OWNER(stctcpx)
```

A matching entry mapping the SYSLOGD started proc to the SYSLOGD user ID is in the
STARTED resource class.

```text
RDEF STARTED SYSLOGD.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) STDATA(USER(SYSLOGD) GROUP(STC))
```

If /etc/rc is used to start the Syslog daemon ensure that the _BPX_JOBNAME and _BPX_
USERID environment variables are assigned a value of SYSLOGD.

## 6.4.3 Ensure permission and user audit bits for Syslog daemon component are configured. (Manual)

Level: L1

The systems programmer with UID(0) and/or SUPERUSER access, will review the UNIX
permission bits and user audit bits on the HFS directories and files for the Syslog
daemon. Ensure they conform to the specifications in the SYSLOG Daemon HFS
Object Security Settings table below.
Log files should have security that prevents anyone except the syslogd process and
authorized maintenance jobs from writing to or deleting them.
A maintenance process to periodically clear the log files is essential. Logging stops if
the target file system becomes full.
SYSLOG Daemon HFS Object Security Settings

```text
File Permission Bits User Audit Bits
/usr/sbin/syslogd 1740 fff
```

[Configuration File]

```text
/etc/syslog.conf 0744 faf
```

[Output log file defined in the configuration file]

```text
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
 "f log" for failed access attempts
 "a log" for failed and successful access
 no auditing
NOTE: The /usr/sbin/syslogd object is a symbolic link to
/usr/lpp/tcpip/sbin/syslogd. The permission and user audit bits on the target of the
symbolic link must have the required settings.
The /etc/syslog.conf file may not be the configuration file the daemon uses. It is
necessary to check the script or JCL used to start the daemon to determine the actual
configuration file. For example, in /etc/rc:

```text
_BPX_JOBNAME='SYSLOGD' /usr/sbin/syslogd -f /etc/syslog.conf
```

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

## 6.4.4 Ensure syslogd archive data sets are protected (Manual)

Level: L1

Review the data set access authorizations defined to the ACP for syslogd archive data
sets. Ensure these data sets are protected in accordance with the following rules:
WRITE and ALLOCATE access to archive data sets is restricted to the user ID under which
syslogd runs
READ access is limited to only those user IDs with legitimate need to access the archived
log data.
NOTE: For systems running the TSS ACP replace the WRITE and ALLOCATE with WRITE,
UPDATE, CREATE, CONTROL, SCRATCH, and ALL.

## 6.5.1 Ensure configuration files for the TCP/IP stack are explicitly specified (Manual)

Level: L1

Review the TCP/IP started task JCL to ensure the configuration file names are specified
on the appropriate DD statements and parameter option.
During initialization the TCP/IP stack uses fixed search sequences to locate the
PROFILE.TCPIP and TCPIP.DATA files. However, uncertainty is reduced, and security
auditing is enhanced by explicitly specifying the locations of the files. In the TCP/IP
started task’s JCL, Data Definition (DD) statements can be used to specify the locations
of the files. The PROFILE DD statement identifies the PROFILE.TCPIP file and the SYSTCPD
DD statement identifies the TCPIP.DATA file.
The location of the TCPIP.DATA file can also be specified by coding the
RESOLVER_CONFIG environment variable as a parameter of the ENVAR option in the
TCP/IP started task’s JCL. In fact, the value of this variable is checked before the
SYSTCPD DD statement by some processes. However, not all processes (e.g., TN3270
Telnet Server) will access the variable to get the file location; therefore, specifying the
file location explicitly, both on a DD statement and through the RESOLVER_CONFIG
environment variable, reduces ambiguity.
The systems programmer will ensure that the TCP/IP started task’s JCL specifies the
PROFILE and SYSTCPD DD statements for the PROFILE.TCPIP and TCPIP.DATA
configuration files and TCP/IP started task’s JCL includes the RESOLVER_CONFIG variable,
set to the name of the file specified on the SYSTCPD DD statement.

## 6.5.2 Ensure TCP/IP stack configuration defined in TCPIP.DATA (Manual)

Level: L1

The system programmer will review the configuration statements in the TCPIP.DATA file
and ensure they conform to the specifications below:
 TCPIPJOBNAME - Specifies the job name of the TCP/IP address space. This
name is also used as part of the name of some network security resources.
 HOSTNAME - Specifies the TCP/IP host portion of the DNS name of the system.
 DOMAINORIGIN - Specifies the default domain name used for DNS searches.
 DATASETPREFIX - Specifies the high-level qualifier to be used to dynamically
allocate other configuration data sets.
The above TCPIP.DATA configuration parameters provide crucial information to TCP/IP
applications.

## 6.5.3 Ensure Hosts identified by the NSINTERADDR statement are protected (Manual)

Level: L1

Verify that if the NSINTERADDR statements are not specified in the TCP/IP Data
configuration file, this is not applicable.
Verify that the NSITERADDR statements specified in the TCP/IP Data configuration file.
 The NSINTERADDR statements refer to hosts connected directly to networks within
the physical premises of the host site.
 The NSINTERADDR statements refer to hosts that are located in areas with physical
access limited to authorized personnel.
Ensure that the hosts and the hosts components identified in the NSINTERADDR statement
are protected.
Ensure that any NSINTERADDR statements coded in the TCPIP.DATA file refer to hosts
connected directly to networks within the physical premises of the host site and located
in areas with physical access limited to authorized personnel.

## 6.5.4 Ensure PROFILE.TCPIP configuration statements for the TCP/IP stack are defined (Manual)

Level: L1

Review the configuration statements in the PROFILE.TCPIP file and ensure they conform
to the specifications below:
Ensure the following items are in effect for the configuration statements specified in the
TCP/IP Profile configuration file:
NOTE: If the INCLUDE statement is coded in the TCP/IP Profile configuration file, the
data set specified on this statement must be checked for the following items as well.
1. The SMFPARMS statement is not coded or commented out.
2. The DELETE``` statement is not coded or commented out for production
systems.
3. The SMFCONFIG statement is coded with (at least) the FTPCLIENT and
TN3270CLIENT operands, as well as the following:
a. One or more of the ZERTDETAIL, ZERTSUMMARY and (for z/OS V2R5 and later)
ZERTDETAILBYPOLICY are coded. Alternatively, one or more of the ZERTSERVICE,
ZERTSUMMARY, and (for z/OS V2R5 and later) ZERTSERVICEBYPOLICY operands may
be coded on the NETMONITOR statement if a network monitoring product is in use.
b. The TCPSTACK operand is also recommended.
c. The PROFILE and DVIPA operands are also recommended. Alternatively,
PROFILE and SMFSERVICE DVIPA may be coded on the NETMONITOR statement if a
network monitoring product is in use.
d. If the IPsec protocol is used to protect any z/OS traffic, then IPSECURITY is also
recommended. Alternatively, SMFSERVICE IPSECURITY may be coded on the
NETMONITOR statement if a network monitoring product is in use.
e. If SMC-D is in use, SMCDLINKEVENT is also recommended
f. If SMC-R is in use, SMCRLINKEVENT is also recommended
g. If CSSMTP is in use, the NETMONITOR statement may be coded with the
SMFSERVICE CSMAIL CSSMTP operands.
4. The TCPCONFIG statement is coded with (at least) the RESTRICTLOWPORTS and TTLS
operands. Additionally, the FINWAIT2TIME operand is coded with a value of 60 or
less.
5. The UDPCONFIG statement is coded with (at least) the RESTRICTLOWPORTS operand.
and the NOUDPCHKSUM and NOUDPQUEUELIMIT operands are not coded.
6. The IPCONFIG statement is coded with (at least) the NODATAGRAMFWD and
IGNOREREDIRECT operands. In some cases, there will be a legitimate reason for
having DATAGRAMFWD coded, but those scenarios should be well understood and
documented.
7. The GLOBALCONFIG statement is coded with (at least) the ZERT operand.
8. The SACONFIG statement is coded with (at least) a community name other than
"public" In addition, the SETENABLED operand must not be specified.

```text
BASE TCP/IP PROFILE.TCPIP CONFIGURATION STATEMENTS
FUNCTIONS
```

INCLUDE- Specifies the name of an MVS data set that contains additional PROFILE.TCPIP
statements to be used
 It Alters the configuration specified by previous statements
SMFPARMS- Specifies SMF logging options for some TCP applications; replaced by

```text
SMFCONFIG
```

 Controls collection of audit data
DELETE- Specifies some previous statements, including PORT and PORTRANGE, that are to
be deleted
 Alters the configuration specified by previous statements
SMFCONFIG- - Specifies SMF logging options for Telnet, FTP, TCP, API, and stack
activity
 Controls collection of audit data
TCPCONFIG- Specifies various settings for the TCP protocol layer of TCP/IP
 Controls port access

## 6.5.5 Ensure permission and user audit bits for z/OS Unix file system objects that are part of the Base TCP/IP component are configured (Manual)

Level: L1

The systems programmer with UID(0) and/or SUPERUSER access will review the UNIX
permission bits and user audit bits on the HFS directories and files for the Base TCP/IP
component. Ensure they conform to the specifications in the BASE TCP/IP z/OS Unix
File System Object Security Settings below:
BASE TCP/IP z/OS Unix File System Object Security Settings
File Permission Bits User Audit Bits

```text
/etc/hosts 0744 faf
/etc/protocol 0744 faf
/etc/resolv.conf 0744 faf
/etc/services 0740 faf
/usr/lpp/tcpip/sbin 0755 faf
/usr/lpp/tcpip/bin 0755 faf
```

Some of the files listed above (e.g., /etc/resolv.conf) are not used in every
configuration. While the absence of a file is generally not a security issue, the existence
of a file that has not been properly secured can often be an issue. Therefore, all
directories and files that do exist will have the specified permission and audit bit
settings.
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

## 6.5.6 Ensure access to TCP/IP SAF resources (Manual)

Level: L1

Ensure the following items are in effect for TCP/IP resources.
(Note: The resource class, resources, and/or resource prefixes identified below are
examples of a possible installation. The actual resource class, resources, and/or
resource prefixes are determined when the product is actually installed on a system
through the product’s installation guide and can be site specific.)
Ensure that the EZA, EZB and IST resources and/or generic equivalent are defined to
the SERVAUTH resource class with a UACC(NONE)
No access is given to the EZA, EZB, and IST resources of the SERVAUTH resource class.
If the product CSSMTP is on the system, no access is given to EZB.CSSMTP of the
SERVAUTH resource class. EZB.CSSMTP.sysname.writername.JESnode will be specified
and made available to the CSSMTP started task and authenticated users that require
access to use CSSMTP for e-mail services.
Only authenticated users that require access are permitted access to the second level
of the resources in the SERVAUTH resource class. Examples are the network (NETACCESS),
port (PORTACCESS), stack (STACKACCESS), and FTP resources in the SERVAUTH resource
class.
The EZB.STACKACCESS. resource access authorizations restrict access to those z/OS
user IDs with valid requirements for using the specified TCP/IP stack. This control is
most useful when multiple TCP/IP stacks are defined on the z/OS system.
The EZB.FTP.*.*.ACCESS.HFS resource access authorizations restrict access to FTP
users with specific written documentation showing a valid requirement exists to access
z/OS Unix files and directories.
The EZB.FTP.*.*.ACCESS.JES resource access authorizations restrict access to FTP
users with specific written documentation showing a valid requirement exists to access
FTP JES mode.
The following commands are provided as a sample for implementing resource controls:

```text
RDEF SERVAUTH EZB.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ))
RDEF SERVAUTH EZB.CSSMTP.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ))
RDEF SERVAUTH EZB.CSSMTP.sysname.writername.JESnode UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ))
RDEF SERVAUTH EZB.FTP.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ))
RDEF SERVAUTH EZB.NETACCESS.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) RDEF SERVAUTH EZB.PORTACCESS.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) RDEF SERVAUTH EZB.STACKACCESS.** UACC(NONE) OWNER(ADMIN) AUDIT(FAILURE(READ)) PE EZB.CSSMTP.sysname.writername.JESnode CL(SERVAUTH) ID(authusers) ACC(READ) PE EZB.FTP.** CL(SERVAUTH) ID(authusers) ACC(READ)
PE EZB.FTP.sysname.ftpstc.ACCESS.HFS CL(SERVAUTH) ID(ftpprofile) ACC(READ)
PE EZB.FTP.sysname.ftpstc.ACCESS.JES CL(SERVAUTH) ID(ftpprofile) ACC(READ)
PE EZB.NETACCESS.** CL(SERVAUTH) ID(authusers) ACC(READ)
PE EZB.PORTACCESS.** CL(SERVAUTH) ID(authusers) ACC(READ)
PE EZB.STACKACCESS.** CL(SERVAUTH) ID(authusers) ACC(READ)
```

The following notes apply to these controls:
 To be effective in restricting access, the network (EZB.NETACCESS) resource
control requires configuration of the NETACCESS statement in the PROFILE.TCPIP
file.
 To be effective in restricting access, the port (EZB.PORTACCESS) resource control
requires configuration of a PORT or PORTRANGE statement in the PROFILE.TCPIP
file. These port definitions within PROFILE.TCPIP shall be defined to include SAF
keyword and a valid name.
A list of possible SERVAUTH resources defined to the first two nodes is shown here: (Note
that additional resources may be developed with each new release of TCPIP.)

```text
ZA.DCAS.
EZB.BINDDVIPARANGE.
EZB.CIMPROV.
EZB.CSSMTP.
EZB.FRCAACCESS.
EZB.FTP.
EZB.INITSTACK.
EZB.IOCTL.
EZB.IPSECCMD.
EZB.LBA.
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
EZB.SNMPAGENT.
EZB.SOCKOPT.
EZB.STACKACCESS.
EZB.TN3270.
EZB.TRCCTL.
EZB.TRCSEC.
IST.NETMGMT.
```

## 6.5.7 Ensure RACF SERVAUTH resource class is active for TCP/IP resources (Manual)

Level: L1

Ensure that the SERVAUTH resource class is active.
The RACF command SETR LIST will show the status of RACF controls including a list of
ACTIVE classes.
The SERVAUTH class is activated with the command:

```text
SETR CLASSACT (SERVAUTH)
```

Generic profiles and commands should also be enabled with the command:

```text
SETR GENERIC(SERVAUTH) GENCMD(SERVAUTH).
```

## 6.5.8 Ensure Started tasks for the base TCP/IP component are defined securely in RACF (Manual)

Level: L1

1. Define a user ID for the TCPIP Address space. A sample command is shown
here:

```text
ADDUSER TCPIP NAME('STC, TCPIP') NOPASS DFLTGRP(STCTCPX) OWNER(STCTCPX) OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
```

2. Define a matching entry in the STARTED Class. A sample command is shown here:

```text
RDEFINE STARTED TCPIP.** UACC(NONE) OWNER(ADMN) AUDIT(ALL(READ)) STDATA(USER(TCPIP) GROUP(STCTCPX) TRACE(YES))
```

3. Set up the RACF user ID for the EZAZSSI Proc. A sample command to
accomplish this is shown here:

```text
AU EZAZSSI NAME('STC, EZAZSSI') NOPASS OWNER(STCTCPX) DFLTGRP(STCTCPX)
```

4. Define a matching entry in the STARTED class for the EZAZSSI proc. A sample
command to accomplish this is shown here:

```text
RDEF STARTED EZAZSSI.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) STDATA(USER(EZAZSSI) GROUP(STCTCPX) TRACE(YES))
```

## 6.5.9 Ensure MVS data sets for the Base TCP/IP component are protected (Manual)

Level: L1

Review the data set access authorizations defined to the ACP for the Base TCP/IP
component. Ensure these data sets are protected in accordance with the following
rules:
WRITE and ALLOCATE access to product data sets is restricted to systems programming
personnel (i.e., SMP/E distribution data sets with the prefix SYS1.TCPIP.AEZA and target
data sets with the prefix SYS1.TCPIP. SEZA).
WRITE and ALLOCATE access to the data set(s) containing the Data and Profile
configuration files is restricted to systems programming personnel.
NOTE: If any INCLUDE statements are specified in the Profile configuration file, the
named MVS data sets have the same access authorization requirements.
WRITE and ALLOCATE access to the data set(s) containing the Data and Profile
configuration files is logged.
NOTE: If any INCLUDE statements are specified in the Profile configuration file, the
named MVS data sets have the same logging requirements.
WRITE and ALLOCATE access to the data set(s) containing the configuration files shared
by TCP/IP applications is restricted to systems programming personnel.
NOTE: For systems running the TSS ACP replace the WRITE and ALLOCATE with WRITE,
UPDATE, CREATE, CONTROL, SCRATCH, and ALL.

## 6.6.1 Ensure configuration statements for the TN3270E Telnet Server are configured. (Manual)

Level: L1

Review the configuration statements in the Telnet profile and ensure they conform to
the specifications below:
NOTE: If the INCLUDE statement is coded in the Telnet profile, the data set specified on
this statement must be checked for the following items as well.
The TNSACONFIG statement, if used, specifies the COMMUNITY parameter with a value
other than "public"
TELNETPARMS block (one defined for each port the server is listening to, typically
ports 23 and 992)
The TELNETPARMS INACTIVE and KEEPINACTIVE statements are coded within each
TELNETPARMS statement block and specifies a value between 1 and 900.
INACTIVE and KEEPINACTIVE statements should not be coded with a value greater than
900 or 0. 0 disables the inactivity timer check.
NOTE: The INACTIVE and KEEPINACTIVE statement can appear in both TELNETGLOBAL
and TELNETPARM statement blocks.
The TELNETPARMS TKOSPECLURECON statement should not be coded or it should be
commented out.
BEGINVTAM block (one or more defined)
The BEGINVTAM RESTRICTAPPL statement is not coded or it should be commented out.

## 6.6.2 Ensure VTAM session setup controls for the TN3270E Telnet Server are configured (Manual)

Level: L1

Review the BEGINVTAM configuration statements in the Telnet profile. Ensure they
conform to the specifications below.
NOTE: If the INCLUDE statement is coded in the Telnet profile, the data set specified on
this statement must be checked for the following items as well.
Within each BEGINVTAM statement block, one BEGINVTAM USSTCP statement is coded that
specifies only the table name operand. No client identifier, such as host name or IP
address, is specified so the statement applies to all connections not otherwise
controlled.
The USS table specified on each “backstop” USSTCP statement mentioned above is
coded to allow access only to session manager applications and NC PASS applications
Within each BEGINVTAM statement block, additional BEGINVTAM USSTCP statements that
specify a USS table that allows access to other applications may be coded only if the
statements include a client identifier operand that references only secure terminals.
Any BEGINVTAM DEFAULTAPPL statement that does not specify a client identifier, or
specifies any type of client identifier that would apply to unsecured terminals, specifies a
session manager application or an NC PASS application as the application name
For z/OS systems, any BEGINVTAM LUMAP statement, if used with the DEFAPPL operand
and applied to unsecured terminals, specifies only a session manager application or an
NC PASS application.

## 6.6.3 Ensure Warning banner for the TN3270 Telnet Server is configured (Manual)

Level: L1

Review all USS tables referenced in BEGINVTAM USSTCP statements in the Telnet profile.
Ensure the MSG10 text specifies a logon banner.
Within the TN3270 Telnet Server, the banner can be implemented through the USS
table that is specified on a BEGINVTAM USSTCP statement. The text associated with
message ID 10 (i.e., MSG10) in the USS table is sent to clients that are subject to
USSTCP processing.

## 6.6.4 Ensure AT-TLS protection is enabled for the TN3270 Telnet Server (Manual)

Level: L1

The system programmer will review the TTLSPORT and TELNETPARMS CONNTYPE
statements and/or the TELNETGLOBALS statement in the Telnet profile. Ensuring that they
conform to the requirements specified below.
Each TELNETPARMS block specifies the TTLSEPORT statement, and the PORT statement is
not used.
The TELNETPARMS CONNTYPE statement is coded within each TELNETPARMS block with
either the SECURE, NEGTSECURE or NONE value.
NOTE: The CONNTYPE statement can appear in both TELNETPARMS and PARMSGROUP
statement blocks.
Use local procedures to configured AT-TLS policy rules for each of the TN3270E server
ports. While the specific requirements of each rule must accommodate the capabilities
of the communication partners (the 3270 terminal emulators) that connect to the server,
you should strive for the use of strong protection. If possible, use settings that require
the following:
 TLSv1.2 or a later version of the TLS protocol
 Cipher suites that use:
o Ephemeral Diffie-Hellman key exchange exchange (ECDHE (preferred) or
DHE)
o AES encryption (AES-GCM preferred)
o SHA256 or stronger hashes

## 6.6.5 Ensure SMF recording options for the TN3270 Telnet Server are configured (Manual)

Level: L1

The system programmer responsible for the IBM Communications Server will review the
TELNETPARMS SMFINIT and SMFTERM statements in the Telnet profile. Ensure they conform
to the requirements specified below.
NOTE: If the INCLUDE statement is coded in the Telnet profile, the data set specified on
this statement must be checked for the following items as well.
The TELNETPARMS SMFINIT statement is coded with the TYPE119 operand within each
TELNETPARMS statement block.
The TELNETPARMS SMFTERM statement is coded with the TYPE119 operand within each
TELNETPARMS statement block.

## 6.6.6 Ensure Startup user account for the z/OS UNIX Telnet Server is defined (Manual)

Level: L1

Ensure that the EZATNTLE program and its alias otelnetd are defined to RACF, no access
is granted, and WARN mode is not enabled. The following commands provide a sample of
how this can be accomplished.

```text
rdef program otelnetd addmem('sys1.tcpip.sezaload'//nopadchk) -data('Reference SRR PDI # IFTP0090') -
audit(all(read)) uacc(none) owner(admin)
rdef program ezatntle -
addmem('sys1.tcpip.sezaload'//nopadchk) -
data('Reference SRR PDI # IFTP0090') -
audit(all(read)) uacc(none) owner(admin)
```

A PROGRAM class refresh will be necessary and can be accomplished with the command:

```text
setr when(program) refresh
```

## 6.7.1 Ensure VTAM USSTAB definitions are being used for secured terminals (Manual)

Level: L1

The Systems programmer will verify that USSTAB definitions are only used for secure
terminals.
Only terminals that are locally attached to the host or connected to the host via secure
leased lines located in a secured area. Only authorized personnel may enter the area
where secure terminals are located.
USSTAB or LOGAPPL definitions are used to control logon from secure terminals. These
terminals can log on directly to any VTAM application (e.g., TSO, CICS, etc.) of their
choice and bypass Session Manager services. Secure terminals are usually locally
attached to the host or connected to the host via a private LAN without access to an
external network. Only authorized personnel may enter the area where secure terminals
are located.

## 6.7.2 Ensure System datasets used to support the VTAM network are secured (Manual)

Level: L1

Ensure that RACF data set rules for all VTAM system data sets restrict access to only
network systems programming staff. These data sets include libraries containing VTAM
load modules and exit routines, and VTAM start options and definition statements.
The following sample RACF commands show proper definitions/permissions for VTAM
datasets:

```text
AD 'SYS1.VTAM*.**' UACC(NONE) OWNER(SYS1) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS1.VTAM.**' ID() ACC(A)
AD 'SYS1.VTAMLIB.**' UACC(NONE) OWNER(SYS1) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM APF DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS1.VTAMLIB.**' ID() ACC(A)
AD 'SYS1.VTAM.SISTCLIB.**' UACC(NONE) OWNER(SYS1) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM APF DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS1.VTAM.SISTCLIB.**' ID() ACC(A)
AD 'SYS3.VTAM.**' UACC(NONE) OWNER(SYS3) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('VTAM CUSTOMIZED DS: REF SRR PDI ZVTM0018')
PE 'SYS3.VTAM.**' ID() ACC(A)
AD 'SYS3.VTAMLIB.**' UACC(NONE) OWNER(SYS3) -
AUDIT(SUCCESS(UPDATE) FAILURES(READ)) -
DATA('IBM VTAM APF DS PROFILE: REF SRR PDI ZVTM0018')
PE 'SYS3.VTAMLIB.**' ID() ACC(A)
SETR GENERIC(DATASET) REFRESH
```

## 7.1.1 Ensure that all ICSF Installation Datasets are protected. (Manual)

Level: L1

Create protection profiles for each of the datasets in the list above with UACC(NONE)
To create a protection profile in the DATASET class for a specific dataset and ensure the
default permission is NONE, use the following command:

```text
RDEFINE DATASET <insert dataset name here> UACC(NONE) AUDIT(ALL)
```

## 7.1.2 Ensure that the ICSF Started Task is protected (Manual)

Level: L1

Create a protection profile in the STARTED class for the ICSF started task.
To create a protection profile in the DATASET class for a specific dataset and ensure the
default permission is NONE, use the following command:

```text
RDEFINE STARTED <ICSF started task name> UACC(NONE) STDATA(PRIVILEGED(NO) TRUSTED(NO) USER(<userid>)
```

To change the attributes of the user ID specified in the STDATA(USER(userid)) field,
please see the RACF ALTUSER command.

## 7.1.3 Ensure CSFINPV2 requires signature verification (Manual)

Level: L1

Create a protection profile in the STARTED class for the ICSF started task.
To create a protection profile in the PROGRAM class for module CSFINPV2, enter the
following command.

```text
RDEFINE PROGRAM CSFINPV2 ADDMEM('SYS1.SIEALNKE'//NOPADCHK) UACC(READ) SIGVER(SIGREQUIRED(YES) FAILLOAD(ANYBAD) SIGAUDIT(ANYBAD))
```

And then refresh the PROGRAM class with the command:

```text
SETROPTS WHEN(PROGRAM) REFRESH
```

Refer to the ICSF System Program’s Guide for additional information.

## 7.1.4 Ensure ICSF is configured to start during IPL (Manual)

Level: L1

Create the ICSFPROC and ICSF parameters in the IEASYSxx parmlib member and modify
the ICSF started procedure to accept the PRM procedure variable.

## 7.2.1 Ensure Crypto Usage Statistics are enabled (Manual)

Level: L1

Add the STATS keyword to the ICSF Installation Options Dataset and enter the following
command at an operator console:

```text
SETICSF OPTIONS,REFRESH
```

Optionally, the STATS parameter can be dynamically enabled by the following command:

```text
SETICSF OPTIONS,STATS=(ENG,SRV,ALG)
```

Please note that if ICSF is restarted, the dynamic settings for the options will be reset to
their definition in the ICSF Installation Options Dataset.

## 7.2.2 Ensure Crypto Key Lifecycle Auditing is enabled (Manual)

Level: L1

Add the AUDITKEYLIFECKDS, AUDITKEYLIFEPKDS, or AUDITKEYLIFETKDS keywords to the
ICSF Installation Options Dataset and enter the following command at an operator
console:

```text
SETICSF OPTIONS,REFRESH
```

Optionally, the key lifecycle auditing parameters can be dynamically enabled by the
following commands:

```text
SETICSF OPTIONS,AUDITKEYLIFECKDS,TOKEN=YES,LABEL=YES
SETICSF OPTIONS,AUDITKEYLIFEPKDS,TOKEN=YES,LABEL=YES
SETICSF OPTIONS,AUDITKEYLIFETKDS,TOKENOBJ=YES,SESSIONOBJ=YES
```

Please note that if ICSF is restarted, the dynamic settings for the options will be reset to
their definition in the ICSF Installation Options Dataset.

## 7.2.3 Ensure Crypto Key Usage Auditing is enabled (Manual)

Level: L1

Add the AUDITKEYUSGCKDS, AUDITKEYUSGPKDS, or AUDITKEYUSGTKDS keywords to the ICSF
Installation Options Dataset and enter the following command at an operator console:

```text
SETICSF OPTIONS,REFRESH
```

Optionally, the parameters can be dynamically enabled by the following commands:

```text
SETICSF OPTIONS,AUDITKEYUSGCKDS,TOKEN=YES,LABEL=YES
SETICSF OPTIONS,AUDITKEYUSGPKDS,TOKEN=YES,LABEL=YES
SETICSF OPTIONS,AUDITPKCS11USG,TOKENOBJ=YES,SESSIONOBJ=YES
```

Please note that if ICSF is restarted, the dynamic settings for the options will be reset to
their definition in the ICSF Installation Options Dataset.

## 7.2.4 Ensure ICSF Key Data Sets have a system backup (Manual)

Level: L1

Add the ICSF Key Data Sets to the system’s backup procedure.

## 7.2.5 Ensure ICSF Master Keys have a backup procedure (Manual)

Level: L1

Create a procedure for backing up and restoring the Crypto Express master keys.

## 7.2.6 Ensure all ICSF Key Data Sets are in Common Record Format (Manual)

Level: L1

To convert a key data set to common record format using the ICSF panels, do the
following:
1. On the ICSF Primary Menu panel, select option 2, KDS MANAGEMENT and press
ENTER.
2. When the ICSF Key Data Set Management panel appears, select the type of key
data set you want to
convert and press ENTER.
3. On the next panel, select the COORDINATED xKDS CONVERSION option and press
ENTER.
4. When the ICSF Coordinated KDS conversion panel appears, fill in the required
fields and press ENTER.

## 7.2.7 Ensure all ICSF Key Data Sets are enabled for sysplex sharing (Manual)

Level: L1

There is no dynamic activation for the KDS sysplex keywords in the installation options
dataset. To enable sysplex communication, add the following keywords to the ICSF
Installation Options Dataset and stop/restart ICSF.

```text
SYSPLEXCKDS(YES,FAIL(YES))
SYSPLEXPKDS(YES,FAIL(YES))
SYSPLEXTKDS(YES,FAIL(YES))
```

## 7.2.8 Ensure ICSF is running with FIPSMODE enabled (Manual)

Level: L1

Add the following keywords to the ICSF Installation Options Dataset and stop/restart
ICSF:

```text
FIPSMODE(YES,FAIL(YES))
```

## 7.2.9 Ensure CCA Operational Keys Are Created with WRAPENH3 Key Wrapping (Manual)

Level: L1

Add the following keywords to the ICSF Installation Options Dataset and stop/restart
ICSF:

```text
DEFAULTWRAP(WRAPENH3,WRAPENH3)
```

## 7.3.1 Ensure CSFSERV class is active (Manual)

Level: L1

Activate the CSFSERV class by issuing the following command from a TSO session:

```text
SETR CLASSACT(CSFSERV) RACLIST(CSFSERV)
```

For resources that require an update to UACC(NONE), execute the following command
from a TSO session:

```text
RALTER CSFSERV <profile name> UACC(NONE)
```

## 7.3.2 Ensure CSFKEYS class is active (Manual)

Level: L1

Activate the CSFKEYS class by issuing the following command from a TSO session:

```text
SETR CLASSACT(CSFKEYS) RACLIST(CSFSERV)
```

For resources that require an update to UACC(NONE), execute the following command
from a TSO session:

```text
RALTER CSFKEYS <profile name> UACC(NONE)
```

## 7.3.3 Ensure CRYPTOZ class is active (Manual)

Level: L1

Activate the CRYPTOZ class by issuing the following command from a TSO session:

```text
SETR CLASSACT(CRYPTOZ) RACLIST(CRYPTOZ)
```

For resources that require an update to UACC(NONE), execute the following command
from a TSO session:

```text
RALTER CRYPTOZ <profile name> UACC(NONE)
```

## 7.3.4 Ensure the XCSFKEY class is active (Manual)

Level: L1

Activate the XCSFKEY class by issuing the following command from a TSO session:

```text
SETR CLASSACT(XCSFKEY) RACLIST(CRYPTOZ)
```

## 7.3.5 Ensure ICSF Key Store Policy controls are enabled (Manual)

Level: L1

Activate the XFACILIT class by issuing the following command from a TSO session:

```text
SETR CLASSACT(XFACILIT) RACLIST(CRYPTOZ)
```

Define the Key Store Policy controls within the XFACILIT class

```text
RDEF XFACILIT CSF.CKDS.TOKEN.CHECK.LABEL.FAIL
RDEF XFACILIT CSF.PKDS.TOKEN.CHECK.LABEL.FAIL
```

## 7.3.6 Ensure ICSF Key Datasets are protected (Manual)

Level: L1

To create a profile in the DATASET class for each KDS, enter the following command:

```text
RDEFINE DATASET <insert KDS name here> UACC(NONE)
```

## 7.3.7 Ensure ICSF administrative services are protected (Manual)

Level: L1

If any of the profiles listed above are missing in the SEARCH CLASS(CSFSERV) output, the
following command can be used to define a profile.

```text
RDEFINE CSFSERV <CSFxxxx Service Name> UACC(NONE)
```

## 7.3.8 Ensure ICSF operator commands are protected (Manual)

Level: L1

For each of the ICSF operator command resource names, create a profile in the
OPERCMDS class with permissions as defined by your security administrator

```text
RDEFINE OPERCMDS <ICSF Operator Command Resource Name> UACC(NONE)
```

## 8.1.1 Ensure that JES2 system commands are protected (Manual)

Level: L1

Extended MCS support allows the installation to control the use of JES2 system
commands through RACF. These commands are subject to various types of potential
abuse. For this reason, it is necessary to place restrictions on the JES2 system
commands that can be entered by particular operators.
Some commands are particularly dangerous and should only be used when less drastic
options have been exhausted. Misuse of these commands can create a situation in
which the only recovery is an IPL.
To control access to JES2 system commands, apply the following recommendations
when implementing security:
1. Define the JES2.** resource in the OPERCMDS class with a default access of
NONE and defined so that the security product logs all access.
2. Define specific JES2 system commands to RACF and restrict access to the
appropriate personnel (e.g., operations staff, systems programming personnel,
general users).

```text
RDEFINE OPERCMDS JES2.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) `
PERMIT JES2.** CL(OPERCMDS) ID(SYSOPER) ACC(UPDATE)
SETROPTS RACL(OPERCMDS) REF
```

## 8.2.1 Ensure that JESSPOOL CLASS is active (Manual)

Level: L1

Ensure that the JESSPOOL resource class is active:
Use RACF Command:

```text
SETROPTS CLASSACT(JESSPOOL).
```

Note that you should also enable GENERICS and optionally RACLIST this class in
memory.

```text
SETROPTS GENERIC(JESSPOOL) GENCMD(JESSPOOL)
SETROPTS RACLIST(JESSPOOL)
```

Resources in the JESSPOOL class are not required for a user to access data that they
own or a SYSOUT data set that is destined to the user (via the WRITER= or DEST=).

## 8.2.2 Ensure that JES2 spool resources are protected (Manual)

Level: L1

The JESSPOOL resources may be fully qualified, be specified as generic, or be
specified with masking as indicated above.
By default, a user has access only to that user’s own JESSPOOL resources. However,
situations exist where a user legitimately requires access to jobs that run under another
user’s user ID. In particular, if a user routes SYSOUT to an external writer, the external
writer should have access to that user’s SYSOUT.
The localnodeid. resource will be restricted to only system programmers, operators,
and automated operations personnel with access of ALTER. All access will be logged.
(localnodeid. resource includes all generic and/or masked permissions, example:
localnodeid.**, localnodeid.*, etc)

```text
RDEF JESSPOOL localnodeid.** UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('PROTECT JESSPOOL AT HIGH LEVEL')
PE localnodeid.** CL(JESSPOOL) ID(syspaudt) ACC(A)
```

The JESSPOOL localnodeid.userid.jobname.jobid.dsnumber.name, whether generic
and/or masked, can be made available to users, when approved by the IAO. Access will
be identified at the minimum access for the user to accomplish the users function,
SERVICE(READ, UPDATE, DELETE, ADD). All access will be logged. An example is
team members within a team, providing the capability to view, help, and/or debug other
team member jobs/processes. If frequent situations occur where users working on a
common project require selective access to each other's jobs, then the installation may
delegate to the individual users the authority to grant access, but only with the approval
of the IAO.

```text
RDEF JESSPOOL localnode.userid.jobname.jobid.dsnumber.name –
UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) –
DATA('PROTECT JESSPOOL')
PE _localnode.userid.jobname.jobid.dsnumber.name_ CL(JESSPOOL) ID() ACC(R)
```

If IBM’s SDSF product is installed on the system, resources defined to the JESSPOOL
resource class control functions related to jobs, output groups, and SYSIN/SYSOUT
data sets on various SDSF panels.

## 8.2.3 Ensure that JES2 trace resources are protected (Manual)

Level: L1

Ensure the following resources are defined to the JESSPOOL resource class with a
UACC(NONE):

```text
localnodeid.jesid.$TRCLOG.jobid.*.JESTRACE
```

Where localnodeid is the local NJE node, jesid is the user ID assigned to the JES2
address space, and jobid is the jobid of the $TRCLOG job.

## 8.2.4 Ensure that JESNEWS resources are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The jesname.UPDATE.JESNEWS resource is defined to the OPERCMDS resource
class with a default access of NONE and all access is logged.
NOTE: jesname is typically the name of the JES2 subsystem. Refer to the
SUBSYS report and locate the entry with the description of PRIMARY JOB
ENTRY SUBSYSTEM. The SUBSYSTEM NAME of this entry is the name of the
JES2 subsystem.
2. Access authorization to the jesname.UPDATE.JESNEWS resource in the
OPERCMDS class restricts CONTROL access to the appropriate personnel (i.e.,
users responsible for maintaining the JES News data set) and all access is
logged.
Examples of setting up proper protection are shown here:

```text
RDEF OPERCMDS JES2.UPDATE.JESNEWS UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('MANAGE JESNEWS FUNCTION')
PERMIT JES2.UPDATE.JESNEWS CLASS(OPERCMDS) ID() ACCESS(CONTROL)
```

## 8.3.1 Ensure that JESJOBS CLASS is set up (Manual)

Level: L1

Create generic resources for each of the high-level qualifiers in the list above to act as a
backstop for each function or access according to the descriptions in the sections.

## 8.3.2 Ensure CANCEL JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The CANCEL.nodename.userid.jobname resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the CANCEL.nodename.userid.jobname resource in the
JESJOBS class restricts ALTER access to the appropriate personnel (i.e., users
allowed to cancel the specified jobname) and all access is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS CANCEL .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict CANCEL')
PERMIT CANCEL.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(ALTER)
```

## 8.3.3 Awareness of the ENCRYPT JESJOBS profiles (Manual)

Level: L1

Define appropriate resources of the form:

```text
ENCRYPT.nodename.userid.jobname.dsname
```

Specify the KeyLabel to use in the KEYLABEL field of the JES segment of the profile.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS ENCRYPT.* UACC(READ) OWNER(ADMIN) JES(KEYLABEL(DEFAULTKEY) DATA('Encrypt everything')
```

## 8.3.4 Ensure GROUPREG JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The GROUPREG.nodename.grpname.userid resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the GROUPREG.nodename.grpname.userid resource in the
JESJOBS class restricts READ access to the appropriate personnel (i.e., users
allowed to register jobs to the specified grpname) and all access is logged.
NOTE: The user ID that owns a JOBGROUP is always allowed to register a job that
they own to a JOBGROUP without performing a check of the resource or generating an
audit record.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS GROUPREG.* UACC(NONE) OWNER(ADMIN) DATA('JOBGROUP registration') PERMIT GROUPREG.nodename.grpname.userid CLASS(JESJOBS) ID() ACCESS(READ)
```

## 8.3.5 Ensure HOLD JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The HOLD.nodename.userid.jobname resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the HOLD.nodename.userid.jobname resource in the
JESJOBS class restricts UPDATE access to the appropriate personnel (i.e., users
allowed to hold the specified jobname) and all access is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS HOLD .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict HOLD')
PERMIT HOLD.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(UPDATE)
```

## 8.3.6 Ensure JOBCLASS JESJOBS profiles are protected (Manual)

Level: L1

If job class protection is required, ensure the following items are in effect:
1. Enable protection by defining one or both of the following non-generic profiles in
the FACILITY class:
JES.JOBCLASS.SUBMITTER - verify job submitter access to the job class
JES.JOBCLASS.OWNER - verify job owner access to the job class
2. The JOBCLASS.* resource is defined to the JESJOBS resource class with a
default access of READ and all access is logged.
3. Define JOBCLASS.nodename.jobclass.jobname resource to the JESJOBS
resource class with a default access of NONE and all access is logged for each
job class that needs to be controlled.
4. Access authorization to the JOBCLASS.nodename.jobclass.jobname resource in
the JESJOBS class restricts READ access to the appropriate users and all
access is logged.
Alternatively, if jobname usage is being controlled by SUBMIT resource profiles,
you could define JOBCLASS.nodename.jobclass.* with a UACC of NONE and then a
resource with allowed job names JOBCLASS.nodename.jobclass.jobname with a
UACC of READ,

## 8.3.7 Ensure JOBNFY JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The JOBNFY.nodename.jobclass.jobname resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the JOBNFY.nodename.jobclass.jobname resource in the
JESJOBS class restricts READ access to the appropriate personnel and all access
is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS JOBNFY .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict HTTP POST')
PERMIT JOBNFY.nodename.jobclass.jobname CLASS(JESJOBS) ID() ACCESS(READ)
```

## 8.3.8 Ensure MODIFY JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The MODIFY.nodename.userid.jobname resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the MODIFY.nodename.userid.jobname resource in the
JESJOBS class restricts UPDATE access to the appropriate personnel (i.e., users
allowed to modify the specified jobname) and all access is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS MODIFY .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict MODIFY')
PERMIT MODIFY.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(UPDATE)
```

## 8.3.9 Ensure PURGE JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The PURGE.nodename.userid.jobname resource is defined to the JESJOBS resource
class with a default access of NONE and all access is logged.
2. Access authorization to the PURGE.nodename.userid.jobname resource in the
JESJOBS class restricts ALTER access to the appropriate personnel (i.e., users
allowed to purge the specified jobname) and all access is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS PURGE .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict PURGE')
PERMIT PURGE.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(ALTER)
```

## 8.3.10 Ensure RELEASE JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The RELEASE.nodename.userid.jobname resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the RELEASE.nodename.userid.jobname resource in the
JESJOBS class restricts UPDATE access to the appropriate personnel (i.e., users
allowed to release the specified jobname) and all access is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS RELEASE .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict RELEASE ')
PERMIT RELEASE.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(UPDATE)
```

## 8.3.11 Ensure REROUTE JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The REROUTE.nodename.userid.jobname resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the REROUTE.nodename.userid.jobname resource in the
JESJOBS class restricts UPDATE access to the appropriate personnel (i.e., users
allowed to reroute the specified jobname) and all access is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS REROUTE .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict REROUTE ')
PERMIT REROUTE.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(UPDATE)
```

## 8.3.12 Ensure SPIN JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The SPIN.nodename.userid.jobname resource is defined to the JESJOBS resource
class with a default access of NONE and all access is logged.
2. Access authorization to the SPIN.nodename.userid.jobname resource in the
JESJOBS class restricts CONTROL access to the appropriate personnel (i.e., users
allowed to SPIN the output for the specified jobname) and all access is logged.
Examples of setting up protection are shown here:

```text
RDEF JESJOBS SPIN .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict SPIN ')
PERMIT SPIN.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(CONTROL)
```

## 8.3.13 Ensure SPOOLIO JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The SPOOLIO.nodename.jobname.jobid.cbname resource is defined to the JESJOBS
resource class with a default access of NONE and all access is logged.
2. Access authorization to the SPOOLIO.nodename.jobname.jobid.cbname resource
in the JESJOBS class restricts READ access to the appropriate personnel (i.e.,
Systems personnel responsible for diagnosing JES2 and z/OS problems) and all
access is logged.
Examples of setting up protection are shown here:

```text
RDEF JESJOBS SPOOLIO .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict SPOOL read ')
PERMIT SPOOLIO.nodename.jobname.jobid.cbname CLASS(JESJOBS) ID() ACCESS(READ)
```

## 8.3.14 Ensure START JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The START.nodename.userid.jobname resource is defined to the JESJOBS resource
class with a default access of NONE and all access is logged.
2. Access authorization to the START.nodename.userid.jobname resource in the
JESJOBS class restricts CONTROL access to the appropriate personnel (i.e., users
allowed to start the specified jobname) and all access is logged.
Examples of setting up protection are shown here:

```text
RDEF JESJOBS START .* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Restrict START ')
PERMIT START.nodename.userid.jobname CLASS(JESJOBS) ID() ACCESS(CONTROL)
```

## 8.3.15 Ensure SUBMIT JESJOBS profiles are protected (Manual)

Level: L1

Ensure the following items are in effect:
1. The SUBMIT.nodename.jobname.userid resource is defined to the JESJOBS
resource class with a default access of READ and all access is logged.
2. Access authorization to the SUBMIT.nodename.jobname.userid resource in the
JESJOBS class restricts NONE access to for the combinations that require restricted
usage with all access is logged.
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS START .* UACC(READ) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Allow general SUBMIT ')
```

Control users that can submit jobs that start with PROD*

```text
RDEF JESJOBS START .*.PROD*.* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Contol PROD* jobnames ')
PERMIT START .*.PROD*.* CLASS(JESJOBS) ID() ACCESS(READ)
```

Jobs that start with PROD* can only be run by the PRODUSER user ID

```text
RDEF JESJOBS START .*.PROD*.* UACC(NONE) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('Contol PROD* jobnames ')
RDEF JESJOBS START .*.PROD*.PRODUSER UACC(READ) OWNER(ADMIN) AUDIT(ALL(READ)) DATA('PROD* jobnames must have PRODUSER id')
```

## 8.4.1 Ensure that data sets on SPOOL are encrypted as required (Manual)

Level: L1

There are two ways to request encryption of data on spool:
 Specify key labels in the JESJOBS resource class profiles. This is done using the
KEYLABEL keyword in the JES segment of the JESJOBS resource class profile

```text
ENCRYPT.nodename.userid.jobname.dsname
```

 Specify the DSKEYLBL= keyword on the DD statement for instream data (DD * or
DD DATA) or SYSOUT (DD SYSOUT=). In order to specify DSKEYLBL the user
must have READ access to one of the two FACILITY class profiles.
JES.ENCRYPT.OWNER for SYSOUT and instream data in PROCs and INCLUDEs.
JES.ENCRYPT.SUBMITTER for all other instream data sets (processed during input
phase).
Examples of setting up proper protection are shown here:

```text
RDEF JESJOBS ENCRYPT.* UACC(READ) OWNER(ADMIN) JES(KEYLABEL(DEFAULTKEY) DATA('Encrypt everything')
RDEF JESJOBS ENCRYPT.nodename.PRODUSER.* UACC(READ) OWNER(ADMIN) JES(KEYLABEL(PRODKEY)) DATA('Encrypt production stuff')
RDEF FACILITY JES.ENCRYPT.OWNER UACC(READ) OWNER(ADMIN)  DATA('Allow DSKEYLBL=')
```

## 8.4.2 Require user identification (Manual)

Level: L1

Issue the following command from TSO

```text
SETROPTS LIST
```

Ensure JES-BATCHALLRACF is active.

## 8.4.3 Ensure that the JES(BATCHALLRACF) SETROPTS value is set to JES(BATCHALLRACF) (Manual)

Level: L1

Issue the following command from TSO.

```text
SETROPTS LIST
```

Ensure JES-BATCHALLRACF is active.

## 8.4.4 Ensure that the JES(XBMALLRACF) SETROPTS value is set to JES(XBMALLRACF) (Manual)

Level: L1

Ensure that JES(XBMALLRACF) SETROPTS value is set to JES(XBMALLRACF). This
specifies that JES is set to test for a user ID and password on the job statement or for
propagated RACF identification information for all jobs run under the execution batch
monitor.
Evaluate the impact associated with implementation of the control option. Develop a
plan of action to implement the control option as specified in the example below:
RACF Command SETR LIST will show the status of RACF Controls including a status of
JES-XBMALLRACF.
XBMALLRACF is activated with the command:

```text
SETR XBMALLRACF
```

## 8.5.1 Ensure that access (read, update and allocate) to the data sets used by JES2 is controlled (Manual)

Level: L1

Confirm that trace files are covered by a RACF DATASET profile with the following
attributes:
 UACC(NONE)
 No ID(*) on the access list
 Not in WARNING mode
 Access is restricted to system programmers and started tasks that perform GTF
processing
 All accesses are being logged

## 8.5.2 Ensure that access to any PROCLIB data sets used by JES2 is protected from unintended updates (Manual)

Level: L1

Use the $D PROCLIB(*) command to get a complete list of data sets used for PROBLIB:

```text
PROCLIB(PROC00)    STATIC LIBRARY,
                   DD(1)=(DSNAME=SYS1.PROCLIB,     <== Data set name
                   VOLSER=J2SHR2,UNIT=SYSALLDA),
                   DD(2)=(DSNAME=SYS1.PROCLIB,
                   VOLSER=J2SHR2,UNIT=SYSALLDA),
                   DD(3)=(DSNAME=SYS1.PROCLIB,
                   VOLSER=J2SHR2,UNIT=SYSALLDA)
$HASP319 PROCLIB(PROC01)
PROCLIB(PROC01)    STATIC LIBRARY,
                   DD(1)=(DSNAME=SYS1.PROCLIB,
                   VOLSER=J2SHR2,UNIT=SYSALLDA)
$HASP319 PROCLIB(PROC02)
PROCLIB(PROC02)    DD(1)=(DSNAME=SYS1.PROCLIB,
                   VOLSER=J2SHR2),
                   DD(2)=(DSNAME=SYS1.PROCLIB.POK,
                   VOLSER=ZDR31),
                   DD(3)=(DSNAME=SYS1.PROCLIB.INSTALL,
                   VOLSER=ZDR31)
```

Use the ESM data set authorization to restrict write and/or greater access to appropriate
system programming personnel.

## 8.5.3 Ensure that RACF is called for data sets opened by JES2 (Manual)

Level: L1

Update the SHEDxx PARMLIB member listed in the output of the D PPT command to
remove the NOPASS specification for HASJES20
8.6 Device Management
This section describes the Enable Encryption of Device Management
recommendations.

## 8.6.1 Ensure that JES2 output devices are controlled (Manual)

Level: L1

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

JES2 is typically the name of the JES2 subsystem. Refer to the SUBSYS report and
locate the entry with the description of PRIMARY JOB ENTRY SUBSYSTEM. The
SUBSYSTEM NAME of this entry is the name of the JES2 subsystem.
 OFFn, where n is the number of the offload transmitter. Determine the numbers
by searching for OFF( in the JES2 parameters.
 PRTn, where n is the number of the local printer. Determine the numbers by
searching for PRT( in the JES2 parameters.
 PUNn, where n is the number of the local card punch. Determine the numbers by
searching for PUN( in the JES2 parameters.
 Nodename is the NAME parameter value specified on the NODE statement.
Review the JES2 parameters for NJE node definitions by searching for NODE( in
the report.
 Rnnnn.PRm, where nnnn is the number of the remote workstation and m is the
number of the printer. Determine the numbers by searching for .PR in the JES2
parameters.
 Rnnnn.PUm, where nnnn is the number of the remote workstation and m is the
number of the punch. Determine the numbers by searching for .PU in the JES2
parameters.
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
RDEF WRITER JES2.LOCAL.** owner(admin) AUDIT(ALL) UACC(NONE) - data('Reference SRR PDI ZJES0031')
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

## 8.6.2 Ensure that bypass label processing (BLP=) is not set on any JOBCLASS (Manual)

Level: L1

Use the command to alter the current BLP processing for any job class that specified
BLP=YES.

```text
$T JOBCLASS(x),BLP=NO
e.g.
$T JOBCLASS(A),BLP=NO
```

Also examine the JES2 initialization parameters to determine if the BLP=YES specification
is specified.
Note that the JOBCLASS specifications in the initialization parameters only apply when a
JES2 system is COLD started (the saved settings are used on all warm starts). Examining
the setting in the initialization parameters is not sufficient to determine what the system
is actually using.
To determine the initialization data sets being used by this JES2 instance, use the
command:

```text
$D INITINFO
          $HASP825 INITINFO
$HASP825 INITINFO  --- Command used to start JES2
$HASP825           S JES2,N=ZOS203,M=SPOOLZ23,PARM=(COLD,NOREQ)
$HASP825           --- HASPPARM data sets read
$HASP825           DSN=SYS1.PARMLIB(SPOOLZ23),VOLSER=J2SHR2,
$HASP825           CARDS=462,
$HASP825           DSN=SYS1.PARMLIB(DYEXIT21),CARDS=124,
$HASP825           DSN=SYS1.PARMLIB(NULL),VOLSER=J2SHR2,CARDS=1
```

## 8.6.3 Ensure that use of JES2 input sources are controlled (Manual)

Level: L1

Ensure the following items are in effect:
1. The JESINPUT resource class is active.
2. The resources below are protected by generic and/or fully qualified profiles
defined to the JESINPUT resource class.
INTRDR (internal reader for batch jobs)
nodename (NJE node)
OFFn.* (spool offload receiver)
Rnnnn (RJE workstation)
RDRnn (local card reader)
STCINRDR (internal reader for started tasks)
TSUINRDR (internal reader for TSO logons)
3. UACC(NONE) is specified for all resources.
NOTE: UACC(READ) is allowed for input sources that are permitted to submit
jobs for all users. Currently, there is no guidance on which input sources are
appropriate for UACC(READ). However, common sense should prevail during
the analysis. For example, UACC(READ) would typically be inappropriate for
RJE, NJE, offload, and STC input sources.

## 8.7.1 Ensure that RJE workstations and NJE nodes are controlled (Manual)

Level: L1

Configure associated PROFILEs TO exist for all RJE/NJE sources and review the
authorizations for these remote facilities.

## 8.7.2 Ensure that RJE workstations and NJE nodes are controlled (Manual)

Level: L1

RJE user IDs
Note that this guidance addresses RJE Workstations that are "Dedicated". If an RJE
workstation is dedicated, the assumption is that the RJE to host connection is hard-
wired between the RJE and host. In this case the RMT definition statement will contain
the keyword LINE= which specifies that this RJE is only connected via that one LINE
statement.
a) Review the JES2 parameters for RJE workstation definitions
b) Ensure the RJE workstation user IDs are defined as follows:
 A user ID of RMTnnnn is defined to RACF for each RJE workstation, where nnnn
is the number on the RMT statement.
 No user ID segments (e.g., TSO, CICS, etc.) are defined.
 Restricted from accessing all data sets and resources with exception of the
corresponding JESINPUT-class profile for that remote.
Review Chapter 17 of RACF Security Admin Guide. The following is an example that
show proper implementation:

```text
AG RMTGRP OWNER(ADMIN) SUPGROUP(ADMIN)
AU RMT777 NAME('RMT RJE 777') DFLTGRP(RMTGRP) OWNER(RMTGRP) DATA('COMPLY WITH ZJES0011') NOPASS RESTRICTED
PE RMT777 CL(JESINPUT) ID(RMT777)
```

c) Ensure that a FACILITY-Class profile exists in the format RJE.RMTnnnn where nnn
identifies the remote number.
A command example is shown here:

```text
RDEF FACILITY RJE.RMT777 UACC(NONE) OWNER(ADMIN) DATA('COMPLY WITH ZJES0011 FOR RJE 777')
```

## 9.1 Ensure that z/OS UNIX SURROGAT resources are protected (Automated)

Level: L1

RACF rules for all BPX.SRV.userid SURROGAT resources must specify a default
access of NONE
A sample is provided here:

```text
RALTER SURROGAT BPX.SRV.userID UACC(NONE)
```

RACF access lists for all BPX.SRV.userid SURROGAT resources must restrict access
to system software processes (e.g., web servers) that act as servers under z/OS UNIX.

## 9.2 Ensure that resources protecting superuser capabilities in the UNIXPRIV class are protected (Automated)

Level: L1

Specify a default access of NONE and refresh the UNIXPRIV class:

```text
RALTER UNIXPRIV SUPERUSER.FILESYS UACC(NONE)
SETROPTS RACLIST(UNIXPRIV) REFRESH
```

## 9.3 Ensure that general users are not allowed to change their file ownership (Automated)

Level: L1

Delete the profile and refresh the UNIXPRIV class.

```text
RDELETE UNIXPRIV CHOWN.UNRESTRICTED
SETROPTS RACLIST(UNIPRIV) REFRESH
```

## 9.4 Ensure that RESTRICTED users cannot access UNIX files to which they are not explicitly permitted (Automated)

Level: L1

Define the profile and refresh the UNIXPRIV class.

```text
RDEFINE UNIXPRIV RESTRICTED.FILESYS.ACCESS UACC(NONE)
SETROPTS RACLIST(UNIPRIV) REFRESH
```

## 9.5 Ensure that newly assigned UIDs and GIDs are unique values (Automated)

Level: L1

Define the profile and refresh the UNIXPRIV class.

```text
RDEFINE UNIXPRIV SHARED.IDS UACC(NONE)
SETROPTS RACLIST(UNIPRIV) REFRESH
```

## 9.6 Ensure that z/OS UNIX user accounts are defined (Automated)

Level: L1

The systems programmer will verify that each user account is defined as specified
below:
NOTE: This check only applies to users of z/OS UNIX (i.e., users with an OMVS profile
defined).
1. A unique UID number (except for UID(0) users)
2. A unique HOME directory (except for UID(0) and other system task accounts)
3. Shell program specified as “/bin/sh”, “/bin/tcsh”, “/bin/echo”, or “/bin/false”
NOTE: The shell program must have one of the specified values. The HOME directory
must have a value (i.e., not be allowed to default).

## 9.7 Ensure that RACF Classes required to secure the z/OS UNIX environment are active (Automated)

Level: L1

Ensure that the required classes are active:

```text
SETROPTS CLASSACT(FACILITY SURROGAT UNIXPRIV)
```

## 9.8 Ensure that RACF Classes required to secure the z/OS UNIX environment are RACLISTed (Automated)

Level: L1

Ensure that the required classes are RACLISTed:

```text
SETROPTS RACLIST(FACILITY SURROGAT UNIXPRIV)
```

## 9.9 Ensure that the user account for the z/OS UNIX kernel (OMVS) is defined to the security database (Automated)

Level: L1

If the output of the LU OMVSKERN TSO command has a TSO segment:

```text
ALU OMVSKERN NOTSO
```

If the output of the LU OMVSKERN CICS command has a CICS segment:

```text
ALU OMVSKERN NOCICS
```

If the output of the LU OMVSKERN OMVS command are not consistent with the
recommendation:

```text
ALU OMVSKERN OMVS(OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
```

## 9.10 Ensure that z/OS UNIX automount configuration files are protected (Automated)

Level: L1

Review the settings in /etc/auto.master and /etc/mapname for z/OS UNIX security
parameters and ensure that the values conform to the specifications below.
The /etc/auto.master HFS file (and the use of Automount) is optional.
The setuid parameter and the security parameter have a significant security impact. For
this reason, these parameters must be explicitly specified and not be allowed to default.
Each MapName file will specify the setuid NO and security YES statements for each
automounted directory.
If there is a deviation from the required values, documentation must exist for the
deviation.
Security NO disables security checking for file access. Security NO is only allowed on
test and development domains.
Setuid YES allows a user to run under a different UID/GID identity. Justification
documentation is required to validate the use of setuid YES.

## 9.11 Ensure that z/OS UNIX security parameters in /etc/inetd.conf are configured (Automated)

Level: L1

Review the settings in /etc/inetd.conf file determine if every entry in the file
represents a service that is actually in use. Services that are not in use must be
disabled to reduce potential security exposures.
The following services must be disabled in /etc/inetd.conf unless justified and
documented:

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

## 9.12 Ensure that z/OS UNIX OMVS parameters in IEASYSxx are configured (Automated)

Level: L1

Assure that OMVS settings are not defaulting with the OMVS=(xx,xx) parameter set.

## 9.13 Ensure that z/OS UNIX BPXPRMxx parameters in PARMLIB are set for security (Automated)

Level: L1

Review the logical PARMLIB data sets, example: SYS1.PARMLIB(BPXPRMxx), for the
following UNIX Parameter Keywords and Values:

```text
Parameter Keyword Value
SUPERUSER BPXROOT
TTYGROUP TTY
STEPLIBLIST /etc/steplib
USERIDALIASTABLE Will not be specified.
ROOT SETUID will be specified
MOUNT NOSETUID
SETUID (for Vendor-provided files)SECURITY
STARTUP_PROC OMVS
UMASK specify that other write bits are not ON
```

Most of runtime parameters can be dynamically changed with z/OS commands like:

```text
SET OMVS=(XX,XX)
SETOMVS parameter=value
```

## 9.14 Ensure that z/OS UNIX permission bits and audit bits are configured to audit sensitive file access (Automated)

Level: L1

The permissions bits for a unix file can be modified by the command:

```text
chmod mode pathname
```

The audit bits for a unix file can be modified by the command:

```text
chaudit attr pathname
File                       Recommended permission bits Recommended audit attributes
/usr/lpp/tcpip/sbin/syslogd   1740                         rwx=f /etc/syslog.conf       0744                         w=sf,rx+f /etc/hosts               0744                         w=sf,rx+f /etc/protocol               0744                         w=sf,rx+f /etc/resolv.conf       0744                         w=sf,rx+f /etc/services               0744                         w=sf,rx+f /usr/lpp/tcpip/bin       0755                         w=sf,rx+f /usr/lpp/tcpip/sbin       0755                         w=sf,rx+f
```

## 9.15 Ensure that BPX resources are protected (Automated)

Level: L1

Assure the following are true:
1. RACF rules for the BPX.** resource specify a default access of NONE.
2. There are no RACF user access to the BPX.** resource.
3. There is no RACF rule for BPX.SAFFASTPATH defined.
4. RACF rules for each of the BPX resources specify a default access of NONE.
5. RACF rules for each of the BPX resources restrict access to appropriate system
tasks or systems programming personnel.

## 9.16 Ensure that security parameters in etc/profile are configured (Automated)

Level: L1

If not as required, the /etc/profile following entries must be modified/created

```text
umask 077
readonly LOGNAME
```

## 9.17 Ensure that security commands in /etc/rc are safe (Automated)

Level: L1 , L2

Remove/Change the non-conforming lines from the script.

## 9.18 Ensure that the BPXROOT user account is configured (Manual)

Level: L1

```text
ALU BPXROOT OMVS(OMVS(UID(0) HOME('/') PROGRAM('/bin/sh'))
PE BPX.DAEMON CLASS(FACILITY) ID(BPXROOT) DELETE
```

## 9.19 Ensure that each RACF group for UNIX is defined with a unique GID (Automated)

Level: L1

Assign a unique value. Be sure to change group ownership of existing UNIX files
accordingly. The following command can locate files owned by a GID (88, in this
example):

```text
Find / -group 88
```

## 9.20 Ensure that data sets used as step libraries in /etc/steplib are configured (Automated)

Level: L1

Modify the profile(s) to restrict access to system programmers, and to log accesses:

```text
ALTDSD <dataset-profile-name> UACC(NONE) AUDIT(ALL(UPDATE))
```

## 9.21 Ensure that ability to switch into superuser mode is restricted (Automated)

Level: L1

Set the universal access to NONE and refresh the FACILITY class:

```text
RALTER FACILITY BPX.SUPERUSER UACC(NONE)
SETROPTS RACLIST(FACILITY) REFRESH
```

## 9.22 Ensure file permission for universal write is restricted (Automated)

Level: L1

Change the UACC attribute to NONE

```text
ALTDSD ‘ZFS.DATASET’ UACC(NONE)
```

## 9.23 Ensure USS Telnet server is not active (Automated)

Level: L1

Remove the otelnet entry from /etc/inetd.conf and the otelnetd entry from
/etc/services (or hlq.ETC.SERVICES dataset).

## 9.24 Ensure rlogin is not active (Manual)

Level: L1

Remove the login entry from /etc/inetd.conf and the login entry from /etc/services
(or hlq.ETC.SERVICES dataset).

## 9.25 Ensure changes to UNIX file security are logged (Manual)

Level: L1

Enable logging for all attempts to change UNIX file security attributes.
From the TSO command line, enter the following command from a user ID with the
AUDITOR attribute:

```text
SETROPTS LOGOPTIONS(ALWAYS(FSSEC))
```

## 9.26 Ensure that programs cannot execute from the /tmp directory (Automated)

Level: L1

Protect /tmp in the FSEXEC class and activate and RACLIST the class.
From the TSO command line, enter the following command from a user ID with the
SPECIAL attribute:

```text
RDEFINE FSEXEC /tmp UACC(NONE)
SETROPTS CLASSACT(FSEXEC) RACLIST(FSEXEC)
```

## 9.27 Ensure that data sets containing user file systems do not have the user ID as the high-level qualifier (Manual)

Level: L1

Establish a plan by which to replace these file systems. Modify your provisioning steps
(for example, your automount policy) to discontinue the user ID-based naming
convention in the high-level qualifier.

## 9.28 Ensure that daemons are running with z/OS UNIX level security (Automated)

Level: L1

Establish a plan by which to identify programs that are executed by the daemon
application, define them to program control, and then define BPX.DAEMON in the FACILITY
class.

## 9.29 Ensure that servers are running with z/OS UNIX level security (Automated)

Level: L1

Establish a plan by which to identify programs that are executed by the server
application, define them to program control, and then define BPX.SERVER in the FACILITY
class.

## 9.30 Ensure that file systems containing critical data are protected from access using profiles in the FSACCESS class (Manual)

Level: L1 , L2

For each data set containing critical data, define an FSACCESS profile (discrete or generic
as the nature of the data requires) with the following attributes:
• UACC(NONE)
• No ID(*) on the access list
• Not in WARNING mode
• READ access is restricted to only those who need to access the critical data and to
those managing the security of the files and directories within the file system
• All accesses are being logged

## 9.31 Ensure that file systems are mounted read-only wherever possible (Manual)

Level: L1 , L2

For each Read/Write-mounted file system in which you don’t expect data to change,
plan to remount it in read-only mode as application availability allows, and update the
BPXPRMxx member of SYS1.PARMLIB to make the change effective at the next IPL

## 9.32 Ensure that file systems are mounted with set-id files disabled wherever possible (Manual)

Level: L1

For each file system in which you don’t expect set-id files to exist, plan to remount it
with the NOSETUID option as application availability allows, and update the BPXPRMxx
member of SYS1.PARMLIB to make the change effective at the next IPL

## 9.33 Ensure that no file systems are mounted with security disabled (Automated)

Level: L1

For each file system mounted with the NOSECURITY option, plan to remount it without the
NOSECURITY option as application availability allows and update the BPXPRMxx member of
SYS1.PARMLIB to make the change effective at the next IPL
