# Csoport: 81
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html

Feature: Spreadsheet number format and chart title formatting

  Scenario: Apply and use native character number format codes in a spreadsheet
    Given a new spreadsheet is created
    When a decimal is entered into one cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the Category should be General by default and the Format code field should be disabled
    When the category is changed
    Then a default format in the format list should be selected and the related format code should display in the Format code field
    When a customized number format code using native characters is entered into the Format code field
    Then the customized format code should be entered and the preview should update properly
    When the customized format code is not duplicated with any pre-defined one and the Add button is clicked
    Then the new format should be added into the format list of the related category
    When the OK button is clicked
    Then the new format should be properly applied
    When the process of entering a decimal, selecting the cell, applying a customized format via the dialog is repeated several times
    Then each customized format should be properly applied
    When undo is performed several times and then redo several times
    Then undo and redo should perform properly and customized format codes should not be removed when performing undo
    When the file is saved and closed
    And the file is reopened
    Then the file should be saved properly

  Scenario Outline: Apply font effects to a chart title
    Given a new text document is created
    And a chart of any type is created in the document
    When the Titles dialog is opened via Insert - Titles
    Then the Titles dialog should show up correctly
    When "This case" is entered in the Y axis input field and OK is pressed
    Then the Titles dialog should close correctly
    When the new title is picked up and right-clicked
    Then the context menu should show up correctly
    When Format Title is chosen
    Then the Y Axis Title dialog should show up correctly
    When the Font Effects tab is switched to
    And "<font_color>" is selected in the Font Color color picker
    And "<overlining>" is selected in the Overlining list box
    Then the Overline Color color picker should be enabled
    When "<overline_color>" is selected in the Overline Color color picker
    And "<strike_through>" is selected in the Strike through list box
    And "<underlining>" is selected in the Underlining list box
    Then the Underline color color picker should be enabled
    When "<underline_color>" is selected in the Underline color color picker
    And the Reset button is pressed
    Then all the modifications should be disabled
    When the font effect selections are repeated
    And the OK button is pressed
    Then the Y Axis Title dialog should close correctly
    When Format Selection is chosen via Format - Format Selection
    Then the Y Axis Title dialog should show up correctly
    When the Cancel button is pressed
    Then the Y Axis Title dialog should close correctly

    Examples:
      | font_color     | overlining | overline_color | strike_through | underlining | underline_color |
      | Yellow Green 3 | Dash       | Pink 3         | Bold           | Long Dash   | Purple          |
