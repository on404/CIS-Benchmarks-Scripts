# Remediation steps - CIS IBM zSecure Suite STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ZSEC-00-000040 Access to IBM Security zSecure installation data sets must be properly restricted and logged. (Manual)

Level: CAT II

Ensure ALTER access to zSecure installation data sets is restricted to systems
programmers, and all failures and successful UPDATE and higher access is logged.
READ access can be permitted to auditors, security administrators (domain level and
decentralized), batch jobs that perform ESM maintenance, and trusted STC users.
The installing systems programmer will identify and document the product data sets and
categorize them according to who will require UPDATE and higher access and if
required that all successful UPDATE and higher access is logged. The installing
systems programmer will identify if any additional groups need READ access for
specific zSecure installation data sets, and once documented will work with the
information system security officer (ISSO) to ensure they are properly restricted to the
ESM active on the system.
The following commands are provided as a RACF sample for implementing zSecure
installation data set controls. Please convert these commands for any other ESM:
ad 'hlq.zsec.inst.dsn' uacc(none) owner(zSecure owner) -
audit(success(update) failures(read))
pe 'hlq.zsec.inst.dsn' id(AUDTAUDT, SECAAUDT, SECBAUDT, SECDAUDT,
TSTCAUDT) access(READ)
pe 'hlq.zsec.inst.dsn' id(SYSPAUDT) access(ALTER)

## 1.2 ZSEC-00-000060 Access to IBM Security zSecure STC data sets must be properly restricted and logged. (Manual)

Level: CAT II

Ensure that READ and higher access to zSecure STC data sets is restricted to
authorized users, and all failures and successful UPDATE and higher access is logged.
Appropriate access can be permitted to auditors, decentralized security administrators,
security administrators, automated operation STCs/batch jobs, batch jobs performing
ESM maintenance, trusted STC users and systems programmers.
The following commands are provided as a sample for implementing zSecure STC data
set controls:

```text
ad 'hlq.zsec.alert.ckfreeze' uacc(none) owner(zSecure owner) -audit(success(update) failures(read))
pe 'hlq.zsec.alert.ckfreeze' id(SYSPAUDT, TSTCAUDT) access(READ)
ad 'hlq.zsec.access.monitor.dsn' uacc(none) owner(zSecure owner) -audit(success(UPDATE) failures(READ))
pe 'hlq.zsec.access.monitor.dsn' id(AUDTAUDT, SECAAUDT, SECDAUDT, SECBAUDT) access(READ)
pe 'hlq.zsec.access.monitor.dsn' id(SECBAUDT,
access(UPDATE)
pe 'hlq.zsec.access.monitor.dsn' id(SYSPAUDT, TSTCAUDT) access(ALTER)
rdef logstrm LSName uacc(none) owner(zSecure owner) - audit(success(UPDATE) failures(read))
pe LSName class(logstrm) id(AUDTAUDT, SECAAUDT, SECDAUDT) access(READ)
pe LSName class(logstrm) id(CKXLOG, SECBAUDT, AUTOAUDT, SYSPAUDT) access(ALTER)
rdef facility IXLSTR. <modelstrname> uacc(none) owner(zSecure owner) -audit(success(UPDATE) failures(READ))
pe IXLSTR.<modelstrname> class(facility) id(SYSPAUDT, TSTCAUDT) access(ALTER)
```

## 1.3 ZSEC-00-000080 Access to IBM Security zSecure user data sets must be properly restricted and logged. (Manual)

Level: CAT II

The following commands are provided as a RACF sample for implementing zSecure
user data set controls. Convert these commands for any other ESM:

