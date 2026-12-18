# Csoport: 5
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: Verify Table of Contents (TOC) compatibility between AOO and MS Word 2003

Background:
Given the user has downloaded the required sample files locally

Scenario Outline: Verify TOC consistency for different marking methods
Given the user opens the sample file "<file_type>" in AOO Writer
Then the TOC in AOO should match the TOC in MS Word 2003
When the user saves the document as "DOC" format
And the user closes and reopens the saved "DOC" file in AOO
Then the TOC should be the same as the original
And the user verifies the "DOC" file in MS Word 2003 displays the TOC correctly
When the user opens the original sample file in AOO
And the user saves the document as "ODT" format
And the user closes and reopens the saved "ODT" file in AOO
Then the TOC in AOO should match the TOC in MS Word 2003

Examples:
| file_type |
| TC Field entry |
| Custom TOC style |
| Outline-level formatting |
| Custom heading styles |
| Built-in heading styles |
