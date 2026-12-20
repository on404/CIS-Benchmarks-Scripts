# Remediation steps - CIS IBM z OS with RACF Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure that the SETROPTS PASSWORD(INTERVAL and PHRASEINT) values are set to a maximum of 365 (Automated)

Level: L1

To modify the INTERVAL and PHRASEINT parameters use the RACF SETROPTS
command:

```text
SETROPTS PASSWORD(INTERVAL(254) PHRASEINT(365))
```

## 1.1.2 Ensure that the SETROPTS PASSWORD(HISTORY) value is set to a minimum of 5 (Automated)

Level: L1

To modify the HISTORY parameter use the RACF SETROPTS command:

```text
SETROPTS PASSWORD(HISTORY(5))
```

## 1.1.3 Ensure that at least one SETROPTS PASSWORD(RULE) is defined with (LENGTH(8) MIXEDALL(1:8)) (Automated)

Level: L1

To modify or add a password RULE\<n\> parameter use the RACF SETROPTS command:

```text
SETROPTS PASSWORD(RULE1(LENGTH(8) MIXEDALL(1:8)))
```

## 1.1.4 Ensure that the SETROPTS PASSWORD(MINCHANGE) value is set to a minimum of 1 (Automated)

Level: L1

To modify the MINCHANGE parameter use the RACF SETROPTS command:

```text
SETROPTS PASSWORD(MINCHANGE(1))
```

## 1.1.5 Ensure that the SETROPTS PASSWORD(REVOKE) value is set to a maximum of 6 (Automated)

Level: L1

To modify the REVOKE parameter use the RACF SETROPTS command:

```text
SETROPTS PASSWORD(REVOKE(6))
```

If you specify REVOKE, INITSTATS must be in effect. To enable INITSTATS use the
RACF SETROPTS command:

```text
SETROPTS INITSTATS
```

## 1.1.6 Ensure that the SETROPTS PASSWORD(ALGORITHM) value is set to KDFAES (Automated)

Level: L2

To modify the ALGORITHM parameter use the RACF SETROPTS command:

```text
SETROPTS PASSWORD(ALGORITHM(KDFAES))
```

Note: After ALGORITHM(KDFAES) enablement, the existing algorithm
continues to be used to evaluate a user's password or password phrase
until the user's password or password phrase is changed. The first time a
user's password or password phrase is changed, the new algorithm is
used from that point forward.
After KDFAES is enabled, you might want to strengthen passwords immediately, rather
than wait for users to change them on their normal schedule. The PWCONVERT operand
of the ALTUSER command can be used. PWCONVERT converts a DES password and DES
password history entries to KDFAES format without requiring the password to be
changed.

```text
ALTUSER <user-id> PWCONVERT
```

Notes:
1. Conversion assumes that the existing password and password
history are in DES format. Do not perform the conversion if you
have passwords that are masked or installation-encoded.
2. Conversion does not affect password phrases or phrase history.
3. If an older copy of your RACF database containing DES passwords
is compromised and an attacker is able to decrypt a password
value, a conversion to KDFAES will not protect against the attacker
using that password to gain access to your system.

## 1.1.7 Ensure that the SETROPTS PASSWORD(WARNING) value is set to a minimum of 5 (Automated)

Level: L1

To modify the WARNING parameter use the RACF SETROPTS command:

```text
SETROPTS PASSWORD(WARNING(5))
```

Note: If you specify a WARNING value that exceeds the INTERVAL value, a
warning message is issued at each logon. If you do not want the warning
with each logon, specify a value for WARNING that is less than the value
you specify for INTERVAL.
If you specify WARNING, INITSTATS must be in effect. To enable INITSTATS use the
RACF SETROPTS command:

```text
SETROPTS INITSTATS
```

## 1.1.8 Ensure that the SETROPTS RVARYPW values are secured with KDFAES (Automated)

Level: L1

To modify modify the RVARYPW parameter use the RACF SETROPTS command:

```text
SETROPTS RVARYPW(SWITCH(xxxxx) STATUS(yyyyy) KDFAES)
```

Note: You may use your existing passwords. SETROPTS does not keep a
history for RVARY passwords.

## 1.1.9 Ensure SETROPTS PASSWORD(MIXEDCASE) is in effect (Automated)

Level: L1

To enable mixed-case and lowercase passwords use the MIXEDCASE parameter of the
RACF SETROPTS command:

```text
SETROPTS PASSWORD(MIXEDCASE)
```

## 1.1.10 Ensure SETROPTS PASSWORD(SPECIALCHARS) is in effect (Automated)

Level: L1

To enable additional special characters in passwords use the SPECIALCHARS parameter
of the RACF SETROPTS command:

```text
SETROPTS PASSWORD(SPECIALCHARS)
```

## 1.2.1 Ensure that the SETROPTS INACTIVE value is set to a maximum of 45 (Automated)

Level: L1

To modify the INACTIVE parameter use the RACF SETROPTS command:

```text
SETROPTS INACTIVE(45)
```

Notes:
1. INACTIVE does not apply to Protected user IDs. Protected user IDs
are protected from being revoked through inactivity.
2. If the backup database is needed but does not contain current
information, some user IDs can be revoked because they appear to
have been unused beyond the number of days specified on the
INACTIVE operand. For more information, see z/OS Security Server
RACF System Programmer's Guide.
If you specify INACTIVE, INITSTATS must be in effect. To enable INITSTATS use the
RACF SETROPTS command:

```text
SETROPTS INITSTATS
```

## 1.2.2 Ensure that the STARTED resource class is used to assign user IDs to started tasks (Automated)

Level: L1

Notes:
1. RACF cannot be initialized if ICHRIN03 is not present so even when
a catch-all ** profile in the STARTED class is used to assign user
IDs, a dummy ICHRIN03 is shipped with and installed by RACF.
2. For installations that have an existing ICHRIN03 in place and want
to migrate to using the STARTED class, a sample REXX exec is
provided in member ICHSPTCV in SYS1.SAMPLIB to process the
output of the RACF DSMON program and build RACF RDEFINE
commands to replicate current ICHRIN03 entries.
3. It is recommended that a minimal set of STC definitions be
maintained in the ICHRIN03, such that an IPL can be completed
and the system can be brought up in cases of RACF failure.
To activate the STARTED class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(STARTED)
```

To enable generic profile checking for the STARTED class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(STARTED)
```

To RACLIST the STARTED class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(STARTED)
```

To create dedicated IDs for the STDATA segment use the RACF ADDGROUP, ADDUSER,
and CONNECT commands:

```text
ADDGROUP STCGRP +
         OWNER(<group>) +
         SUPGROUP(<group>) +
         DATA('CATCH-ALL STC PROFILE GROUP')
ADDUSER STCUSER +
        OWNER(STCGRP) +
        DFLTGRP(STCGRP) +
        NOPASSWORD +
        RESTRICTED +
        UAUDIT +
        DATA('CATCH-ALL STC PROFILE USER')
CONNECT STCUSER +
        GROUP(STCGRP) +
        OWNER(STCGRP)
```

To create a catch-all STARTED profile use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE STARTED ** +
        UACC(NONE) +
        DATA('CATCH-ALL TO PREVENT ICHRIN03 FALLBACK') +
        STDATA( +
                USER(STCUSER) +
                GROUP(STCGRP) +
              )
SETROPTS REFRESH RACLIST(STARTED)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(<class>) +
       DELETE ID(<non-compliant>)
```

## 1.2.3 Ensure user propagation is controlled (Automated)

Level: L1

To activate the PROPCNTL class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(PROPCNTL)
```

To RACLIST the PROPCNTL class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(PROPCNTL)
```

To create a PROPCNTL profile use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE PROPCNTL <user-id>
SETROPTS REFRESH RACLIST(PROPCNTL)
```

Note:
1. For a profile in the PROPCNTL class, RACF checks only for the
presence or absence of a profile in this class. If a profile exists for a
particular user ID, user ID propagation does not occur for that user
ID.
2. RACF performs no logging and issues no messages for profiles in
the PROPCNTL class.
3. PROPCNTL profiles only control propagation for local jobs. If the
installation uses &RACLNDE for its remote nodes, only the PROPCNTL
profiles are necessary. For more information on the use of
&RACLNDE, see Defining nodes as local input sources. If the
installation uses NODES profiles, it must also use them to control
propagation (see Controlling user ID propagation in an NJE
environment).
4. If you have controlled a user ID using the PROPCNTL class, and that
user wants to submit a batch job to run from that user ID, the JOB
statement must contain both the user ID and proper password. For
example, if user A submits a job with USER=A, PASSWORD=password
must also be specified. However, if a different user wants to submit
a job using the controlled user ID, that user can either specify the
user ID and password as above, or use the facilities provided by
the SURROGAT class and just specify the user ID. For example, if
you controlled user A using the PROPCNTL class, user B could
submit a job, specifying only USER=A with the appropriate SURROGAT
authorization.

## 1.2.4 Ensure that started tasks defined with the TRUSTED attribute are justified (Manual)

Level: L1

To remove the TRUSTED from a STARTED profile use the RACF RALTER and SETROPTS
commands:

```text
RALTER STARTED <profile> +
       STDATA(NOTRUSTED)
SETROPTS REFRESH RACLIST(STARTED)
```

IBM provides guidance on z/OS started tasks and address spaces that require TRUSTED
in the MVS Initialization and Tuning Reference, linked in the additional information
section.

## 1.2.5 Ensure that the OPERCMDS resource class is enabled (Automated)

Level: L1

To activate the OPERCMDS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(OPERCMDS)
```

To enable generic profile checking for the OPERCMDS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(OPERCMDS)
```

To RACLIST the OPERCMDS class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(OPERCMDS)
```

## 1.2.6 Ensure that the CONSOLE resource class is enabled (Automated)

Level: L1

To activate the CONSOLE class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(CONSOLE)
```

To RACLIST the CONSOLE class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(CONSOLE)
```

## 1.2.7 Ensure that the FACILITY resource class is enabled (Automated)

Level: L1

Note: The FACILITY class can be used for a wide variety of purposes
depending on the products installed on your system. Care must be taken
when enabling the class for the first time.
To activate the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for the FACILITY class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

## 1.2.8 Ensure that inapplicable PPT entries have been invalidated (Manual)

Level: L1

Although you cannot remove entries from the PPT, you can create the effect of
removing an entry from the PPT by defining the program name in the PARMLIB member
SCHEDxx without special attributes. This statement overrides the existing entry in the
PPT, and causes any APF-authorized program with a matching name to run with the
same attributes as a problem program.
Update the SCHEDxx member:

```text
PPT PGMNAME(<privileged-module>)
```

Notes:
• If you specify more than one PPT statement with the same program
name, the systems accept only the first occurrence of the name
and issues error message IEF732I for all subsequent occurrences
of that name.
• When referring to a DD statement, the system does not honor
requests for special properties as defined in the PPT.

## 1.2.9 Ensure that LNKAUTH=APFTAB is specified in the IEASYSxx members currently active parmlib data sets (Automated)

Level: L1

Update non-compliant entries in PARMLIB IEASYSxx members and re-IPL the system.

## 1.2.10 Ensure that the CONSOLxx members are configured (Manual)

Level: L1

Update non-compliant entries in PARMLIB CONSOLxx members and re-IPL the system.

## 1.2.11 Ensure that no expired digital certificates are used (Automated)

Level: L1

Note: Certificates used for password enveloping can continue to be used
after expiring and should not be removed if password enveloping is still
active.
Follow site procedures for certificate life cycle management.

## 1.2.12 Ensure that the SETROPTS RVARYPW are set to non- default values (Automated)

Level: L1

To modify the RVARYPW values use the RACF SETROPTS command:

```text
SETROPTS RVARYPW(SWITCH(<password>))
SETROPTS RVARYPW(STATUS(<password>))
```

## 1.2.13 Ensure that RACF default user ID IBMUSER is disabled (Automated)

Level: L1

To adjust IBMUSER properties use the ALTUSER and CONNECT commands:

```text
ALTUSER IBMUSER +
        NOPASSWORD +
        RESTRICTED +
        UAUDIT +
        REVOKE +
        NOSPECIAL +
        NOAUDIT +
        NOPERATIONS +
        NOROAUDIT +
        NOTSO +
        NOOMVS +
        NOCICS
CONNECT IBMUSER +
        GROUP(group) +
        AUTHORITY(USE) +
        NOAUDITOR +
        NOOPERATIONS +
        NOSPECIAL
```

To remove IBMUSER from an access list entry use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(<class>) +
       DELETE ID(IBMUSER)
```

## 1.3.1 Ensure that the use of RACF SPECIAL attribute is justified (Manual)

Level: L1

To remove the SPECIAL attribute use the RACF ALTUSER command:

```text
ALTUSER <user-id> NOSPECIAL
```

To remove group-SPECIAL authority use the RACF CONNECT command:

```text
CONNECT <user-id> +
        GROUP(<group>) +
        NOSPECIAL
