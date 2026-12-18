# Csoport: 96
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML (MS Word) support in AOO

  Background: 
    Given the user has an apache.org account to get sample documents

  Scenario: Check OOXML (MS Word) support with feature Comments (hyperlink) in AOO
    When the user opens the sample document from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/" in MS Word 2007
    Then it can be opened successfully
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the comments for hyperlink in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML (MS Word) support with feature Comments (table) in AOO
    When the user opens the sample document "FFCMS2007FFCSW_Comment_fortable0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/" in MS Word 2007
    Then it can be opened successfully
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the comments for table in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML (MS Word) support with feature Column break in AOO
    When the user opens the sample document "FFCMS2007FFCSW_Break_ColumnBreak0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break" in MS Word 2007
    Then it can be opened successfully
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the column in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML (MS Word) support with feature Section break in AOO
    When the user opens the sample documents from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break" in MS Word 2007
    Then it can be opened successfully
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the section in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML (MS Word) support with feature Comments (paragraph_alignment) in AOO
    When the user opens the sample documents "FFCMS2007FFCSW_Comment_paragraphalignment0000.docx" and "FFCMS2007FFCSW_Comment_paragraphalignment0001.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/" in MS Word 2007
    Then it can be opened successfully
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the paragraph alignment in comments in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer
