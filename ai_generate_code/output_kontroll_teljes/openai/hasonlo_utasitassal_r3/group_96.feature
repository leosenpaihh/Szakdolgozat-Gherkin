# Csoport: 96
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: Check OOXML (MS Word) support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario Outline: Check comments and display consistency in AOO
    When I open the sample document "<document>" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments in step 1 and step 2 to see that the display in step 2 is the same as the display in step 1
    Then it displays the same between MS Word and AOO Writer

  Examples:
    | document                                               |
    | FFCMS2007FFCSW_Comment_fortable0000.docx             |
    | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx   |
    | FFCMS2007FFCSW_Comment_paragraphalignment0001.docx   |

  Scenario Outline: Check column break support in AOO
    When I open the sample document "<document>" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the column in step 1 and step 2 to see that the display in step 2 is the same as the display in step 1
    Then it displays the same between MS Word and AOO Writer

  Examples:
    | document                                         |
    | FFCMS2007FFCSW_Break_ColumnBreak0000.docx      |

  Scenario Outline: Check section break support in AOO
    When I open the sample document "<document>" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the section in step 1 and step 2 to see that the display in step 2 is the same as the display in step 1
    Then it displays the same between MS Word and AOO Writer

  Examples:
    | document                                         |
    | FFCMS2007FFCSW_Break_SectionBreak0000.docx      | 

  Scenario Outline: Check comments with hyperlinks in AOO
    When I open the sample document "<document>" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments for hyperlink in step 1 and step 2 to see that the display in step 2 is the same as the display in step 1
    Then it displays the same between MS Word and AOO Writer

  Examples:
    | document                                         |
    | FFCMS2007FFCSW_Comment_hyperlink0000.docx       |