```text
ad 'hlq.zsec.user.assert/ckfreeze/unload.dsn' uacc(none) owner(zSecure owner) -
audit(success(update) failures(read))
pe 'hlq.zsec.user.assert/ckfreeze/unload.dsn' id(AUDTAUDT, AUTOAUDT, SECAAUDT, SECDAUDT, SECBAUDT, TSTCAUDT) access(READ)
pe 'hlq.zsec.user.assert/ckfreeze/unload.dsn' id(SECAAUDT, SECDAUDT, SECBAUDT, SYSPAUDT) access(ALTER)
ad 'hlq.zsec.accmon.user.dsn' uacc(none) owner(zSecure owner) -audit(success(update) failures(read))
pe 'hlq.zsec.accmon.user.dsn' id(AUDTAUDT, AUTOAUDT, SECAAUDT, SECDAUDT, SECBAUDT, TSTCAUDT) access(READ)
pe 'hlq.zsec.accmon.user.dsn' id(AUTOAUDT, SECBAUDT, TSTCAUDT, SYSPAUDT) access(ALTER)
ad ' hlq.zsec.user.ckcus*
audit(success(UPDATE) failures(READ))
pe 'hlq.zsec.user.ckcus*' id(AUDTAUDT, AUTOAUDT, SECAAUDT, SECDAUDT, SECBAUDT, TSTCAUDT) access(UPDATE)
pe 'hlq.zsec.user.ckcus*' id(SYSPAUDT) access(ALTER)
rdef logstrm LSName uacc(none) owner(zSecure owner) -
audit(success(UPDATE) failures(read))
pe LSName class(logstrm) id(AUDTAUDT, AUTOAUDT, SECAAUDT, SECDAUDT, TSTCAUDT, SYSPAUDT) access(READ)
pe LSName class(logstrm) id(AUTOAUDT, TSTCAUDT, SYSPAUDT) access(ALTER)
```

## 1.4 ZSEC-00-000100 Started tasks for IBM Security zSecure products must be properly defined. (Manual)

Level: CAT II

Ensure user IDs assigned to zSecure started tasks and scheduled batch jobs are
assigned the PROTECTED attribute and/or defined as an STC.
The following command is provided as a sample for adding the PROTECTED attribute.
Convert this command for any other ESM:
• ALTUSER NOPASSWORD NOPHRASE
• ALTUSER \<batch user ID\> NOPASSWORD NOPHRASE

## 1.5 ZSEC-00-000120 Access to IBM Security zSecure program resources must be limited to authorized users. (Manual)

Level: CAT II

Ensure READ and higher access to zSecure program resources is restricted to the
appropriate staff members.
READ and higher access can be given to security administrators, decentralized security
administrators, security batch jobs that perform ESM maintenance, and trusted STC
users.
The following commands are provided as a sample for implementing zSecure functional
resource controls:

```text
rdef CKF.<focus> uacc(none) owner(zSecure owner)
pe CKF.<focus> class(XFACILIT) id(SECAAUDT, SECBAUDT, SECDAUDT, TSTCAUDT) access(READ)
rdef xfacilit CKNADMIN.<type>.<node-name> uacc(none) owner(zSecure owner)
pe CKNADMIN.<type>.<node-name> class(xfacilit) id(SECAAUDT, SECBAUDT, SECDAUDT, TSTCAUDT) access(READ)
rdef xfacilit CKNDSN.<dstype>.<node-name>.<systemname>.<type> uacc(none) owner(zSecure owner)
pe CKNDSN.<dstype>.<node-name>.<systemname>.<type> class(xfacilit) id(SECAAUDT, SECBAUDT, SECDAUDT, TSTCAUDT) access(READ)
rdef xfacilit CKG.<type>.** uacc(none) owner(zSecure owner)
pe CKG.<type>.** class(xfacilit) id(SECAAUDT, SECBAUDT, SECDAUDT, TSTCAUD) access(READ)
rdef xfacilit CKR.<type> uacc(none) owner(zSecure owner)
pe CKR.<type>.** class(xfacilit) id(SECAAUDT, SECBAUDT, SECDAUDT, TSTCAUD) access(READ)
rdef xfacilit C2R.SERVER.ADMIN uacc(none) owner(zSecure owner)
pe C2R.SERVER.ADMIN class(xfacilit) id(SECAAUDT, SECBAUDT, TSTCAUD) access(READ)
rdef xfacilit C2R.CLIENT.** uacc(none) owner(zSecure owner)
pe C2R.CLIENT.** class(xfacilit) id(SECAAUDT, SECBAUDT, TSTCAUD) access(READ) rdef xfacilit C2X.ICH* uacc(none) owner(zSecure owner)
pe C2X.ICH* class(xfacilit) id(AUTOAUDT, TSTCAUDT) access(UPDATE)
```