```

## 1.3.2 Ensure that SYS1.UADS contains only recovery user IDs (Manual)

Level: L1

To remove a user ID from SYS1.UADS use the TSO ACCOUNT-DELETE subcommand:

```text
ACCOUNT
DELETE (<user-id>)
END
```

Use the RACONVRT command if needed as an aid in converting users from SYS1.UADS to
the RACF database:

```text
RACONVRT INCLUDE USERID(userid)
```

Notes:
• If RACF is installed and active, you require RACF SPECIAL
authority to issue the command.
• RACONVRT generates the RACF commands needed to update or
create RACF user profiles, and places these commands into
members of a partitioned data set. This data set,
\<prefix\>.IKJ.RACONVRT.CLIST, contains the commands
necessary to convert to the RACF data base. RACONVRT creates,
but does not execute the RACF commands; therefore, you can edit
and change the data set's members to customize the conversion
process before issuing the RACF commands.
To modify RACF entries for recovery user IDs use the RACF ALTUSER or CONNECT
commands:

```text
ALTUSER <user-id> +
        NOPASSWORD +
        RESTRICTED +
        UAUDIT +
        REVOKE +
        NOSPECIAL +
        NOAUDIT +
        NOPERATIONS +
        NOROAUDIT +
        NOTSO +
        NOOMVS +
        NOCICS
CONNECT <user-id> +
        GROUP(<group>) +
        AUTHORITY(USE) +
        NOAUDITOR +
        NOOPERATIONS +
        NOSPECIAL
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(<class>) +
       DELETE ID(<non-compliant>)
```

## 1.3.3 Ensure that MCS console user IDs are protected (Manual)

Level: L1

To create dedicated IDs for consoles named in CONSOLxx use the RACF ADDGROUP,
ADDUSER, and CONNECT commands:

```text
ADDGROUP CONGRP +
         OWNER(<group>) +
         SUPGROUP(<group>) +
         DATA('DEFAULT CONSOLE OWNING GROUP')
ADDUSER <console-name> +
        OWNER(CONGRP) +
        DFLTGRP(CONGRP) +
        NOPASSWORD +
        RESTRICTED +
        DATA('MCS CONSOLE ID')
CONNECT <console-name> +
        GROUP(CONGRP) +
        OWNER(CONGRP)
```

To create a paired profiles in the OPERCMDS and CONSOLE classes use the RACF
RDEFINE and PERMIT commands:

```text
RDEFINE OPERCMDS MVS.MCSOPER.<console-name> +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('EXTENDED MCS CONSOLE ACCESS') +
        NOWARNING
PERMIT OPERCMDS MVS.MCSOPER.<console-name> +
       ACCESS(READ) ID(<console-name>)
RDEFINE CONSOLE <console-name> +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        NOWARNING
PERMIT CONSOLE <console-name> +
       ACCESS(READ) ID(<console-name>)
```

Notes:
1. Depending on the RACF class settings you may be required to
issue a RACF SETROPTS REFRESH command for updates to be
effective.
2. You cannot specify the WHEN operand on the RDEFINE and RALTER
commands for profiles in the CONSOLE class.
3. After you define a console in the CONSOLE class and protect it with a
UACC of NONE, no one can log on to the console until you grant
users access authority to the console profile.

## 1.3.4 Ensure that STARTED resource class profiles assign PROTECTED user IDs (Automated)

Level: L1

To make a user ID PROTECTED use the RACF ALTUSER command:

```text
ALTUSER <user-id> +
        NOPASSWORD +
        NOPHRASE +
        NOOIDCARD
```

## 1.3.5 Ensure that the assignment of RACF CLAUTH authority is justified (Automated)

Level: L1

To remove CLAUTH authority the RACF ALTUSER command:

```text
ALTUSER <user-id> NOCLAUTH(<class-name>)
```

## 2.1.1 Ensure that access to DASDVOL and STGADMIN resources are controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(DASDVOL)
SETROPTS CLASSACT(FACILITY)
SETROPTS CLASSACT(XFACILIT)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(DASDVOL)
SETROPTS GENERIC(FACILITY)
SETROPTS GENERIC(XFACILIT)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(DASDVOL)
SETROPTS RACLIST(FACILITY)
SETROPTS RACLIST(XFACILIT)
```

To create catch-all profiles use the RACF RDEFINE command:

```text
RDEFINE DASDVOL ** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT ** CLASS(DASDVOL) +
       ACCESS(ALTER) ID(STGADMIN)
SETROPTS REFRESH RACLIST(DASDVOL)
RDEFINE FACILITY IGG.CATLOCK +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('CONTROLS WHO CAN LOCK/UNLOCK CATALOGS AND WHO CAN ACCESS LOCKED CATALOGS')
PERMIT IGG.CATLOCK CLASS(FACILITY) +
       ACCESS(ALTER) ID(STGADMIN SYSPROG)
RDEFINE FACILITY STGADMIN.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('STORAGE ADMINISTRATION CATCH-ALL PROFILE')
PERMIT STGADMIN.** CLASS(FACILITY) +
       ACCESS(ALTER) ID(STGADMIN)
RDEFINE FACILITY STGADMIN.ADR.STGADMIN.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('DFSMSDSS ADMINISTRATOR KEYWORD CATCH-ALL PROFILE')
PERMIT STGADMIN.ADR.STGADMIN.** CLASS(FACILITY) +
       ACCESS(ALTER) ID(STGADMIN)
RDEFINE FACILITY STGADMIN.ARC.ENDUSER.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('DFSMSHSM USER COMMANDS')
PERMIT STGADMIN.ARC.ENDUSER.** CLASS(FACILITY) +
       ACCESS(READ) ID(*)
RDEFINE FACILITY STGADMIN.IGG.DEFDEL.UALIAS +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('DEFINE OR DELETE AN ALIAS RELATED TO A USERCATALOG WITHOUT FURTHER AUTHORIZATION CHECKING')
PERMIT STGADMIN.IGG.DEFDEL.UALIAS CLASS(FACILITY) +
       ACCESS(ALTER) ID(SECADMIN STGADMIN SYSPROG)
SETROPTS REFRESH RACLIST(FACILITY)
RDEFINE XFACILIT STGADMIN.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('STORAGE ADMINISTRATION CATCH-ALL PROFILE')
PERMIT STGADMIN.** CLASS(XFACILIT) +
       ACCESS(ALTER) ID(STGADMIN)
RDEFINE XFACILIT STGADMIN.IGG.DELAUDIT.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('ACCESS TO DELETE DATA SET CATALOGED IN SPECIFIED CATALOG WITHOUT ALTER ACCESS TO DATA SET')
PERMIT STGADMIN.IGG.DELAUDIT.** CLASS(XFACILIT) +
       ACCESS(ALTER) ID(STGADMIN)
SETROPTS REFRESH RACLIST(XFACILIT)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER <class> <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(<class>) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.2 Ensure that access to active SMF collection files is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.MAN*' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('SMF COLLECTION FILES')
PERMIT 'SYS1.MAN*' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.MAN*' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.MAN*' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.3 Ensure that the SETROPTS WHEN(PROGRAM) value is active (Automated)

Level: L1

To modify the WHEN(PROGRAM) parameter use the RACF SETROPTS command:

```text
SETROPTS WHEN(PROGRAM)
```

## 2.1.4 Ensure that access to the ICHDSM00 (DSMON) program is controlled (Automated)

Level: L1

To create a PROGRAM profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE PROGRAM ICHDSM00 +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        ADDMEM('SYS1.LINKLIB'//NOPADCHK) +
        DATA('DATA SECURITY MONITOR UTILITY (DSMON)')
PERMIT ICHDSM00 CLASS(PROGRAM) +
       ACCESS(READ) ID(AUDITOR SECADMIN SYSPROG)
SETROPTS REFRESH WHEN(PROGRAM)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER PROGRAM ICHDSM00 +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH WHEN(PROGRAM)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT ICHDSM00 CLASS(PROGRAM) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH WHEN(PROGRAM)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.5 Ensure that access to the IRRDPI00 program is controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a PROGRAM profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE PROGRAM IRRDPI00 +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        ADDMEM('SYS1.LINKLIB'//NOPADCHK) +
        DATA('UPDATE RACF DYNAMIC PARSE FUNCTION')
PERMIT IRRDPI00  CLASS(PROGRAM) +
       ACCESS(READ) ID(SECADMIN SYSPROG)
SETROPTS REFRESH WHEN(PROGRAM)
```

To create a FACILITY profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE FACILITY IRRDPI00 +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('UPDATE RACF DYNAMIC PARSE FUNCTION')
PERMIT IRRDPI00  CLASS(FACILITY) +
       ACCESS(READ) ID(SECADMIN SYSPROG)
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER PROGRAM IRRDPI00 +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH WHEN(PROGRAM)
RALTER FACILITY IRRDPI00 +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entries use the RACF PERMIT and SETROPTS
commands:

```text
PERMIT ICHDSM00 CLASS(PROGRAM) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH WHEN(PROGRAM)
PERMIT IRRDPI00 CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.6 Ensure that the SETROPTS ERASE value is set to ALL (Automated)

Level: L1

To modify the ERASE parameter use the RACF SETROPTS command:

```text
SETROPTS ERASE(ALL)
```

## 2.1.7 Ensure that the TEMPDSN class is active (Automated)

Level: L1

To activate the TEMPDSN class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(TEMPDSN)
```

## 2.1.8 Ensure that access to RACF database data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.RACF.*' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('RACF DTABASE')
PERMIT 'SYS1.RACF.*' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.RACF.*' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.RACF.*' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.9 Ensure that access to the RACF remote sharing facility data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.RACF.NODE1.**' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('RACF REMOTE SHARING FACILITY (RRSF) FILES')
PERMIT 'SYS1.RACF.NODE1.**' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.RACF.NODE1.**' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.RACF.NODE1.**'' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

Encrypting the files requires the standard data set encryption setup (see Additional
Information below). Because the RACF subsystem always holds serialization on these
files, there is an additional step to perform after the data set encryption setup is
complete. The NEWWORKSPACE keyword of the TARGET command can be used to change
the files being used to new ones that are set up for encryption. The same command can
be used to restore use of the original files after their encryption setup has been
performed.

## 2.1.10 Ensure that access to the RACF parameter library is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.RACF.PARM' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('RACF PARAMETER LIBRARY')
PERMIT 'SYS1.RACF.PARM' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.RACF.PARM' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.RACF.PARM' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.11 Ensure that RACF remote sharing connections use the TCP/IP protocol (Automated)

Level: L1

Consult the z/OS Security Server RACF System Programmer's Guide for guidance on
modifying and securing RRSF connections.

## 2.1.12 Ensure that access to memory and privileged program dumps is controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a FACILITY profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE FACILITY IEAABD.DMPAKEY +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('DUMP PROGRAMS WITH SYSTEM KEY < 8')
PERMIT IEAABD.DMPAKEY CLASS(FACILITY) +
       ACCESS(READ) ID(SYSPROG)
RDEFINE FACILITY IEAABD.DMPAUTH +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DTA('GENERATE PROGRAM DUMPS')
PERMIT IEAABD.DMPAUTH CLASS(FACILITY) +
       ACCESS(UPDATE) ID(SYSPROG)
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER FACILITY <profile> +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entry use the RACF PERMIT and SETROPTS
commands:

```text
PERMIT <profile> CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.13 Ensure that access to system TRACE data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.TRACE*' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('SYSTEM TRACE FILES')
PERMIT 'SYS1.TRACE*' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.TRACE*' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.TRACE*' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.14 Ensure that access to system backup data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('SYSTEM BACKUP FILES')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.15 Ensure that access to system DUMP data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('SYSTEM DUMP FILES')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.1.16 Ensure that access to SMF collection offload data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('SMF LOG BACKUPS')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(entry)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.1 Ensure that the access to update system dynamic lists is controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To create a FACILITY profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE FACILITY CSV*.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('ACCESS TO MAKE DYNAMIC CHANGES TO -
LLA, APF, LPA, EXITS, AND LINKLIST')
PERMIT CSV*.** CLASS(FACILITY) +
       ACCESS(READ) ID(SYSPROG)
RDEFINE FACILITY CSVDYNEX.LIST +
        UACC(NONE) +
        AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
        DATA('LIST INFORMATION ABOUT DYNAMIC EXITS')
PERMIT CSVDYNEX.LIST CLASS(FACILITY) +
       ACCESS(UPDATE) ID(SYSPROG)
PERMIT CSVDYNEX.LIST CLASS(FACILITY) +
       ACCESS(READ) ID(AUDITOR)
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER FACILITY CSV*.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
RALTER FACILITY CSVDYNEX.LIST +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entry use the RACF PERMIT and SETROPTS
commands:

```text
PERMIT CSV*.** CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
PERMIT CSVDYNEX.LIST CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.2 Ensure that access to IEASYMUP resources is controlled (Manual)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a FACILITY profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE FACILITY IEASYMUP.** +
        UACC(NONE) +
        AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
        DATA('SYSTEM LEVEL SYMBOLICS')
