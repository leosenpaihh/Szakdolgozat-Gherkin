# Csoport: 96
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML MS Word compatibility in AOO

Background:
Given I have an apache.org account to access sample documents

Scenario Outline: Check OOXML MS Word feature support in AOO
Given I have downloaded the sample document from <url>
When I open the document in MS Word 2007
And I open the same document in AOO
Then the document should open successfully
And the <feature> display in AOO should be the same as in MS Word 2007

Examples:
| feature | url |
| Comments (hyperlink) | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ |
| Comments (table) | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ |
| Column break | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break |
| Section break | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break |
| Comments (paragraph_alignment) | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ |
