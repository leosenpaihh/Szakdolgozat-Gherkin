# Csoport: 33
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-1780_Column_Break.html

Feature: Table Content Vertical Alignment and Column Break 

  Background: 
    Given an apache.org account to access required sample documents

  Scenario Outline: Verify table content vertical alignment
    When I open AOO
    And I create a new text document
    Then the document should be created successfully
    And I insert a table and set table content vertical alignment as <alignment>
    Then the setting should be <setting1>
    And I repeat the previous step for 2 times, setting table content vertical alignment as <alignment2>
    Then the setting should be <setting2>
    And I save to <format1>, close and reopen to check the table vertical alignment
    Then it should be <result1>
    And I save to <format2>, close and reopen to check the table vertical alignment
    Then it should be <result2>
    And I close AOO
    Then it should be closed successfully

  Examples: 
    | alignment | setting1       | alignment2 | setting2         | format1 | result1                   | format2 | result2                   |
    | bottom    | setting successfully | center     | setting successfully | odt     | same with step 2 & 3      | doc     | same with step 2 & 3      |

  Scenario: Check OOXML support with Column Break
    Given I have an apache.org account to get the sample document
    When I open the sample document "FFCMS2007FFCSW_Break_ColumnBreak0000.docx" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it can be opened successfully
    And I check the column in MS Word and AOO
    Then it displays the same between MS Word and AOO Writer