PERMIT IEASYMUP.** CLASS(FACILITY) +
       ACCESS(UPDATE) ID(STGADMIN SYSPROG)
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER FACILITY IEASYMUP.** +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entry use the RACF PERMIT and SETROPTS
commands:

```text
PERMIT IEASYMUP.** CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.3 Ensure that PASSWORD protection for data sets is not used (Manual)

Level: L1

Migrate from PASSWORD protection for data sets to RACF profiles in the DATASET class.

## 2.2.4 Ensure that access to data sets in the PARMLIB concatenation is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('PARMLIB')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.5 Ensure that access to all LPA libraries is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('LPA LIBRARY')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.6 Ensure that access to system MASTER catalogs is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<master-catalog>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('MASTER CATALOG')
PERMIT '<master-catalog>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<master-catalog>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<master-catalog>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<master-catalog>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.7 Ensure that access to all APF-authorized objects is controlled (Manual)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
SETROPTS CLASSACT(OPERCMDS)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
SETROPTS GENERIC(OPERCMDS)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
SETROPTS RACLIST(OPERCMDS)
```

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('APF LIBRARY')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To create a FACILITY or OPERCMDS profile use the RACF RDEFINE, PERMIT, and
SETROPTS commands:

```text
RDEFINE FACILITY BPX.FILEATTR.APF +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('ACCESS TO SET APF AUTHORIZATION ON UNIX FILE')
PERMIT BPX.FILEATTR.APF CLASS(FACILITY) +
       ACCESS(READ) ID(SYSPROG)
SETROPTS REFRESH RACLIST(FACILITY)
RDEFINE OPERCMDS MVS.SETPROG +
        UACC(NONE) +
        AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
        DATA('SETPROG COMMAND')
PERMIT MVS.SETPROG CLASS(OPERCMDS) +
       ACCESS(UPDATE) ID(SYSPROG)
RDEFINE OPERCMDS MVS.SET.PROG +
        UACC(NONE) +
        AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
        DATA('SET PROG=(XX) COMMAND')
PERMIT MVS.SET.PROG CLASS(OPERCMDS) +
       ACCESS(UPDATE) ID(SYSPROG)
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER FACILITY BPX.FILEATTR.APF +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
RALTER OPERCMDS MVS.SETPROG +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
RALTER OPERCMDS MVS.SET.PROG +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
PERMIT BPX.FILEATTR.APF CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
PERMIT MVS.SETPROG CLASS(OPERCMDS) +
       DELETE ID(<non-compliant>)
PERMIT MVS.SET.PROG CLASS(OPERCMDS) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.8 Ensure that access to the SYS1.SVCLIB data set is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.SVCLIB' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('SYSTEM SUPERVISOR CALLS (SVCS)')
PERMIT 'SYS1.SVCLIB' GENERIC +
       ACCESS(READ) ID(*)
PERMIT 'SYS1.SVCLIB' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.SVCLIB' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.SVCLIB' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.9 Ensure that access to the SYS1.IMAGELIB data set is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.IMAGELIB' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('SYSTEM UNIVERSAL CHARACTER SET (UCS), FORMS CONTROL -
BUFFER (FCB), AND PRINTER CONTROL INFORMATION')
PERMIT 'SYS1.IMAGELIB' GENERIC +
       ACCESS(READ) ID(*)
PERMIT 'SYS1.IMAGELIB' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.IMAGELIB' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.IMAGELIB' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.10 Ensure that access to libraries that contain PPT modules is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('PPT MODULE LIBRARY')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.11 Ensure that access to the SYS1.NUCLEUS data set is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.NUCLEUS' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('SYSTEM SUPERVISOR (KERNEL) MODULES')
PERMIT 'SYS1.NUCLEUS' GENERIC +
       ACCESS(READ) ID(*)
PERMIT 'SYS1.NUCLEUS' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.NUCLEUS' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.NUCLEUS' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.12 Ensure that access to all system PROCLIB data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<data set>' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('SYSTEM PROCLIB')
PERMIT '<data set>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.TRACE*' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<data set>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.13 Ensure that access to System REXX IRRPWREX exit is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('SYSTEM REXX LIBRARY')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.14 Ensure that access to the SYS1.LINKLIB data set is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.LINKLIB' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('SYSTEM SVCS AND THE BASE PPT LIBRARY')
PERMIT 'SYS1.LINKLIB' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.LINKLIB' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.LINKLIB' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.15 Ensure that access to all system-level product installation libraries is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<system-installation-library>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('SYSTEM LEVEL PRODUCT INSTALLATION LIBRARY')
PERMIT '<system-installation-library>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<system-installation-library>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<system-installation-library>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.16 Ensure that access to RACF resources in the FACILITY class is controlled (Automated)

Level: L1

To activate the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for the FACILITY class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FACILITY IRR.<qualifiers> +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT IRR.<qualifiers> CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.17 Ensure that access to VTAMAPPL resources is controlled (Manual)

Level: L1

To activate the VTAMAPPL class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(VTAMAPPL)
```

To enable generic profile checking for the VTAMAPPL class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(VTAMAPPL)
```

To RACLIST the VTAMAPPL class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(VTAMAPPL)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER <class> <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(<class>) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.2.18 Ensure that access to IBM Health Checker resources is controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(XFACILIT)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(XFACILIT)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(XFACILIT)
```

To create catch-all profiles use the RACF RDEFINE command:

```text
RDEFINE XFACILIT HZS.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('IBM HEALTH CHECKER CATCH-ALL PROFILE')
PERMIT HZS.** CLASS(XFACILIT) +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH RACLIST(XFACILIT)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER <class> <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(<class>) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.3.1 Ensure that the SETROPTS TERMINAL value is set to NONE (Automated)

Level: L1

To modify the TERMINAL parameter use the RACF SETROPTS command:

```text
SETROPTS TERMINAL(NONE)
```

## 2.3.2 Ensure that the SETROPTS GENERIC is enabled for ACTIVE classes (Automated)

Level: L1

To enable GENERIC for a class use the RACF SETROPTS command:

```text
SETROPTS GENERIC(<class>)
```

Guidelines:
• If you have GENERIC turned on for the DIGTCERT class when the
certificate is created or added and its Issuer's Distinguished Name
contains any generic characters (*, & and %), a generic certificate
profile will be created. This generic feature will cause unexpected
behavior when the certificate is being used by other programs. You
need to remove it add it back after turning off GENERIC in the
DIGTCERT class.
• If a general resource class already has discrete profiles with names
that contain generic characters (*, &, and %), enabling generic
profile checking for the class prevents RACF from using those
discrete profiles for authorization checking.
• In general, once you activate generic profile checking for a class
and define generic profiles, avoid deactivating it with the
NOGENERIC operand. RACF will not use your previously defined
generic profiles for authorization checking while NOGENERIC is in
effect.

## 2.3.3 Ensure that the SETROPTS PROTECTALL value is set to FAIL (Automated)

Level: L1

To modify the PROTECTALL parameter use the RACF SETROPTS command:

```text
SETROPTS PROTECTALL(FAILURES)
```

## 2.3.4 Ensure that ALTER access authority in DISCRETE profiles is limited (Automated)

Level: L2

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a IRR.ALTER.** profile use the RACF RDEFINE command:

```text
RDEFINE FACILITY IRR.ALTER.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('LIMIT RACF ALTER ACCESS AUTHORITY IN DISCRETE PROFILES') SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FACILITY IRR.ALTER.** +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT IRR.ALTER.** CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove non-compliant IRR.ALTER prefixed profiles use the RACF RDELETE
command:

```text
RDELETE FACILITY IRR.ALTER.<non-compliant>
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.3.5 Ensure that the ACEECHK resource class is enabled (Automated)

Level: L2

To activate the ACEECHK class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(ACEECHK)
```

To RACLIST the ACEECHK class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(ACEECHK)
```

## 2.3.6 Ensure that SETROPTS ENHANCEDGENERICOWNER is in effect (Automated)

Level: L1

To enable ENHANCEDGENERICOWNER use the RACF SETROPTS command:

```text
SETROPTS ENHANCEDGENERICOWNER
```

## 2.3.7 Ensure that SETROPTS NOADDCREATOR is in effect (Automated)

Level: L1

To modify the parameter use the RACF SETROPTS command:

```text
SETROPTS NOADDCREATOR
```

## 2.4.1 Ensure that the assignment of the RACF OPERATIONS attribute is justified (Automated)

Level: L1

To remove the OPERATIONS attribute use the RACF ALTUSER command:

```text
ALTUSER <user-id> NOOPERATIONS
```

To remove group-OPERATIONS authority use the RACF CONNECT command:

```text
CONNECT <user-id> +
        GROUP(group) +
        NOOPERATIONS
```

## 2.4.2 Ensure that access to TSOAUTH resources is controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(TSOAUTH)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(TSOAUTH)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(TSOAUTH)
```

To create a TSOAUTH profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE TSOAUTH ACCT +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ACCOUNT, SYNC, AND RACONVRT COMMANDS')
RDEFINE TSOAUTH CONSOLE +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('CONSOLE AND CONSPROF COMMANDS')
RDEFINE TSOAUTH MOUNT +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ACCESS TO ISSUE DYNAMIC ALLOCATION REQUESTS THAT RESULT -IN THE NEED FOR VOLUME MOUNTING')
RDEFINE TSOAUTH OPER +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('OPERATOR COMMAND')
RDEFINE TSOAUTH PARMLIB +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('PARMLIB COMMAND')
RDEFINE TSOAUTH TESTAUTH +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('TESTAUTH COMMAND')
PERMIT <profile> CLASS(TSOAUTH) +
       ACCESS(<level>) ID(compliant-entry)
SETROPTS REFRESH RACLIST(TSOAUTH)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER TSOAUTH <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(TSOAUTH)
```

To remove a non-compliant access list entry use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(TSOAUTH) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(TSOAUTH)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.3 Ensure that access to SURROGAT resources is controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(SURROGAT)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(SURROGAT)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(SURROGAT)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER SURROGAT <profile> +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(SURROGAT)
```

To remove a non-compliant access list entry use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(SURROGAT) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(SURROGAT)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.4 Ensure that the assignment of the UNIX uid(0) is justified (Automated)

Level: L1

To modify the UID vlaue use the RACF ALTUSER command:

```text
ALTUSER <user-id> OMVS(UID(<number>))
```

## 2.4.5 Ensure that started tasks defined with the PRIVILEGED attribute is justified (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(STARTED)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(STARTED)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(STARTED)
```

To replace PRIVILEGED with TRUSTED on a STARTED profile use the RACF RALTER and
SETROPTS commands:

```text
RALTER STARTED <profile> +
       STDATA(TRUSTED)
SETROPTS REFRESH RACLIST(STARTED)
```

## 2.4.6 Ensure that access to libraries containing EXIT modules is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('EXIT LIBRARY')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.7 Ensure that access to LINKLIST libraries is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('LINKLIST LIBRARY')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.8 Ensure that access to the SYS1.UADS data set is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'SYS1.UADS' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('SYSTEM USER ATTRIBUTE DATA SET (UADS)')
PERMIT 'SYS1.UADS' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'SYS1.UADS' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'SYS1.UADS' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.9 Ensure that access to system page data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('SYSTEM PAGE DATA SET')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.10 Ensure that MCS console access is controlled through profiles in the CONSOLE resource class (Manual)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(CONSOLE)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(CONSOLE)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(CONSOLE)
```

To create a CONSOLE profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE CONSOLE <console-name> +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('MCS CONSOLE ACCESS')
PERMIT CONSOLE <console-name> +
       ACCESS(READ) ID(OPERATOR SYSPROG)
SETROPTS REFRESH RACLIST(CONSOLE)
```

Note: You cannot specify the WHEN operand on the RDEFINE and RALTER
commands for profiles in the CONSOLE class.
To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER CONSOLE <console-name> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(CONSOLE)
```

Note: You cannot specify the WHEN operand on the RDEFINE and RALTER
commands for profiles in the CONSOLE class.
To remove a non-compliant access list entry use the RACF PERMIT and SETROPTS
commands:

