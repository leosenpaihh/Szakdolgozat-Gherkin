# Cluster: 195
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-78_TOCSettings-ExtraContent.html
Feature: TOC Settings Extra Content

Scenario: Verify TOC behavior after adding new paragraphs with Heading styles
Given the TOC has been created in MS Word
And new paragraphs are applied with Heading styles
When I download the sample file locally
And I start AOO and open the sample file
Then the sample file should be opened successfully
And the TOC in the first page should match the TOC in MS Word 2003
When I save the file as DOC format
Then the file should be saved successfully
When I close the saved DOC file
And I reopen and verify the TOC in AOO for the saved DOC file
Then the result should match the original file
When I reopen the saved DOC file in MS Word 2003
Then the TOC should display correctly and match the original document
When I open the original sample file in AOO Writer
And I save it as ODT format
And I close and reopen the new ODT file in AOO
Then the TOC in AOO should match the TOC in MS Word 2003

# Source: AOOTest-80_TOCSettings-DeleteContent.html
Feature: TOC Settings Delete Content

Background:
Given I have downloaded the sample file locally

Scenario: Verify TOC behavior after content deletion or heading style removal
Given I start AOO and open the sample file
Then the sample file should be opened successfully
And the TOC in AOO should match the TOC in MS Word 2003
When I save the file as DOC format
Then the file should be saved successfully
When I close the new saved DOC file
And I reopen the new saved DOC file in AOO
Then the TOC should be the same as in the original document
And I reopen the new saved DOC file in MS Word 2003
Then the TOC should display correctly, matching the original doc file in MS Word 2003
When I open the original sample file in AOO writer
Then the sample file should be opened successfully
When I save the file as ODT format
And I close and reopen the new saved ODT file in AOO
Then the TOC in AOO should be the same as in the MS Word 2003 file

