# Csoport: 47
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Document management and data manipulation features

  Scenario: Sort data in document
    Given I launch the application
    And I create a SC document with data
    When I click Data then Sort in the main menu
    And I select <first_item> in Sort by list as <first_order>
    Then the data is sorted by <first_item> <first_order>
    And I undo and redo several times
    And I save and close the document
    When I re-open the document and select the data
    And I click Data then Sort
    And I select <second_item> in Sort by list as <second_order>
    Then the data is sorted by <second_item> <second_order>

    Examples:
      | first_item | first_order | second_item | second_order |
      | Item1      | Ascending   | Item2       | Descending   |

  Scenario: Save AutoText as DOC
    Given I create a Text Document
    When I open the Auto Text dialog
    And I select an AutoText entry and click Edit
    And I modify the auto text with shapes or graphics
    And I save the document as a new file
    Then the file is saved successfully

  Scenario: Navigate between user variable input fields
    Given I start AOO Writer
    And I create two variable input fields
    When I press TAB
    Then the focus moves to the next input field and the content is selected
    When I press SHIFT-TAB
    Then the focus moves to the previous input field and the content is selected
    When I press CTRL-TAB
    Then a TAB character is inserted inside the input field