```text
PERMIT CONSOLE <console-name> +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(CONSOLE)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.11 Ensure that access to system USER catalogs is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('SYSTEM USER CATALOG')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 2.4.12 Ensure that access to Libraries containing EXIT modules is controlled (Automated)

Level: L2

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<exit-library>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('EXIT LIBRARY')
PERMIT '<exit-library>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<exit-library>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<exit-library>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 3.1 Ensure that SETROPTS CMDVIOL is in effect (Automated)

Level: L1

To modify the CMDVIOL parameter use the RACF SETROPTS command:

```text
SETROPTS CMDVIOL
```

## 3.2 Ensure that SETROPTS SAUDIT is in effect (Automated)

Level: L1

To modify the SAUDIT parameter use the RACF SETROPTS command:

```text
SETROPTS SAUDIT
```

## 3.3 Ensure that SETROPTS AUDIT is enabled for ACTIVE classes (Automated)

Level: L1

Issue the following TSO command:

```text
SETROPTS LIST
```

Review the command output in the AUDIT CLASSES = section.
Verify that all ACTIVE classes appear.
Remediation Procedure
To enable AUDIT for all classes use the RACF SETROPTS command:

```text
SETROPTS AUDIT(*)
```

Notes:
• It is generally recommended to activate auditing for all classes via
(*) to ease administrative overhead. INACTIVE classes will not
generate audit records so there is no disadvantage to enabling the
option.
• If you activate auditing for a class using SETROPTS AUDIT, RACF
activates auditing for all classes in the class descriptor table that
have the same POSIT value as the class you specify. For example,
the classes TIMS, GIMS, and AIMS all have a POSIT value of 4 in
their respective class descriptor table entries. If you activate
auditing for any one of these classes, you activate auditing for all of
them.

## 3.4 Ensure that SETROPTS OPERAUDIT is in effect (Automated)

Level: L1

To modify the OPERAUDIT parameter use the RACF SETROPTS command:

```text
SETROPTS OPERAUDIT
```

## 3.5 Ensure that SETROPTS INITSTATS is in effect (Automated)

Level: L1

To modify the INITSTATS parameter use the RACF SETROPTS command:

```text
SETROPTS INITSTATS
```

Note: For applications that specify the APPL operand on the RACROUTE
REQUEST=VERIFY macro, you can define a profile in the APPL class to
specify that the application needs only daily statistics recorded for its
users. To do this, specify the RACF-INITSTATS(DAILY) string in the
APPLDATA field.

## 3.6 Ensure that the assignment of the RACF AUDITOR or ROAUDIT attribute is justified (Automated)

Level: L1

To remove the AUDITOR or ROAUDIT attributes use the RACF ALTUSER command:

```text
ALTUSER <user-id> +
        NOAUDITOR +
        NOROAUDIT
```

To remove group-AUDITOR authority use the RACF CONNECT command:

```text
CONNECT <user-id> +
        GROUP(<group>) +
        NOAUDITOR
```

## 3.7 Ensure that effective SMF records collection options are set (Automated)

Level: L1

To make changes persistent update the SMFPRMxx parmlib member to use:

```text
ACTIVE
JWT(0015)
MAXDORM (0500)
SYS(DETAIL)
```

Note: The two alphanumeric characters, represented by xx, are appended
to SMFPRM to identify your SMFPRMxx member.
The site should follow their standard procedures for cycling the SMF started task to
apply the changes.

## 3.8 Ensure that an automated process is in place to collect and retain SMF data (Manual)

Level: L1

Ensure that automated mechanisms are in place to collect and retain all SMF data
produced on the system. Dump the SMF files (MANx) in systems based on the following
guidelines:
1. Dump each SMF file as it fills up during the normal course of daily processing.
2. Dump all remaining SMF data at the end of each processing day.
The same procedure applies if you use LOGSTREAM.

## 3.9 Ensure that required SMF data record types are collected (Automated)

Level: L1

To make changes persistent update the SMFPRMxx parmlib member to collect the
required types. The specific parameter to use will depend on whether a site uses log
streams for SMF recording.
Note: The two alphameric characters, represented by xx, are appended to
SMFPRM to identify your SMFPRMxx member.
The site should follow their standard procedures for cycling the SMF started task to
apply the changes.

## 3.10 Ensure that RACF audit logs is reviewed on a regular basis (Manual)

Level: L1

Ensure that site auditors are reviewing RACF event logs (SMF type 80) at least daily,
and analyze any security related events.
Including but not limited to:
• invalid access attempts
• new accounts creation
• elevation of privileges
• change of identity
• access to sensitive resources

## 3.11 Ensure regular audits of AC=1 modules in APF authorized libraries are conducted (Manual)

Level: L1

Any discrepancy must be fixed: documentation updated and/or libraries/modules
removed.

## 3.12 Ensure that only supported software is installed and active on the system (Manual)

Level: L1

Upgrade the software found at a version less than the current supported version.
Replace or remove any software out of support.

## 3.13 Ensure all OS software on your system is supported (Manual)

Level: L1

Implement a formal migration plan for removing or upgrading OS systems software prior
to the date the vendor drops security patch support.

## 3.14 Implement sensitive z/OS data set monitoring (Manual)

Level: L1

Implement a z/OS sensitive dataset monitoring tool.

## 3.15 Ensure that SETROPTS REALDSN is in effect (Automated)

Level: L1

To enable REALDSN use the RACF SETROPTS command:

```text
SETROPTS REALDSN
```

## 4.1 Ensure that RACF database is backed up on a scheduled basis (Manual)

Level: L1

Implement a daily backup.

## 4.2 Ensure that the RACF PRIM and BACK databases are isolated (Manual)

Level: L1

Issue the following TSO command:

```text
RVARY LIST
```

Verify that the VOLUME values for the PRIM and BACK are different for RACF databases
that have YES in the ACTIVE column.
Remediation Procedure
Consult the z/OS Security Server RACF Security System Programmer's Guide for
guidance on moving the RACF database data sets.
Note: Depending upon your configuration, modify the ICHRDSNT load
module table or the IRRPRMxx PARMLIB member and plan an IPL of the
system (or the entire sysplex if in DATASHARING mode).

## 4.3 Ensure sensitive data sets are encrypted with z/OS data set encryption (Manual)

Level: L1

Consult the z/OS DFSMS Using Data Sets: Data set encryption manual section for
guidance on establishing z/OS data set encryption.

## 4.4 Ensure that RACF application identity mapping (AIM) is at stage 3 (Manual)

Level: L1

Refer to the Security Server RACF System Programmer's Guide for considerations and
instructions on using the IRRIRA00 utility to advances the application identity mapping
stage for RACF databases.

## 4.5 Ensure that RACF ENQ names are not in the Global Resource Serialization (GRS) Resource Name List (Manual)

Level: L1

RACF resource names are removed from the specified resource name list (RNL)
returned by the RACF_GRS_RNL health check.

## 4.6 Ensure that SETROPTS GRPLIST is in effect (Automated)

Level: L1

To activate list-of-groups authority checking use the RACF SETROPTS command:

```text
SETROPTS GRPLIST
```

## 4.7 Ensure that SETROPTS NOSTATISTICS(*) is in effect (Automated)

Level: L1

To bypass resource statistics collection use the RACF SETROPTS command:

```text
SETROPTS NOSTATISTICS(*)
```

## 4.8 Ensure that RACF is enabled for Sysplex communication (Automated)

Level: L1

Refer to the Security Server RACF System Programmer's Guide for considerations and
instructions on enabling sysplex communication.

## 4.9 Ensure that Validated Boot for z/OS is in effect (Manual)

Level: L2

Consult the dedicated Validated Boot for z/OS support page.

## 4.10 Ensure that the site is registered to the IBM Z and IBM LinuxONE Security Portal (Manual)

Level: L1

The instructions for requesting access to the Security Portal can be found at: IBM Z and
IBM LinuxONE Security Portal Registration

## 5.1 Ensure that DFSMS is configured (Manual)

Level: L1

To make changes persistent update the IGDSMSxx member to use:

```text
SMS
ACDS(<dataset-name>)
COMMDS(<dataset-name>)
```

The site should follow their standard procedures for cycling the SMF started task to
apply the changes.

## 5.2 Ensure that access to the Tape Bypass Label Processing (BLP) resource is controlled (Automated)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a FACILITY profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE FACILITY ICHBLP +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('TAPE BYPASS LABEL PROCESSING (BLP)')
PERMIT ICHBLP CLASS(FACILITY) +
       ACCESS(UPDATE) ID(STGADMIN OPERATOR SYSPROG)
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER and
SETROPTS commands:

```text
RALTER FACILITY ICHBLP +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entry use the RACF PERMIT and SETROPTS
commands:

```text
PERMIT ICHBLP CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 5.3 Ensure that SETROPTS ADSP is disabled (Automated)

Level: L1

To modify the ADSP parameter use the RACF SETROPTS command:

```text
SETROPTS NOADSP
```

## 5.4 Ensure that access to DFSMS control data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('DFSMS CONTROL LIBRARY')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 6.1.1 Ensure CSSMTP started task user ID is PROTECTED (Automated)

Level: L1

To make a user ID PROTECTED use the RACF ALTUSER command:

```text
ALTUSER <user-id> +
        NOPASSWORD +
        NOPHRASE +
        NOOIDCARD
```

## 6.1.2 Ensure that the STARTED resource class is used to assign user IDs to CSSMTP started tasks (Automated)

Level: L1

To activate the STARTED class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(STARTED)
```

To enable generic profile checking for the STARTED class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(STARTED)
```

To RACLIST the STARTED class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(STARTED)
```

To create a STARTED profile use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE STARTED CSSMTP.* +
        UACC(NONE) +
        DATA('COMM SERVER SIMPLE MAIL TRANSFER PROTOCOL (CSSMTP)') +
        STDATA( +
                USER(<cssmtp-user>) +
                GROUP(<cssmtp-group>) +
              )
SETROPTS REFRESH RACLIST(STARTED)
```

## 6.1.3 Ensure AT-TLS protection is enabled for CSSMTP (Manual)

Level: L1

The site will need to follow their standard change management process for updating
CSSMTP configuration file statements with compliant values.

## 6.1.4 Ensure that access to CSSMTP started task data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('CSSMTP')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 6.2.1 Ensure that the STARTED resource class is used to assign user IDs with proper parameters to FTP server started tasks (Automated)

Level: L1

To activate the STARTED class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(STARTED)
```

To enable generic profile checking for the STARTED class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(STARTED)
```

To RACLIST the STARTED class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(STARTED)
```

To create a STARTED profile use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE STARTED FTPD*.* +
        UACC(NONE) +
        DATA('FTP SERVER DAEMON') +
        STDATA( +
                USER(<ftpd-user>) +
                GROUP(<ftpd-group>) +
              )
SETROPTS REFRESH RACLIST(STARTED)
```

To make a user ID PROTECTED use the RACF ALTUSER command:

```text
ALTUSER <ftpd-id> +
        NOPASSWORD +
        NOPHRASE +
        NOOIDCARD
```

To modify the OMVS segment for a user ID use the RACF ALTUSER command:

```text
ALTUSER <ftpd-id> +
        OMVS( +
           UID(0) +
           HOME('/') +
           PROGRAM('/bin/sh') +
        )