## 1.6 ZSEC-00-000140 IBM Security zSecure must prevent nonprivileged users from executing privileged zSecure functions. (Manual)

Level: CAT II

Ensure that the following high-level qualifier profiles are defined in the configured
zSecure class, by default XFACILIT, with UACC (NONE) and not in WARNING mode:
CKF.**
CKN*.**
CKG.**
CKR.**
C2R.** (if you use zSecure Visual)
C2X.**
A minimum of all failed access must be logged.
The following is an example of RACF commands. Convert these commands for any
other ESM:

```text
rdef xfacilit CKF.** uacc(none) owner(zSecure owner)
rdef xfacilit CKN*.** uacc(none) owner(zSecure owner)
rdef xfacilit CKG.** uacc(none) owner(zSecure owner)
rdef xfacilit CKR.** uacc(none) owner(zSecure owner)
rdef xfacilit C2R.** uacc(none) owner(zSecure owner)
rdef xfacilit C2X.** uacc(none) owner(zSecure owner)
```

## 1.7 ZSEC-00-000160 The IBM Security zSecure programs CKFCOLL and CKGRACF, and the APF-authorized version of program CKRCARLA, must be restricted to security administrators, security batch jobs performing External Security Manager (ESM) maintenance, auditors, and systems programmers, and must be audited. (Manual)

Level: CAT II

The following commands are provided as a sample for implementing RACF zSecure
user data set controls. Convert these commands for any other ESM:

```text
rdef program CKFCOLL uacc(none) owner(zSecure owner) audit(all(read))
pe CKFCOLL class(program) id(AUDTAUDT, SECAAUDT, SECBAUDT,
SECDAUDT, SYSPAUDT) access(READ)
rdef program CKGRACF uacc(none) owner(zSecure owner) audit(all(read))
pe CKGRACF class(program) id(AUDTAUDT, SECAAUDT, SECBAUDT,
SECDAUDT, SYSPAUDT) access(READ)
rdef program CKRCARLX uacc(none) owner(zSecure owner) audit(all(read))
pe CKRCARLX class(program) id(AUDTAUDT, SECAAUDT, SECBAUDT,
SECDAUDT, SYSPAUDT) access(READ)
```

## 1.8 ZSEC-00-000200 IBM Security zSecure must implement organization-defined automated security responses if baseline zSecure configurations are changed in an unauthorized manner. (Manual)

Level: CAT II

The recipients of the SMF reports or alert messages must investigate whether the
UPDATE is legitimate (e.g., is documented and approved in a change management
request). If it is not, they must restore the original configuration setting.

## 1.9 ZSEC-00-000220 IBM Security zSecure must remove all upgraded/replaced zSecure software components that are no longer required for operation after updated versions have been installed. (Manual)

Level: CAT II

Remove all upgraded/replaced software components that are no longer required for
operation.

## 1.10 ZSEC-00-000240 IBM Security zSecure system administrators must install security-relevant zSecure software updates within the time period directed by an authoritative source (e.g., IAVMs, CTOs, DTMs, and STIGs). (Manual)

Level: CAT II

Develop a procedure to install security-relevant software updates within the time period
directed by an authoritative source (e.g., IAVMs, CTOs, DTMs, and STIGs).

## 1.11 ZSEC-00-000260 XFACILIT class, or alternate class if specified in module CKRSITE, must be active. (Manual)

Level: CAT II

Ensure the resource class that is configured in CKRSITE for zSecure security checks is
active in the RACF class descriptor table. The default class is XFACILIT. IBM Security
zSecure recommends the generic be activated.
Following is a sample command:
SETROPTS CLASSACT(XFACILIT) or SETROPTS CLASSACT()
