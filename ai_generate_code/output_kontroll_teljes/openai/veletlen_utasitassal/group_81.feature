# Csoport: 81
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html

Feature: Number Format Codes and Chart Title Formatting

  Background:
    Given a new spreadsheet is created
  
  Scenario Outline: Apply and modify number format codes
    When <action>
    Then <expected_result>

    Examples:
      | action                                                          | expected_result                                           |
      | Enter a decimal into one cell, then select the cell.          |                                                         |
      | Enter 'Format Cells' dialog and active Numbers tab.            | Category should be General as default, and Format code field is disabled. |
      | Change category.                                               | Category is changed, default format in format list is selected, and related format code displays in Format code field. |
      | Enter your format code (display number using native characters), into Format code field. | Customized format code is entered, and preview in preview field should update properly. |
      | Make sure the customized format code is not duplicated with any pre-defined one, and click Add button. | New format is added into format list of related category. |
      | Click OK button.                                              | New format should be properly applied.                   |
      | Repeat steps 2 to 7 several times.                           | Ditto.                                                  |
      | Apply a customized format via dialog.                         | Specific format should be properly applied.             |
      | Repeat steps 9 and 10 several times.                         | Ditto.                                                  |
      | Undo several times, then redo several times.                 | Undo and redo should perform properly. Customized format codes should not be removed when perform undo. |
      | Save and close file.                                         |                                                         |
      | Open the file.                                              | File should be saved properly.                           |

  Scenario Outline: Format Chart Title
    When <action>
    Then <expected_result>

    Examples:
      | action                                                          | expected_result                                           |
      | New a text document.                                          |                                                         |
      | Create a chart with any type in the new created document.    |                                                         |
      | Choose item via Main Menu-)Insert-)Titles...                | The dialog 'Titles' show up correctly;                 |
      | Input 'This case' in the input field 'Y axis'                |                                                         |
      | Press push button 'OK'                                        | The dialog closed correctly;                            |
      | Pick up the newly created title, and right click on it.      | The context menu show up correctly;                     |
      | Choose item 'Format Title...'                                 | The dialog 'Y Axis Title' show up correctly;           |
      | Switch to tab page 'Font Effects'                             |                                                         |
      | Select 'Yellow Green 3' in color picker 'Font Color'        |                                                         |
      | Select 'Dash' in List box 'Overlining'                       | The Color picker 'Overline color' should be enabled;   |
      | Select 'Pink 3' in color picker 'Overline Color'            |                                                         |
      | Select 'Bold' in list box 'Strike through'                   |                                                         |
      | Select 'Long Dash' in the list box 'Underlining'             | The Color picker 'Underline color' should be enabled;   |
      | Select 'Purple' in the color picker 'Underline color'        |                                                         |
      | Press push button 'Reset'                                     | All the modifications in steps 9-14 were disabled;     |
      | Repeat steps 9-14                                            |                                                         |
      | Press push button 'OK'                                       | The dialog 'Y Axis Title' closed correctly;            |
      | Choose item via Main Menu-)Format-)Format Selection...      | The Dialog 'Y Axis Title' should show up correctly;    |
      | Press push button 'Cancel'                                    | The dialog 'Y Axis Title' closed correctly;            |