```

Notes:
1. If the security administrator has defined the SHARED.IDS profile in
the UNIXPRIV class, the UID value must be unique. Use the SHARED
keyword in addition to UID to assign a value that is already in use.
2. OMVS DIRECTORY and PROGRAM values are case sensitive, so be
sure they are entered as-is and not translated to upper case.

## 6.2.2 Ensure startup parameters for the FTP daemon do not allow ANONYMOUS or INACTIVE keywords (Manual)

Level: L1

The site will need to follow their standard change management process for updating
started task procedures to to add DD statements or update non-compliant PARM
parameters.
The site will need to follow their standard change management process for updating
PROFILE.TCPIP TCP/IP profiles to remove non-compliant PARMSTRING parameters.

## 6.2.3 Ensure FTP.DATA configuration statements enforce secure configuration (Manual)

Level: L1

The site will need to follow their standard change management process for updating
FTP server configuration statements in FTP.DATA with compliant values.

## 6.2.4 Ensure FTP.DATA configuration statements enforce AT- TLS protection (Manual)

Level: L1

The site will need to follow their standard change management process for updating
FTP server configuration statements in FTP.DATA with compliant values.

## 6.2.5 Ensure user exits for the FTP server are not used without approval (Manual)

Level: L1

Review the configuration statements in the FTP.DATA file. Review the FTP daemon
STEPLIB, system LINKLIST, and Link Pack Area libraries. If FTP Server exits are
enabled or present and have not been approved by the site IAM and not securely
written and implemented by the site systems programmer, they should not be installed.
Verify that none of the following exits are installed unless they have met the
requirements listed above:
• FTCHKCMD
• FTCHKIP
• FTCHKJES
• FTCHKPWD
• FTPOSTPR
• FTPSMFEX

## 6.2.6 Ensure that access to the warning banner for the FTP server is controlled (Automated)

Level: L1

The site will need to folllow their standard change management process for updating
FTP server configuration statements in FTP.DATA with a compliant BANNER value.
To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(READ) +
      AUDIT(FAILURES(READ)) +
      DATA('FTP SERVER LOGON BANNER')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(READ) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

To modify the audit flags for a UNIX file use the chaudit command:

```text
chaudit w=sf,rx+f /etc/ftp.banner
```

To modify the access permissions for a UNIX file use the chmod command:

```text
chmod 744 /etc/ftp.banner
```

## 6.2.7 Ensure SMF recording options for the FTP Server are configured (Manual)

Level: L1

The site will need to follow their standard change management process for updating
FTP server configuration statements in FTP.DATA with compliant values.

## 6.2.8 Ensure UNIX permission and user audit bits for FTP server are configured (Manual)

Level: L1

To modify the audit flags for a UNIX file use the chaudit command:

```text
chaudit rwx=f /usr/lpp/tcpip/sbin/ftpd
chaudit rwx=f /usr/lpp/tcpip/sbin/ftpdns
chaudit w=sf,rx+f /etc/ftp.data
```

To modify the access permissions for a UNIX file use the chmod command:

```text
chmod 740 /usr/lpp/tcpip/sbin/ftpd
chmod 755 /usr/lpp/tcpip/sbin/ftpdns
chmod 744 /etc/ftp.data
```

## 6.2.9 Ensure access to FTP server FTP.DATA data sets is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('FTP SERVER CONFIGURATION')
PERMIT '<profile>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 6.2.10 Ensure access to FTP control card data sets is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<profile>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('FTP CONTROL CARDS')
PERMIT '<profile>' GENERIC +
       ACCESS(READ) ID(<compliant-id>)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<profile>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<profile>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 6.3.1 Ensure SSH daemon is configured to only use the SSHv2 protocol (Manual)

Level: L1

The site will need to follow their standard change management process for updating
sshd_config configuration files with compliant values.

## 6.3.2 Ensure SSH daemon is configured to use FIPS 140-2 compliant cryptographic provider (Manual)

Level: L2

The site will need to follow their standard change management process for updating
sshd_config configuration files with compliant values.

## 6.3.3 Ensure SSH daemon is configured with a logon banner (Manual)

Level: L1

The site will need to follow their standard change management process for updating
sshd_config configuration files with compliant values.
To modify the audit flags for a UNIX file use the chaudit command:

```text
chaudit w=sf,rx+f /etc/ssh.banner
```

To modify the access permissions for a UNIX file use the chmod command:

```text
chmod 744 /etc/ssh.banner
```

## 6.3.4 Ensure SSH daemon is configured for SMF logging (Manual)

Level: L1

Consult the z/OS OpenSSH User's Guide for guidance on configuring z/OS OpenSSH
to collect SMF records.

## 6.3.5 Ensure SSH daemon is configured to use SAF keyrings for key storage (Manual)

Level: L1

Consult the z/OS OpenSSH User's Guide for guidance on configuring z/OS OpenSSH
to setup up server authentication where keys are stored in RACF key rings.

## 6.4.1 Ensure syslog daemon is started at z/OS initialization (Manual)

Level: L1

Consult the z/OS Communications Server - IP Configuration Guide for guidance on
starting and stopping syslogd.

## 6.4.2 Ensure that the STARTED resource class is used to assign user IDs with proper parameters to syslog daemon started tasks (Manual)

Level: L1

To activate the STARTED class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(STARTED)
```

To enable generic profile checking for the STARTED class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(STARTED)
```

To RACLIST the STARTED class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(STARTED)
```

To create a STARTED profile use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE STARTED SYSLOGD.* +
        UACC(NONE) +
        DATA('UNIX SYSLOG DAEMON') +
        STDATA( +
                USER(<syslogd-user>) +
                GROUP(<syslogd-group>) +
              )
SETROPTS REFRESH RACLIST(STARTED)
```

To make a user ID PROTECTED use the RACF ALTUSER command:

```text
ALTUSER <syslogd-user> +
        NOPASSWORD +
        NOPHRASE +
        NOOIDCARD
```

To modify the OMVS segment for a user ID use the RACF ALTUSER command:

```text
ALTUSER <syslogd-user> +
        OMVS( +
           UID(0) +
           HOME('/') +
           PROGRAM('/bin/sh') +
        )
```

Notes:
1. If the security administrator has defined the SHARED.IDS profile in
the UNIXPRIV class, the UID value must be unique. Use the SHARED
keyword in addition to UID to assign a value that is already in use.
2. OMVS DIRECTORY and PROGRAM values are case sensitive, so be
sure they are entered as-is and not translated to upper case.
To add an access list entries use the RACF PERMIT command:

```text
PERMIT BPX.STOR.SWAP CLASS(FACILITY) +
       ACCESS(READ) ID(<syslogd-user>)
SETROPTS REFRESH RACLIST(FACILITY)
```

## 6.4.3 Ensure permission and user audit bits for syslog daemon component are configured (Manual)

Level: L1

To modify the audit flags for a UNIX file use the chaudit command:

```text
chaudit rwx=f /usr/lpp/tcpip/sbin/syslogd
chaudit w=sf,rx+f /etc/syslog.conf
```

To modify the access permissions for a UNIX file use the chmod command:

```text
chmod 740 /usr/lpp/tcpip/sbin/syslogd
chmod 744 /etc/syslog.conf
```

## 6.4.4 Ensure that access to syslog daemon archive data sets is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<syslogd-archive>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('UNIX SYSLOGD ARCHIVE')
PERMIT '<syslogd-archive>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<syslogd-archive>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<syslogd-archive>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 6.5.1 Ensure configuration files for the TCP/IP stack are explicitly specified (Manual)

Level: L1

The site will need to follow their standard change management process for updating
started task procedures to add DD statements or update non-compliant PARM
parameters.

## 6.5.2 Ensure TCP/IP stack configuration defined in TCPIP.DATA meets minimum requirements (Manual)

Level: L1

The site will need to follow their standard change management process for updating
TCPIP.DATA configuration files.

## 6.5.3 Ensure hosts identified by the NSINTERADDR statement are protected (Manual)

Level: L1

Verify that if the NSINTERADDR statements are not specified in the TCP/IP Data
configuration file, this is not applicable. Verify that the NSITERADDR statements specified
in the TCP/IP Data configuration file.
• The NSINTERADDR statements refer to hosts connected directly to networks within
the physical premises of the host site.
• The NSINTERADDR statements refer to hosts that are located in areas with
physical access limited to authorized personnel.
Ensure that the hosts and the hosts components identified in the NSINTERADDR
statement are protected. Ensure that any NSINTERADDR statements coded in the
TCPIP.DATA file refer to hosts connected directly to networks within the physical
premises of the host site and located in areas with physical access limited to authorized
personnel.

## 6.5.4 Ensure TCP/IP stack configuration defined in PROFILE.TCPIP meets minimum requirements (Manual)

Level: L1

The site will need to follow their standard change management process for updating
PROFILE.TCPIP configuration files.

## 6.5.5 Ensure permission and user audit bits for z/OS UNIX file system objects that are part of the base TCP/IP component are configured (Manual)

Level: L1

To modify the audit flags for a UNIX file use the chaudit command:

```text
chaudit w=sf,rx+f /etc/hosts
chaudit w=sf,rx+f /etc/protocol
chaudit w=sf,rx+f /etc/resolv.conf
chaudit w=sf,rx+f /etc/services
chaudit w=sf,rx+f /usr/lpp/tcpip/bin
chaudit w=sf,rx+f /usr/lpp/tcpip/sbin
```

To modify the access permissions for a UNIX file use the chmod command:

```text
chmod 744 /etc/hosts
chmod 744 /etc/protocol
chmod 744 /etc/resolv.conf
chmod 740 /etc/services
chmod 755 /usr/lpp/tcpip/bin
chmod 755 /usr/lpp/tcpip/sbin
```

## 6.5.6 Ensure access to TCP/IP SAF resources is controlled (Manual)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(SERVAUTH)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(SERVAUTH)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(SERVAUTH)
```

To create catch-all profiles use the RACF RDEFINE command:

```text
RDEFINE SERVAUTH EZA.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('CATCH-ALL PROFILE')
RDEFINE SERVAUTH EZB.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('CATCH-ALL PROFILE')
RDEFINE SERVAUTH EZB.INITSTACK.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('ACCESS TCP/IP STACK BEFORE AT-TLS POLICIES HAVE BEEN INSTALLED')
RDEFINE SERVAUTH EZB.FTP.*.*.ACCESS.HFS +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ACCESS UNIX ENVIRONMENT VIA FTP')
RDEFINE SERVAUTH EZB.FTP.*.*.ACCESS.JES +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ACCESS FTP JES MODE')
RDEFINE SERVAUTH IST.** +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('CATCH-ALL PROFILE')
SETROPTS REFRESH RACLIST(SERVAUTH)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER SERVAUTH <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(SERVAUTH)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(SERVAUTH) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(SERVAUTH)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 6.5.7 Ensure that the SERVAUTH resource class is enabled (Manual)

Level: L1

To activate RACF classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(SERVAUTH)
```

To enable generic profile checking for a RACF class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(SERVAUTH)
```

To RACLIST a RACF class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(SERVAUTH)
```

## 6.5.8 Ensure that the STARTED resource class is used to assign user IDs with proper parameters to base TCP/IP component started tasks (Manual)

Level: L1

To activate the STARTED class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(STARTED)
```

To enable generic profile checking for the STARTED class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(STARTED)
```

To RACLIST the STARTED class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(STARTED)
```

To create a STARTED profile use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE STARTED TCPIP.* +
        UACC(NONE) +
        DATA('TCP/IP STACK') +
        STDATA( +
                USER(<tcpip-user>) +
                GROUP(<tcpip-group>) +
                TRUSTED +
              )
RDEFINE STARTED EZAZSSI.* +
        UACC(NONE) +
        DATA('START VMCF AND TNF AS RESTARTABLE SUBSYSTEMS') +
        STDATA( +
                USER(<ezazssi-user>) +
                GROUP(<ezazssi-group>) +
              )
SETROPTS REFRESH RACLIST(STARTED)
```

To make a user ID PROTECTED use the RACF ALTUSER command:

```text
ALTUSER <user-id> +
        NOPASSWORD +
        NOPHRASE +
        NOOIDCARD
```

To modify the OMVS segment for a user ID use the RACF ALTUSER command:

```text
ALTUSER <tcpip-id> +
        OMVS( +
           UID(0) +
           HOME('/') +
           PROGRAM('/bin/sh') +
        )
```

Notes:
1. If the security administrator has defined the SHARED.IDS profile in
the UNIXPRIV class, the UID value must be unique. Use the SHARED
keyword in addition to UID to assign a value that is already in use.
2. OMVS DIRECTORY and PROGRAM values are case sensitive, so be
sure they are entered as-is and not translated to upper case.

## 6.5.9 Ensure access to data sets for the base TCP/IP component is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<tcpip-base>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('BASE TCP/IP COMPONENT')
PERMIT '<tcpip-base>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<tcpip-base>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<tcpip-base>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 6.6.1 Ensure configuration statements for the TN3270E telnet server are configured (Manual)

Level: L1

The site will need to follow their standard change management process for updating
TN3270E configuration files.

## 6.6.2 Ensure VTAM session setup controls for the TN3270E telnet server are configured (Manual)

Level: L1

The site will need to follow their standard change management process for updating
TN3270E configuration files.

## 6.6.3 Ensure a warning banner for the TN3270 telnet server is configured (Manual)

Level: L1

The site will need to follow their standard change management process for updating
TN3270E configuration files.

## 6.6.4 Ensure AT-TLS protection is enabled for the TN3270 telnet server (Manual)

Level: L1

The site will need to follow their standard change management process for updating
TN3270E configuration files.

## 6.6.5 Ensure SMF recording options for the TN3270 telnet server are configured (Manual)

Level: L1

The site will need to follow their standard change management process for updating
TN3270E configuration files.

## 6.6.6 Ensure that access to the otelnetd and EZATNTLE programs is controlled (Manual)

Level: L1

