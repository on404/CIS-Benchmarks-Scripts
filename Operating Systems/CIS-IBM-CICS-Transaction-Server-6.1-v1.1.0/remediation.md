# Remediation steps - CIS IBM CICS Transaction Server 6.1 Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure that RACF changes are accepted immediately (Manual)

Level: L1

1. Set RACFSYNC=YES
2. Restart CICS

## 1.2.1 Ensure that only authorized users can run transactions (Manual)

Level: L1

Categorize the transactions on the system according to who should have access to
them. Define profiles for these transactions either generically or in groups in the classes
TCICSTRN or GCICSTRN (or the class names used if the default classes aren’t used).
Give READ access to the appropriate groups for these profiles. An example of this is as
follows

```text
RDEFINE GCICSTRN memname OWNER(admin) AUDIT(ALL(READ)) UACC(NONE)
RALTER  GCICSTRN memname ADDMEM(tran1 tran2 tran3)
PERMIT memname CLASS(GICICSTRN) ID(group) ACCESS(READ)
SETROPTS RACLIST(TCICSTRN) REFRESH
```

1. Set XTRAN=YES or name.
2. Restart CICS

## 1.2.2 Ensure that only authorized users can access resources (Manual)

Level: L1

Categorize the resources on the system according to who should have access to them.
In the following the file classes will be used as an example Define profiles for these
resources either generically or in groups in the classes FCICSFCT or HCICSFCT (or
the class names used if the default classes aren’t used).
• Give READ or UPDATE access to the appropriate groups for these profiles.
An example of this is as follows

```text
RDEFINE HCICSFCT memname OWNER(admin) AUDIT(ALL(READ)) UACC(NONE)
RALTER  HCICSFCT memname ADDMEM(file1 file2 file3)
PERMIT memname CLASS(HCICSFCT) ID(group) ACCESS(READ)
SETROPTS RACLIST(FCICSFCT) REFRESH
```

• Set XFCT=YES or name
• Change any transaction definitions with RESSEC(NO) to RESSEC(YES)
• Restart CICS

## 1.3.1 Ensure that SIT parameter SEC=YES is set in all regions (Manual)

Level: L1

• Set SEC=YES
• Restart CICS

## 1.4.1 Ensure that only authorized users can issue SPI commands (Manual)

Level: L1

Categorize the SPI commands on the system according to who should have access to
them, and what level of access should be given, for example READ or UPDATE.
Define profiles for these commands either generically or in groups in the classes
CCICSCMD or VCICSCMD (or the class names used if the default classes aren’t used).
Give the required level of access to the appropriate groups for these profiles. An
example of this is as follows:

```text
RDEFINE VCICSCMD memname OWNER(admin) AUDIT(ALL(READ)) UACC(NONE)
RALTER  VCICSCMD memname ADDMEM(cmd1 cmd2 cmd3)
PERMIT memname CLASS(VCICSCMD) ID(group) ACCESS(READ)
SETROPTS RACLIST(CCICSCMD) REFRESH
```

• Change any transactions definitions which specify CMDSEC(NO) to
CMDSEC(YES)
• Set XCMD=YES or name
• Restart CICS

## 1.4.2 Ensure that a user requires authorization to start work under a different userid (Manual)

Level: L1

Define surrogate profiles as follows:

```text
RDEFINE SURROGAT *.DFHSTART OWNER(admin) UACC(NONE)
RDEFINE SURROGAT *.DFHINSTL OWNER(admin) UACC(NONE)
RDEFINE SURROGAT *.DFHEXCI OWNER(admin) UACC(NONE)
RDEFINE SURROGAT *.DFHQUERY OWNER(admin) UACC(NONE)
SETROPTS RACLIST(SURROGAT) REFRESH
```

Investigate if surrogate security is needed anywhere if so you will need to define specific
profiles similar to the following.
• Give READ access to the appropriate groups for these profiles.
The following is an example of this:

```text
RDEFINE SURROGAT executionUserid.DFHSTART OWNER(admin) UACC(NONE)
PERMIT executionUserid.DFHSTART CLASS(SURROGAT) ID(group) ACCESS(READ) SETROPTS RACLIST(SURROGAT) REFRESH
```

• Set XUSER=YES
• Restart CICS

## 2.1.1 Ensure that passwords are redacted in line traces (Manual)

Level: L1

Setting this value to SHOW can reveal passwords and similar sensitive information to
someone investigating diagnostic.

## 3.1.1 Ensure that no unencrypted IP connections use BASICAUTH (Manual)

Level: L1

Either
Configure all TCPIPSERVICE definitions with AUTHENTICATE(BASIC) to have
SSL(YES)
Or
Create policy definitions in AT-TLS so that all TCPIPSERVICE definitions with
AUTHENTICATE(BASIC) use TLS
Restart CICS
