# Csoport: 52
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Cell Properties - Numbers
  Background:
    Given a new spreadsheet is created

  Scenario Outline: Apply and modify number cell properties for <category>
    Given a <value> is input into one cell and the cell is selected
    When the Format Cells dialog is opened and the Numbers tab is active
    Then the category should be General as default
    When the category is changed to <category>
    Then the category is changed, the default <category> format is selected, and the preview updates properly
    When the OK button is clicked
    Then the default <category> format should be applied properly
    When steps 3 to 5 are repeated several times with other options selected in the Format list
    Then the specific <category> format should be applied properly
    When a <value> is input into another cell and steps 3 to 5 are repeated
    Then the specific <category> format should be applied properly
    When both cells are selected
    And the Format Cells dialog is opened and the Numbers tab is active
    Then the category should be General once the <category> formats of the two cells are different
    When the category is changed to <category> with a specific format specified and the OK button is clicked
    Then the specific <category> format should be applied to the selected cells
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed and then reopened
    Then the file should be saved properly

    Examples:
      | category | value   |
      | Date     | number  |
      | Language | decimal |
      | Percent  | decimal |

  Scenario Outline: Language list updates available formats
    Given a decimal is input into one cell and the cell is selected
    When the Format Cells dialog is opened and the Numbers tab is active
    Then the category should be General by default
    When the category is changed
    Then the Language list is enabled and the default format is selected
    When an option is selected from the Language list
    Then the language is changed, available formats in the format list update, and the default format is selected
    When an option is selected from the format list
    Then the specific format is selected and the preview updates properly
    When steps 5 and 6 are repeated several times
    Then the format selection and preview update properly
    When steps 4 to 7 are repeated several times
    Then the format selection and preview update properly
    When the OK button is clicked
    Then the specific format should be applied properly
    When steps 2 to 9 are repeated several times
    Then the specific format should be applied properly
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed and then reopened
    Then the file should be saved properly

    Examples:
      | option |
      | sample |