To create a PROGRAM profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE PROGRAM EZATNTLE +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        ADDMEM('SYS1.TCPIP.SEZALOAD'//NOPADCHK) +
        DATA("Z/OS UNIX TELNET SERVER")
RDEFINE PROGRAM OTELNETD +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        ADDMEM('SYS1.TCPIP.SEZALOAD'//NOPADCHK) +
        DATA("Z/OS UNIX TELNET SERVER ALIAS")
SETROPTS REFRESH WHEN(PROGRAM)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER PROGRAM <profile> +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH WHEN(PROGRAM)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(PROGRAM) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH WHEN(PROGRAM)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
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

## 6.7.2 Ensure that access to the system data sets used to support the VTAM network is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<vtam-dataset>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('MASTER CATALOG')
PERMIT '<vtam-dataset>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<vtam-dataset>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<vtam-dataset>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 7.1.1 Ensure that access to ICSF installation data sets is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'CSF.**' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('ICSF SYSTEM DATA SETS')
PERMIT 'CSF.**' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'CSF.**' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'CSF.**' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 7.1.2 Ensure that the STARTED resource class is used to assign user IDs with proper parameters to ICSF started tasks (Automated)

Level: L1

To activate the STARTED class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(STARTED)
```

To enable generic profile checking for the STARTED class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(STARTED)
```

To RACLIST the STARTED class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(STARTED)
```

To create a STARTED profile use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE STARTED CSF.* +
        UACC(NONE) +
        DATA('INTEGRATED CRYPTO SERVICE FACILITY') +
        STDATA( +
                USER(<icsf-user>) +
              )
SETROPTS REFRESH RACLIST(STARTED)
```

To modify a STARTED profile use the RACF RALTER and SETROPTS commands:

```text
RALTER STARTED CSF.* +
       STDATA( +
               NOPRIVILEGED +
               NOTRUSTED +
             )
SETROPTS REFRESH RACLIST(STARTED)
```

To make a user ID PROTECTED use the RACF ALTUSER command:

```text
ALTUSER <icsf-id> +
        NOPASSWORD +
        NOPHRASE +
        NOOIDCARD
```

To remove the SPECIAL attribute use the RACF ALTUSER command:

```text
ALTUSER <icsf-id> NOSPECIAL
```

To modify the OMVS segment for a user ID use the RACF ALTUSER command:

```text
ALTUSER <icsf-id> +
        OMVS( +
           UID(1) +
        )
```

Notes:
1. If the security administrator has defined the SHARED.IDS profile in
the UNIXPRIV class, the UID value must be unique. Use the SHARED
keyword in addition to UID to assign a value that is already in use.
2. OMVS DIRECTORY and PROGRAM values are case sensitive, so be
sure they are entered as-is and not translated to upper case.

## 7.1.3 Ensure CSFINPV2 requires signature verification (Manual)

Level: L1

To create a PROGRAM profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE PROGRAM CSFINPV2 +
        AUDIT(FAILURES(READ)) +
        ADDMEM('SYS1.SIEALNKE'//NOPADCHK) +
        SIGVER( +
                FAILLOAD(ANYBAD) +
                SIGAUDIT(ANYBAD) +
                SIGREQUIRED(YES) +
              )
SETROPTS REFRESH WHEN(PROGRAM)
```

To modify the AUDIT, WARN, or SIGVER segment settings for a general resource profile
use the RACF RALTER command:

```text
RALTER PROGRAM ICHDSM00 +
       AUDIT(FAILURES(READ)) +
       NOWARNING +
       SIGVER( +
               FAILLOAD(ANYBAD) +
               SIGAUDIT(ANYBAD) +
               SIGREQUIRED(YES) +
             )
SETROPTS REFRESH WHEN(PROGRAM)
```

## 7.1.4 Ensure ICSF is configured to start during IPL (Manual)

Level: L1

Create the ICSFPROC and ICSF parameters in the IEASYSxx PARMLIB member and
modify the ICSF started procedure to accept the PRM procedure variable.

## 7.1.5 Ensure that ICSF Master Keys are managed by a Trusted Key Entry (TKE) workstation (Manual)

Level: L2

For an interactive starting point and access to a variety of technical resources about
z/OS Trusted Key Entry, see z/OS Trusted Key Entry Workstation content solution.

## 7.2.1 Ensure crypto usage statistics are enabled (Manual)

Level: L1

The site will need to follow their standard change management process for updating
parameters in the ICSF installation options data set to update non-compliant
parameters.

## 7.2.2 Ensure crypto key lifecycle auditing is enabled (Manual)

Level: L1

The site will need to follow their standard change management process for updating
parameters in the ICSF installation options data set to update non-compliant
parameters.

## 7.2.3 Ensure crypto key usage auditing is enabled (Manual)

Level: L1

The site will need to follow their standard change management process for updating
parameters in the ICSF installation options data set to update non-compliant
parameters.

## 7.2.4 Ensure ICSF key data sets have a system backup (Manual)

Level: L1

The site will need to follow their standard change management process for making
updates to the system's backup procedure.

## 7.2.5 Ensure ICSF master keys have a backup procedure (Manual)

Level: L1

Create a procedure for backing up and restoring the Crypto Express master keys.

## 7.2.6 Ensure all ICSF key data sets are in common record format (Manual)

Level: L1

The z/OS Cryptographic Services Integrated Cryptographic Service Facility
Administrator's Guide provides guidance on using the xKDS CONVERSION utility to
convert the record format of a KDS.

## 7.2.7 Ensure all ICSF key data sets are enabled for sysplex sharing (Manual)

Level: L1

The site will need to follow their standard change management process for updating
parameters in the ICSF installation options data set to update non-compliant
parameters.

## 7.2.8 Ensure ICSF is running with FIPSMODE enabled (Manual)

Level: L1

The site will need to follow their standard change management process for updating
parameters in the ICSF installation options data set to update non-compliant
parameters.

## 7.2.9 Ensure CCA operational keys are created with WRAPENH3 key wrapping (Manual)

Level: L1

The site will need to follow their standard change management process for updating
parameters in the ICSF installation options data set to update non-compliant
parameters.

## 7.3.1 Ensure that the CSFSERV class is active (Manual)

Level: L1

To activate the CSFSERV class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(CSFSERV)
```

To modify the UACC setting for a profile use the RACF RALTER command:

```text
RALTER CSFSERV <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

## 7.3.2 Ensure that the CSFKEYS class is active (Manual)

Level: L1

To activate the CSFKEYS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(CSFKEYS)
```

To modify the UACC setting for a profile use the RACF RALTER command:

```text
RALTER CSFKEYS <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

## 7.3.3 Ensure that the CRYPTOZ class is active (Manual)

Level: L1

To activate the CRYPTOZ class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(CRYPTOZ)
```

To modify the UACC setting for a profile use the RACF RALTER command:

```text
RALTER CRYPTOZ <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

## 7.3.4 Ensure that the XCSFKEY class is active (Manual)

Level: L1

To activate the XCSFKEY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(XCSFKEY)
```

To modify the UACC setting for a profile use the RACF RALTER command:

```text
RALTER XCSFKEY <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

## 7.3.5 Ensure ICSF key store policy controls are enabled (Manual)

Level: L1

To create general resource profiles use the RACF RDEFINE command:

```text
RDEFINE XFACILIT CSF.CKDS.TOKEN.CHECK.LABEL.FAIL +
        DATA('ACTIVATES ICSF KEY STORE POLICY FOR CKDS IN FAIL MODE') RDEFINE XFACILIT CSF.PKDS.TOKEN.CHECK.LABEL.FAIL +
        DATA('ACTIVATES ICSF KEY STORE POLICY FOR PKDS IN FAIL MODE')
```

Note: Depending on the RACF class settings you may be required to
issue a RACF SETROPTS REFRESH command for updates to be effective.

## 7.3.6 Ensure access to ICSF key data sets is controlled (Manual)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD 'CSF.KDS.**' GENERIC +
      UACC(NONE) +
      AUDIT(ALL(READ)) +
      DATA('ICSF KEY DATA SETS')
PERMIT 'CSF.KDS.**' GENERIC +
       ACCESS(ALTER) ID(<icsf-id>)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD 'CSF.KDS.**' GENERIC +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT 'CSF.KDS.**' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 7.3.7 Ensure access to ICSF administrative services is controlled (Manual)

Level: L1

To activate the CSFSERV class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(CSFSERV)
```

To create general resource profiles use the RACF RDEFINE command:

```text
RDEFINE CSFSERV <resource> +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('<description>')
PERMIT <resource> CLASS(CSFSERV) +
       ACCESS(ALTER) ID(<icsf-admin>)
```

Note: Depending on the RACF class settings you may be required to
issue a RACF SETROPTS REFRESH command for updates to be effective.
To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER CSFSERV <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

Note: Depending on the RACF class settings you may be required to
issue a RACF SETROPTS REFRESH command for updates to be effective.
To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(<class>) +
       DELETE ID(<non-compliant>)
```

Note: Depending on the RACF class settings you may be required to
issue a RACF SETROPTS REFRESH command for updates to be effective.
To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 7.3.8 Ensure access to ICSF operator commands is controlled (Manual)

Level: L1

To activate the OPERCMDS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(OPERCMDS)
```

To enable generic profile checking for the OPERCMDS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(OPERCMDS)
```

To RACLIST the OPERCMDS class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(OPERCMDS)
```

To create an OPERCMDS profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE OPERCMDS MVS.DISPLAY.ICSF +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('DISPLAY ICSF COMMAND')
PERMIT MVS.DISPLAY CLASS(OPERCMDS) +
       ACCESS(READ) ID(SYSPROG)
RDEFINE OPERCMDS MVS.SETICSF +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('SETICSF COMMAND')
PERMIT MVS.SETICSF CLASS(OPERCMDS) +
       ACCESS(READ) ID(SYSPROG)
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER OPERCMDS <profile> +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(OPERCMDS) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.1.1 Ensure that access to JES2 system commands is controlled (Manual)

Level: L1

To activate the OPERCMDS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(OPERCMDS)
```

To enable generic profile checking for the OPERCMDS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(OPERCMDS)
```

To RACLIST the OPERCMDS class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(OPERCMDS)
```

To create an OPERCMDS profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE OPERCMDS <jesx>.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL COMMAND PROFILE FOR JES2 SUBSYSTEM NAMED <jesx>') PERMIT <jesx>.** CLASS(OPERCMDS) +
       ACCESS(CONTROL) ID(SYSPROG)
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER OPERCMDS <profile> +
       UACC(NONE) +
       AUDIT(<audit>) +
       NOWARNING
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(OPERCMDS) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(OPERCMDS)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.2.1 Ensure that the JESSPOOL resource class is enabled (Manual)

Level: L1

To activate the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESSPOOL)
```

To enable generic profile checking for the JESSPOOL class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESSPOOL)
```

To RACLIST the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(JESSPOOL)
```

## 8.2.2 Ensure that access to JES2 spool resources is controlled (Manual)

Level: L1

To activate the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESSPOOL)
```

To enable generic profile checking for the JESSPOOL class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESSPOOL)
```

To RACLIST the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(JESSPOOL)
```

To create a JESSPOOL profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE JESSPOOL ** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE FOR JES SPOOL OUTPUT')
PERMIT ** CLASS(JESSPOOL) +
       ACCESS(ALTER) ID(OPERATOR SYSPROG)
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER JESSPOOL ** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT ** CLASS(JESSPOOL) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.2.3 Ensure that access to JES2 trace resources is controlled (Manual)

Level: L1

To activate the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESSPOOL)
```

To enable generic profile checking for the JESSPOOL class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESSPOOL)
```

To RACLIST the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(JESSPOOL)
```

To create a JESSPOOL profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE JESSPOOL <localnodeid>.*.$TRCLOG.*.*.JESTRACE +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL JES2 TRACE OUTPUT')
PERMIT <localnodeid>.*.$TRCLOG.*.*.JESTRACE CLASS(JESSPOOL) +
       ACCESS(ALTER) ID(OPERATOR SYSPROG)
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER JESSPOOL <localnodeid>.*.$TRCLOG.*.*.JESTRACE +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESSPOOL) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.2.4 Ensure that access to JESNEWS resources is controlled (Manual)

Level: L1

To activate the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESSPOOL)
```

To enable generic profile checking for the JESSPOOL class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESSPOOL)
```

