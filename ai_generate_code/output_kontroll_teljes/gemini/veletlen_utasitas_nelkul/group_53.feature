# Csoport: 53
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html

Feature: OOXML PowerPoint Animation and Table creation features

  Scenario: Check OOXML MS PowerPoint support with Red Color Teeter Basic Emphasis Animation Effect
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from the SVN repository
    When I open the document in AOO Impress
    Then it should open successfully
    And playing the presentation should display the same Teeter animation effect as in MS PowerPoint 2007

  Scenario: Create a table with column headers in a document section
    Given a new text document is created
    And a new section is added in the document
    When I select the menu Table then Insert then Table
    And I check the Column Header check box
    And I set the columns to 5 and rows to 5
    And I check the Repeats at the top of each page check box
    And I set the first rows to 2
    And I click the OK button
    Then the table should be created in the section successfully
    When I input a string in the first two rows
    Then the string style should be Bold and the alignment should be Center
    When I perform Undo and Redo operations
    Then the operations should execute correctly
