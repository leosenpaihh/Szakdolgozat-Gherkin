# Csoport: 5
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: Table of Contents Compatibility Testing

Background:
Given the user has downloaded the required sample files locally

Scenario: TC Field TOC Verification
Given I start AOO and open the sample file
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When I save the file as a DOC format
Then the file is saved successfully
When I close the new DOC file and repeat the verification steps in AOO
Then the result is the same as the original steps
When I reopen the new DOC file in MS Word 2003
Then the TOC displays correctly as in the original doc file
When I open the original sample file in AOO writer
Then the sample file is opened successfully
When I save it as ODT format, close, and reopen in AOO
Then the TOC in AOO is the same as that in MS Word 2003

Scenario: Custom TOC Style Verification
Given I start AOO and open the sample file
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When I save the file as a DOC format
Then the file is saved successfully
When I close the new DOC file and repeat the verification steps in AOO
Then the result is the same as the original steps
When I reopen the new DOC file in MS Word 2003
Then the TOC displays correctly as in the original doc file
When I open the original sample file in AOO writer
Then the sample file is opened successfully
When I save it as ODT format, close, and reopen in AOO
Then the TOC in AOO is the same as that in MS Word 2003
And I repeat the above steps for all sample files

Scenario: Outline-level Formatting TOC Verification
Given I start AOO and open the sample file
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When I save the file as a DOC format
Then the file is saved successfully
When I close the new DOC file and repeat the verification steps in AOO
Then the result is the same as the original steps
When I reopen the new DOC file in MS Word 2003
Then the TOC displays correctly as in the original doc file
When I open the original sample file in AOO writer
Then the sample file is opened successfully
When I save it as ODT format, close, and reopen in AOO
Then the TOC in AOO is the same as that in MS Word 2003

Scenario: Heading Styles TOC Verification
Given I start AOO and open the sample file
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When I save the file as a DOC format
Then the file is saved successfully
When I close the new DOC file and repeat the verification steps in AOO
Then the result is the same as the original steps
When I reopen the new DOC file in MS Word 2003
Then the TOC displays correctly as in the original doc file
When I open the original sample file in AOO writer
Then the sample file is opened successfully
When I save it as ODT format, close, and reopen in AOO
Then the TOC in AOO is the same as that in MS Word 2003
And I repeat the above steps for other attached sample files