To RACLIST the JESSPOOL class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(JESSPOOL)
```

To create a JESSPOOL profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE JESSPOOL <localnodeid>.*.$JESNEWS.*.*.JESNEWS +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL JES2 JESNEWS')
PERMIT <localnodeid>.*.$JESNEWS.*.*.JESNEWS CLASS(JESSPOOL) +
       ACCESS(READ) ID(*)
PERMIT <localnodeid>.*.$JESNEWS.*.*.JESNEWS CLASS(JESSPOOL) +
       ACCESS(ALTER) ID(OPERATOR SYSPROG)
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER JESSPOOL <localnodeid>.*.$JESNEWS.*.*.JESNEWS +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESSPOOL) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(JESSPOOL)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.1 Ensure that the JESJOBS resource class is configured (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE JESJOBS CANCEL.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS ENCRYPT.** +
        DATA('DEFAULT KEY LABEL TO USE TO ENCRYPT JES SPOOL DATA SETS') RDEFINE JESJOBS GROUPREG.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS HOLD.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS JOBCLASS.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS JOBNFY.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS MODIFY.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS PURGE.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS RELEASE.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS REROUTE.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS RESTART.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS SPIN.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS SPOOLIO.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS START.** +
        DATA('CATCH-ALL PROFILE')
RDEFINE JESJOBS SUBMIT.** +
        DATA('CATCH-ALL PROFILE')
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.2 Ensure that access to JESJOBS CANCEL resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS CANCEL.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT CANCEL.** CLASS(JESJOBS) +
       ACCESS(ALTER) ID(OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS CANCEL.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.3 Ensure that access to JESJOBS GROUPREG resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS GROUPREG.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT GROUPREG.** CLASS(JESJOBS) +
       ACCESS(READ) ID(PRODCNTL SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS GROUPREG.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.4 Ensure that access to JESJOBS HOLD resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS HOLD.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT HOLD.** CLASS(JESJOBS) +
       ACCESS(READ) ID(OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS HOLD.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.5 Ensure that access to JESJOBS JOBCLASS resources is controlled (Manual)

Level: L1

To activate a class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the a class use the RACF SETROPTS command:

```text
SETROPTS GENERIC(FACILITY)
SETROPTS GENERIC(JESJOBS)
```

To RACLIST the a class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To enable enforcement of JOBCLASS security use the RACF RDEFINE and SETROPTS
commands:

```text
RDEFINE FACILITY JES.JOBCLASS.OWNER +
        DATA('ENFORCE JESJOBS JOBCLASS PROFILES FOR JOB OWNERS')
RDEFINE FACILITY JES.JOBCLASS.SUBMITTER +
        DATA('ENFORCE JESJOBS JOBCLASS PROFILES FOR JOB SUBMITTERS') SETROPTS REFRESH RACLIST(FACILITY)
