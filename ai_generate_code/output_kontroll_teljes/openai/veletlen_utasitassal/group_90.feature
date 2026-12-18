# Csoport: 90
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-620_AutoText_-_Add_path.html
# Teszt: AOOTest-1870_Comments_font_style.html

Feature: Auto Text and Comments Font Style

  Background:
    Given I have an account to access the required documents

  Scenario Outline: Testing Auto Text functionality
    Given I create a new text document
    When I select menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When I click the Path button
    Then the Select Paths dialog pops up
    When I click the Add button, select a path named "<path_name>", and confirm
    Then the path "<path_name>" is added to the list
    When I reopen the Select Paths dialog
    Then the path "<path_name>" exists in the list
    When I click the Add button, add another path named "<another_path_name>"
    Then the path "<another_path_name>" is added to the list
    When I click the Cancel button
    Then the Select Paths dialog is closed
    When I reopen the Select Paths dialog
    Then the path "<another_path_name>" is not in the list
    And I add other paths successfully
    When I click the Categories button on the Auto Text dialog and the combo box Path
    Then all paths which are in the Path dialog are in the list

  Examples:
    | path_name | another_path_name |
    | path1     | path2             |


  Scenario: Checking font style support in comments
    Given I open the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    When I check the font style of text in the comments in both applications
    Then the display in AOO is the same as in MS Word
