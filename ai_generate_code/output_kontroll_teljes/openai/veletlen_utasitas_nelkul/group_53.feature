# Csoport: 53
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html

Feature: AOO Test Cases

  Background:
    Given I have an Apache.org account to access sample documents

  Scenario: Check OOXML(MS PowerPoint) support with Red Color Teeter Basic Emphasis Animation Effect
    When I open the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from svn in MS PowerPoint 2007
    And I play it using the main menu or by pressing F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or pressing F5
    Then it should display the same animation between MS PowerPoint and AOO Impress

  Scenario: Create Table with Column Header in Section
    When I create a new Text Document
    And I create a new Section in it
    And I select menu Table -> Insert -> Table...
    Then the 'Create Table' dialog should pop up
    When I check the 'Column Header' checkbox
    And I change Columns and Rows to '5'
    Then it should change successfully
    When I check 'Repeats at the top of each page'
    And I change 'The first (n) rows' to 2
    Then it should change successfully
    When I click the OK button
    Then the 'Create Table' dialog should close and the table should be created in the section successfully
    When I input some string in the first two rows
    Then the string's style should be 'Bold' and the alignment should be 'Center'
    When I undo/redo some times
    Then it should undo/redo correctly
