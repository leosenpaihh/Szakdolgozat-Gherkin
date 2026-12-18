# Csoport: 195
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html

Feature: Table of Contents (TOC) compatibility and integrity

Background:
Given the user has downloaded the sample file locally

Scenario Outline: Verify TOC consistency after document modifications
Given a sample file with an existing TOC
When the user performs "<ModificationType>" in MS Word 2003
And the user opens the file in AOO
Then the TOC in AOO matches the TOC in MS Word 2003
When the user saves the file as "<Format>"
And the user reopens the "<Format>" file in AOO
Then the TOC matches the original MS Word 2003 TOC
When the user reopens the "<Format>" file in MS Word 2003
Then the TOC is displayed correctly

Examples:
| ModificationType | Format |
| Added Heading styles | DOC |
| Deleted or unapplied Heading styles | DOC |
| Added Heading styles | ODT |
| Deleted or unapplied Heading styles | ODT |
