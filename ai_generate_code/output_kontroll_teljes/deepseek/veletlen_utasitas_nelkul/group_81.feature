# Csoport: 81
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html

Feature: Format text cell properties and chart title font effects

Scenario: Apply and modify number format codes using native characters in a spreadsheet
  Given a new spreadsheet is created
  And a decimal is entered into one cell and the cell is selected
  When the Format Cells dialog is opened and the Numbers tab is activated
  Then the category should be General as default and the Format code field should be disabled
  When the category is changed
  Then the category is changed and the default format in the format list is selected
  And the related format code displays in the Format code field
  When a format code using native characters is entered into the Format code field
  Then the customized format code is entered and the preview updates properly
  When the customized format code is not duplicated with any pre-defined one and the Add button is clicked
  Then the new format is added into the format list of the related category
  When the OK button is clicked
  Then the new format is properly applied
  When steps 2 to 7 are repeated several times
  Then the same results occur
  When a decimal is entered into one cell and the cell is selected
  And a customized format is applied via the dialog
  Then the specific format is properly applied
  When steps 9 and 10 are repeated several times
  Then the same results occur
  When undo is performed several times and redo is performed several times
  Then undo and redo perform properly and customized format codes are not removed when undo is performed
  When the file is saved and closed
  And the file is opened
  Then the file is saved properly

Scenario: Format chart title font effects in a text document
  Given a new text document is created
  And a chart of any type is created in the document
  When the Titles dialog is opened via Main Menu Insert Titles
  Then the Titles dialog shows up correctly
  When "This case" is entered in the Y axis input field
  And the OK button is pressed
  Then the dialog closes correctly
  When the new created title is picked up and right-clicked
  Then the context menu shows up correctly
  When Format Title is chosen
  Then the Y Axis Title dialog shows up correctly
  When the Font Effects tab page is switched to
  And Yellow Green 3 is selected in the Font Color color picker
  And Dash is selected in the Overlining list box
  Then the Overline color color picker should be enabled
  When Pink 3 is selected in the Overline Color color picker
  And Bold is selected in the Strike through list box
  And Long Dash is selected in the Underlining list box
  Then the Underline color color picker should be enabled
  When Purple is selected in the Underline color color picker
  And the Reset button is pressed
  Then all modifications from the previous formatting steps are disabled
  When the formatting steps are repeated
  And the OK button is pressed
  Then the Y Axis Title dialog closes correctly
  When Format Selection is chosen via Main Menu Format Format Selection
  Then the Y Axis Title dialog should show up correctly
  When the Cancel button is pressed
  Then the Y Axis Title dialog closes correctly
