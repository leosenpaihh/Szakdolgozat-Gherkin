# Csoport: 72
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html

Feature: Chart Context Menu and Cell Properties Format Code

  Background:
    Given a new spreadsheet is created
    
  Scenario Outline: Verify context menu for chart data labels
    When <action1>
    Then <expected1>
    
    When <action2>
    Then <expected2>
    
    When <action3>
    Then <expected3>
    
    When <action4>
    Then <expected4>
    
    When <action5>
    Then <expected5>
    
    When <action6>
    Then <expected6>
    
    When <action7>
    Then <expected7>
    
    Examples:
      | action1                                         | expected1                          |
      | New a sc document, input some data and create a chart | Chart created successfully        |
      | Add chart title, grid, data series etc          | All chart elements are enabled     |
      | Select one data series and click Right mouse    | Pop up context menu                |
      | Select Create data label                         | Create successfully                 |
      | Select one data label and right click mouse     | Pop up context menu                |
      | Select Format Data Labels                        | Pop up Data Labels dialog          |
      | Make some changes and click ok                   | Data Labels changed successfully    |
      | Repeat step 5, select Chart Type                | Pop Up Chart Type dialog           |

  Scenario Outline: Verify formatting code for cell properties
    When <action>
    Then <expected>
    
    Examples:
      | action                                                                         | expected                             |
      | Enter a decimal into one cell, then select the cell.                          | Cell selected                         |
      | Enter 'Format Cells' dialog and active Numbers tab.                           | Category should be General as default |
      | Change category.                                                              | Category is changed successfully      |
      | Enter your format code (including specific colors), into Format code field.   | Customized format code is entered    |
      | Make sure the customized format code is not duplicated and click Add button.  | New format is added successfully      |
      | Click OK button.                                                             | New format applied correctly          |
      | Repeat steps 2 to 7 several times.                                            | Formats applied repeatedly            |
      | Apply a customized format via dialog.                                         | Specific format applied successfully   |
      | Undo several times, then redo several times.                                  | Undo and redo performed correctly     |
      | Save and close file.                                                          | File saved properly                   |
      | Open the file.                                                                | File opened successfully               |