```

To create a JESJOBS profile use the RACF RDEFINE command:

```text
RDEFINE JESJOBS JOBCLASS.** +
        UACC(READ) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS JOBCLASS.** +
       UACC(READ) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.6 Ensure that access to JESJOBS JOBNFY resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS JOBNFY.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT JOBNFY.** CLASS(JESJOBS) +
       ACCESS(READ) ID(SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS JOBNFY.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.7 Ensure that access to JESJOBS MODIFY resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS MODIFY.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT MODIFY.** CLASS(JESJOBS) +
       ACCESS(UPDATE) ID(PRODCNTL OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS MODIFY.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.8 Ensure that access to JESJOBS PURGE resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS PURGE.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT PURGE.** CLASS(JESJOBS) +
       ACCESS(ALTER) ID(PRODCNTL OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS PURGE.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.9 Ensure that access to JESJOBS RELEASE resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS RELEASE.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT RELEASE.** CLASS(JESJOBS) +
       ACCESS(UPDATE) ID(PRODCNTL OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS RELEASE.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.10 Ensure that access to JESJOBS REROUTE resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS REROUTE.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT REROUTE.** CLASS(JESJOBS) +
       ACCESS(UPDATE) ID(PRODCNTL OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS REROUTE.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.11 Ensure that access to JESJOBS SPIN resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS SPIN.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT SPIN.** CLASS(JESJOBS) +
       ACCESS(CONTROL) ID(PRODCNTL OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS SPIN.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.12 Ensure that access to JESJOBS SPOOLIO resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS SPOOLIO.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT SPOOLIO.** CLASS(JESJOBS) +
       ACCESS(READ) ID(SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS SPOOLIO.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.13 Ensure that access to JESJOBS START resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS START.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT START.** CLASS(JESJOBS) +
       ACCESS(CONTROL) ID(PRODCNTL OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS START.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.14 Ensure that access to JESJOBS SUBMIT resources is controlled (Manual)

Level: L1

o activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE commands:

```text
RDEFINE JESJOBS SUBMIT.** +
        UACC(READ) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS SUBMIT.** +
       UACC(READ) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.3.15 Ensure that access to JESJOBS RESTART resources is controlled (Manual)

Level: L1

To activate the JESJOBS class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the JESJOBS class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESJOBS)
```

To create a JESJOBS profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESJOBS RESTART.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
PERMIT RESTART.** CLASS(JESJOBS) +
       ACCESS(CONTROL) ID(PRODCNTL OPERATOR SYSPROG)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER command:

```text
RALTER JESJOBS RESTART.** +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(JESJOBS) +
       DELETE ID(<non-compliant>)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.4.1 Ensure that data sets on SPOOL are encrypted (Manual)

Level: L1

To activate a class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
SETROPTS CLASSACT(JESJOBS)
```

To enable generic profile checking for the a class use the RACF SETROPTS command:

```text
SETROPTS GENERIC(FACILITY)
SETROPTS GENERIC(JESJOBS)
```

To RACLIST the a class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a JESJOBS profile use the RACF RDEFINE command:

```text
RDEFINE JESJOBS ENCRYPT.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('DEFAULT KEY LABEL TO USE TO ENCRYPT JES SPOOL DATA SETS') +
        JES( +
             KEYLABEL(DEFAULTKEY)
           )
```

To modify the KEYLABEL settings for a general resource profile use the RACF RALTER
command:

```text
RALTER JESJOBS ENCRYPT.**  +
       JES( +
            KEYLABEL(DEFAULTKEY)
          )
```

To create an FACILITY profile use the RACF RDEFINE, PERMIT, and SETROPTS
commands:

```text
RDEFINE FACILITY JES.ENCRYPT.OWNER +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ALLOW DSKEYLBL= FOR OWNING USER ID')
RDEFINE FACILITY JES.ENCRYPT.SUBMITTER +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ALLOW DSKEYLBL= FOR SUBMITTING USER ID')
PERMIT <profile> CLASS(FACILITY) +
       ACCESS(READ) ID(<compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.5.1 Ensure that access to the data sets used by JES2 is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<jes-dataset>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('JES2 SYSTEM DATA SET')
PERMIT '<jes-dataset>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<jes-dataset>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<jes-dataset>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.5.2 Ensure that RACF is called for data sets opened by JES2 (Manual)

Level: L1

Update the SHEDxx PARMLIB member to remove the NOPASS specification for HASJES20.

## 8.6.1 Ensure that access to JES2 output devices is controlled (Manual)

Level: L1

To activate the WRITER class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(WRITER)
```

To enable generic profile checking for the WRITER class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(WRITER)
```

To modify the UACC, WARN, or AUDIT settings for a general resource profile use the
RACF RALTER and SETROPTS commands:

```text
RALTER WRITER <profile> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.6.2 Ensure that bypass label processing is not set on any JOBCLASS (Manual)

Level: L1

The site will need to follow their standard change management process to correct non-
compliant JES2 initialization statement JOBCLASS entries.

## 8.6.3 Ensure that access to JES2 input sources is controlled (Manual)

Level: L1

Note: If you activate the JESINPUT class and create no profiles for it,
users cannot submit batch jobs.
To activate the JESINPUT class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(JESINPUT)
```

To enable generic profile checking for the JESINPUT class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(JESINPUT)
```

To create a JESINPUT catch-all profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE JESINPUT ** +
        UACC(READ) +
        AUDIT(ALL(READ)) +
        DATA('CATCH-ALL PROFILE')
```

To modify the WARN, or AUDIT settings for a general resource profile use the RACF
RALTER and SETROPTS commands:

```text
RALTER JESINPUT <profile> +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 8.7.1 Ensure that RJE workstations and NJE nodes enforce password protection (Manual)

Level: L1

To activate the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for the FACILITY class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a the profiles use the RACF RDEFINE and SETROPTS commands:

```text
RDEFINE FACILITY NJE.** +
        DATA('ENFORCE USER ID AND PASSWORD PROTECTION FOR NJE NODES') RDEFINE FACILITY RJE.** +
        DATA('ENFORCE USER ID AND PASSWORD PROTECTION FOR RJE WORKSTATIONS') SETROPTS REFRESH FACLIST(FACILITY)
```

## 8.7.2 Ensure that RJE workstations have paired user IDs (Manual)

Level: L1

To create user IDs for "dedicated" RMT\<nnnn\> entries use the RACF ADDGROUP,
ADDUSER, and CONNECT commands:

```text
ADDGROUP RMTGRP +
         OWNER(<group>) +
         SUPGROUP(<group>) +
         DATA('DEFAULT DEDICATED RJE WORKSTATION ID OWNING GROUP') ADDUSER RMT<nnnn> +
        OWNER(RMTGRP) +
        DFLTGRP(RMTGRP) +
        RESTRICTED +
        UAUDIT +
        DATA('DEDICATED RJE WORKSTATION ID')
CONNECT RMT<nnnn> +
        GROUP(RMTGRP) +
        OWNER(RMTGRP)
```

To create a paired profiles in the JESINPUT class use the RACF RDEFINE and PERMIT
commands:

```text
RDEFINE JESINPUT RMT<nnnn> +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('DEDICATED RJE WORKSTATION')
PERMIT JESINPUT RMT<nnnn> +
       ACCESS(READ) ID(RMT<nnnn>)
```

## 8.8.1 Ensure that the SETROPTS JES(BATCHALLRACF) is enabled (Automated)

Level: L1

To modify the JES parameter use the RACF SETROPTS command:

```text
SETROPTS JES(BATCHALLRACF)
```

## 8.8.2 Ensure that the SETROPTS JES(XBMALLRACF) is enabled (Automated)

Level: L1

To modify the JES parameter use the RACF SETROPTS command:

```text
SETROPTS JES(XBMALLRACF)
```

## 9.1 Ensure that access to z/OS UNIX SURROGAT resources is controlled (Automated)

Level: L1

To activate the SURROGAT class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(SURROGAT)
```

To enable generic profile checking for the SURROGAT class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(SURROGAT)
```

To RACLIST the SURROGAT class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(SURROGAT)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER SURROGAT BPX.SRV.<qualifier> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.2 Ensure that access to superuser resources in the UNIXPRIV class is controlled (Automated)

Level: L1

To activate the UNIXPRIV class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(UNIXPRIV)
```

To enable generic profile checking for the UNIXPRIV class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(UNIXPRIV)
```

To RACLIST the UNIXPRIV class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(UNIXPRIV)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER UNIXPRIV SUPERUSER.<qualifiers> +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.3 Ensure that general users are not allowed to change their file ownership (Automated)

Level: L1

To remove a UNIXPRIV profile use the RACF RDELETE command:

```text
RDELETE UNIXPRIV CHOWN.UNRESTRICTED
```

## 9.4 Ensure that RESTRICTED users cannot access UNIX files to which they are not explicitly permitted (Automated)

Level: L1

To activate the UNIXPRIV class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(UNIXPRIV)
```

To enable generic profile checking for the UNIXPRIV class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(UNIXPRIV)
```

To RACLIST the UNIXPRIV class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(UNIXPRIV)
```

To create a UNIXPRIV profile use the RACF RDEFINE command:

```text
RDEFINE UNIXPRIV RESTRICTED.FILESYS.ACCESS +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('PREVENT ACCESS VIA UNIX OTHER FOR RESTRICTED USER IDS') SETROPTS REFRESH RACLIST(UNIXPRIV)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER UNIXPRIV RESTRICTED.FILESYS.ACCESS +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(UNIXPRIV)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.5 Ensure that newly assigned UID and GID are unique values (Automated)

Level: L1

To activate the UNIXPRIV class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(UNIXPRIV)
```

To enable generic profile checking for the UNIXPRIV class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(UNIXPRIV)
```

To RACLIST the UNIXPRIV class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(UNIXPRIV)
```

To create a UNIXPRIV profile use the RACF RDEFINE command:

```text
RDEFINE UNIXPRIV SHARED.IDS +
        DATA('CONTROL THE USE OF SHARED UNIX UID OR GID')
```

## 9.6 Ensure that z/OS UNIX user accounts are defined with compliant values (Automated)

Level: L1

To modify a USER profile use the RACF ALTUSER command:

```text
ALTUSER <profile> +
        OMVS( +
              AUTOUID +
              HOME('</unique/directory>') +
              PROGRAM('/bin/sh') +
            )
```

Notes:
1. AUTOUID is only available if the site has enabled automatic
assignment of unique UNIX identities.
2. The HOME and PROGRAM values are case sensitive.

## 9.7 Ensure that RACF Classes required to secure the z/OS UNIX environment are active (Automated)

Level: L1

To activate the classes use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY SURROGAT UNIXPRIV)
```

## 9.8 Ensure that RACF Classes required to secure the z/OS UNIX environment are RACLISTed (Automated)

Level: L1

To activate the classes use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY SURROGAT UNIXPRIV)
```

## 9.9 Ensure that the user account for the z/OS UNIX kernel is defined with compliant attributes (Automated)

Level: L1

To create a compliant UNIX kernel ID use the RACF ADDGROUP, ADDUSER, and CONNECT
commands:

```text
ADDGROUP OMVSGRP +
         OWNER(<group>) +
         SUPGROUP(<group>) +
         DATA('OMVS KERNEL') +
         OMVS(AUTOGID)
ADDUSER OMVSKERN +
        OWNER(OMVSGRP) +
        DFLTGRP(OMVSGRP) +
        NOPASSWORD +
        DATA('OMVS KERNEL') +
        OMVS( +
              UID(0) SHARED +
              HOME('/') +
              PROGRAM('/bin/sh') +
            )
CONNECT OMVSKERN +
        GROUP(OMVSGRP) +
        OWNER(OMVSGRP)
```

Notes:
1. AUTOGID is only available if the site has enabled automatic
assignment of unique UNIX identities.
2. The HOME and PROGRAM values are case sensitive.

## 9.10 Ensure that z/OS UNIX automount configuration files are configured with compliant values (Automated)

Level: L1

The site will need to follow their standard change process for updating non-compliant
entries.

## 9.11 Ensure that entries in /etc/inetd.conf are active and secure (Automated)

Level: L1

The site will need to follow their standard change process for updating non-compliant
entries.

## 9.12 Ensure that z/OS UNIX OMVS parameters in IEASYSxx are configured (Automated)

Level: L1

The site will need to follow their standard change process for updating non-compliant
entries.

## 9.13 Ensure that z/OS UNIX BPXPRMxx parameters in PARMLIB are configured for security (Automated)

Level: L1

The site will need to follow their standard change process for updating non-compliant
entries.

## 9.14 Ensure that z/OS UNIX permission bits and audit bits are configured to audit sensitive file access (Automated)

Level: L1

To modify the audit flags for a UNIX file use the chaudit command:

```text
chaudit rwx=f /usr/lpp/tcpip/sbin/syslogd
chaudit w=sf,rx+f /etc/syslog.conf
chaudit w=sf,rx+f /etc/hosts
chaudit w=sf,rx+f /etc/protocol
chaudit w=sf,rx+f /etc/resolv.conf
chaudit w=sf,rx+f /etc/services
chaudit w=sf,rx+f /usr/lpp/tcpip/bin
chaudit w=sf,rx+f /usr/lpp/tcpip/sbin
```

To modify the access permissions for a UNIX file use the chmod command:

```text
chmod 740 /usr/lpp/tcpip/sbin/syslogd
chmod 744 /etc/syslog.conf
chmod 744 /etc/hosts
chmod 744 /etc/protocol
chmod 744 /etc/resolv.conf
chmod 740 /etc/services
chmod 755 /usr/lpp/tcpip/bin
chmod 755 /usr/lpp/tcpip/sbin
```

## 9.15 Ensure that access to BPX resources in the FACILITY class is controlled (Automated)

Level: L1

To activate the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for the FACILITY class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To remove a BPX.SAFFASTPATH profile use the RACF RDELETE command:

```text
RDELETE FACILITY BPX.SAFFASTPATH
```

To create catch-all profiles use the RACF RDEFINE command:

```text
RDEFINE FACILITY BPX.** +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('UNIX SYSTEM SERVICES CATCH-ALL PROFILE')
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FACILITY BPX.<qualifiers> +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.16 Ensure that security parameters in /etc/profile are configured (Automated)

Level: L1

The site will follow their standard change management process for updating
/etc/profile to set compliant values.

## 9.17 Ensure that security commands in /etc/rc are safe (Automated)

Level: L1 , L2

The site will follow their standard change management process for updating /etc/rc to
compliant values.

## 9.18 Ensure that the BPXROOT user account is configured with compliant values (Manual)

Level: L1

To create a compliant BPXROOT user ID use the RACF ADDGROUP, ADDUSER, and
CONNECT commands:

```text
ADDUSER BPXROOT +
        OWNER(OMVSGRP) +
        DFLTGRP(OMVSGRP) +
        NOPASSWORD +
        DATA('USER IS DEFINED AS SUPERUSER IN BPXPRMXX') +
        OMVS( +
              UID(0) SHARED +
              HOME('/') +
              PROGRAM('/bin/sh') +
            )
CONNECT OMVSKERN +
        GROUP(OMVSGRP) +
        OWNER(OMVSGRP)
```

Note: The HOME and PROGRAM values are case sensitive.
To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT BPX.DAEMON CLASS(FACILITY) +
       DELETE ID(BPXROOT)
SETROPTS RACFLIST GENERIC(FACILITY)
```

## 9.19 Ensure that each RACF group for UNIX is defined with a unique GID (Automated)

Level: L1

To modify the GID value of a RACF group use the ALTGROUP command:

```text
ALTGROUP <group-id> OMVS(AUTOGID)
```

Note: AUTOGID is only available if the site has enabled automatic
assignment of unique UNIX identities.

## 9.20 Ensure that access to data sets used as step libraries in /etc/steplib is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<steplib-dataset>' GENERIC +
      UACC(NONE) +
      AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
      DATA('CAN BE USED AS STEPLIB LIBRARY FOR SETUID PROGRAMS')
PERMIT '<steplib-dataset>' GENERIC +
       ACCESS(READ) ID(*)
PERMIT '<steplib-dataset>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<steplib-dataset>' GENERIC +
       UACC(NONE) +
       AUDIT(SUCCESS(UPDATE),FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<steplib-dataset>' GENERIC +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.21 Ensure that ability to switch into superuser mode is controlled (Automated)

Level: L1

To activate the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for the FACILITY class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a fully-qualified profile use the RACF RDEFINE command:

```text
RDEFINE FACILITY BPX.SUPERUSER +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('PERMISSION TO USE THE SU COMMAND TO OBTAIN SUPERUSER AUTHORITY')
PERMIT BPX.SUPERUSER CLASS(FACILITY) +
       ACCESS(READ) ID(SYSPROG)
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FACILITY BPX.SUPERUSER +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.22 Ensure acccess to zFS data sets is controlled (Automated)

Level: L1

To create a DATASET profile use the RACF ADDSD and PERMIT commands:

```text
ADDSD '<zfs-dataset>' GENERIC +
      UACC(NONE) +
      AUDIT(FAILURES(READ)) +
      DATA('UNIX FILE SYSTEM')
PERMIT '<zfs-dataset>' GENERIC +
       ACCESS(ALTER) ID(SYSPROG)
SETROPTS REFRESH GENERIC(DATASET)
```

To modify the UACC, WARN, or AUDIT settings for a DATASET profile use the RACF
ALTDSD command:

```text
ALTDSD '<zfs-dataset>' GENERIC +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT '<zfs-dataset>' GENERIC +
       DELETE ID(*)
SETROPTS REFRESH GENERIC(DATASET)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.23 Ensure USS Telnet server is not active (Automated)

Level: L1

The site will have to follow their standard change management procedure for disabling
non-compliant z/OS UNIX deamons.

## 9.24 Ensure rlogin is not active (Manual)

Level: L1

The site will have to follow their standard change management procedure for disabling
non-compliant z/OS UNIX deamons.

## 9.25 Ensure that the FSSEC resource class is enabled (Manual)

Level: L1

To activate the FSSEC class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FSSEC)
```

Note: Activating the FSSEC class enables the use of ACLs in
authorization checking.
To enforce logging in the FSSEC class use the RACF SETROPTS command:

```text
SETROPTS LOGOPTIONS(ALWAYS(FSSEC))
```

## 9.26 Ensure that programs cannot execute from the /tmp directory (Automated)

Level: L1

To activate the FSEXEC class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FSEXEC)
```

To RACLIST the FSEXEC class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FSEXEC)
```

To create catch-all profiles use the RACF RDEFINE command:

```text
RDEFINE FSEXEC /tmp +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('CONTROL EXECUTE FROM UNIX TMP DIRECTORY')
SETROPTS REFRESH RACLIST(FSEXEC)
```

Note: Profile names in the FSEXEC class are case sensitive.
To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FSEXEC /tmp +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FSEXEC)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.27 Ensure that data sets containing user file systems do not have the user ID as the high-level qualifier (Manual)

Level: L1

Establish a plan by which to replace these file systems. Modify your provisioning steps
(for example, your automount policy) to discontinue the user ID-based naming
convention in the high-level qualifier.

## 9.28 Ensure that daemons are running with z/OS UNIX level security (Automated)

Level: L1

To activate the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for the FACILITY class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a BPX.DAEMON profile use the RACF RDEFINE command:

```text
RDEFINE FACILITY BPX.DAEMON +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ACCESS TO UNIX DAEMON SYSTEM CALLS')
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FACILITY BPX.DAEMON +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT BPX.DAEMON CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.29 Ensure that servers are running with z/OS UNIX level security (Automated)

Level: L1

To activate the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FACILITY)
```

To enable generic profile checking for the FACILITY class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FACILITY)
```

To RACLIST the FACILITY class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FACILITY)
```

To create a BPX.SERVER profile use the RACF RDEFINE command:

```text
RDEFINE FACILITY BPX.SERVER +
        UACC(NONE) +
        AUDIT(FAILURES(READ)) +
        DATA('ACCESS TO UNIX SERVER SYSTEM CALLS')
SETROPTS REFRESH RACLIST(FACILITY)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FACILITY BPX.SERVER +
       UACC(NONE) +
       AUDIT(FAILURES(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT BPX.SERVER CLASS(FACILITY) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FACILITY)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.30 Ensure that access to file systems containing critical data is controlled (Manual)

Level: L1 , L2

To activate the FSACCES class use the RACF SETROPTS command:

```text
SETROPTS CLASSACT(FSACCES)
```

To enable generic profile checking for the FSACCES class use the RACF SETROPTS
command:

```text
SETROPTS GENERIC(FSACCES)
```

To RACLIST the FSACCES class use the RACF SETROPTS command:

```text
SETROPTS RACLIST(FSACCES)
```

To create an FSACCES profile use the RACF RDEFINE and PERMIT commands:

```text
RDEFINE FSACCES <dataset-mask> +
        UACC(NONE) +
        AUDIT(ALL(READ)) +
        DATA('CROSS A MOUNT POINT INTO ZFS FILE SYSTEM')
PERMIT <dataset-mask> CLASS(FSACCES) +
       ACCESS(READ) ID(<compliant>)
```

To modify the UACC, WARN, or AUDIT settings for a profile use the RACF RALTER
command:

```text
RALTER FSACCES <profile> +
       UACC(NONE) +
       AUDIT(ALL(READ)) +
       NOWARNING
SETROPTS REFRESH RACLIST(FSACCES)
```

To remove a non-compliant access list entries use the RACF PERMIT command:

```text
PERMIT <profile> CLASS(FSACCES) +
       DELETE ID(<non-compliant>)
SETROPTS REFRESH RACLIST(FSACCES)
```

To remove a non-compliant GAC entry you need to use both RACF RALTER and
SETROPTS commands:

```text
RALTER GLOBAL <class> DELMEM(<entry>)
SETROPTS REFRESH GLOBAL(<class>)
```

Note: Access gained via global access checking is not logged, so caution
must be used when making changes to GAC entries.
To disable GAC for a class you will need to use both RACF RDELETE to remove the
associated GLOBAL profile and RACF SETROPTS to fully disable GAC for the class:

```text
RDELETE GLOBAL <class>
SETROPTS REFRESH GLOBAL(<class>)
SETROPTS NOGLOBAL(<class>)
```

## 9.31 Ensure that file systems are mounted Read Only wherever possible (Manual)

Level: L1 , L2

For each Read/Write-mounted file system in which you don’t expect data to change,
plan to remount it in Read Only mode as application availability allows, and update the
BPXPRMxx member of SYS1.PARMLIB to make the change effective at the next IPL.

## 9.32 Ensure that file systems are mounted with set-id files disabled wherever possible (Manual)

Level: L1

The shell find command can be used to search for occurrences of set-user-ID and
set-group-ID files starting at the path name specified. For example, to see if any set-
id files exist in the file system mounted on the /usr/lpp/appx directory:

```text
find /usr/lpp/appx -type f \( -perm -4000 -o -perm -2000 \)
```

Note: The spaces within the parentheses are significant.
For each file system in which you don't expect set-id files to exist, plan to remount it with
the NOSETUID option as application availability allows, and update the BPXPRMxx
member of SYS1.PARMLIB to make the change effective at the next IPL.

## 9.33 Ensure that no file systems are mounted with security disabled (Automated)

Level: L1

For each file system mounted with the NOSECURITY option, plan to remount it without
the NOSECURITY option as application availability allows and update the BPXPRMxx
member of SYS1.PARMLIB to make the change effective at the next IPL.
