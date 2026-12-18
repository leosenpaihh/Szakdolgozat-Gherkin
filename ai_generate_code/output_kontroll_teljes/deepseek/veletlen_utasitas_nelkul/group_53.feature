# Csoport: 53
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html

Feature: Animation Emphasis Basic Red Color Teeter Effect

  Scenario: Check OOXML MS PowerPoint support with Red Color Teeter Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5, and see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Create Table with Column Header in Section

  Scenario: Create a table with column header in a section
    Given I create a new Text Document and then a new Section in it
    When I select menu Table -> Insert -> Table
    Then the 'Create Table' dialog pops up
    When I check the 'Column Header' check box
    And I change Columns and Rows to 5
    Then the change is successful
    When I check on 'Repeats at the top of each page'
    And I change 'The first (n) rows' to 2
    Then the change is successful
    When I click the OK button
    Then the 'Create Table' dialog is closed and the table is created in the section successfully
    When I input some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When I undo and redo some times
    Then undo and redo work correctly
