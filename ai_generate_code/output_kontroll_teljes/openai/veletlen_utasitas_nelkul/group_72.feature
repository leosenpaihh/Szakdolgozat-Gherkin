# Csoport: 72
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html

Feature: Chart Context Menu and Cell Properties Formatting

Background:
  Given a new spreadsheet is created

Scenario: Test context menu operations on chart data labels
  When New a sc document, input some data and create a chart
  And Add chart title, grid, data series etc (All chart element should be enable)
  And Select one data series and click Right mouse
  Then Pop up context menu
  When Select Create data label
  Then Create successfully
  When Select one data label and right click mouse
  Then Pop up context menu
  When Select Format Data Labels
  Then Pop up Data Labels dialog
  When Make some changes and click ok
  Then Data Labels for selected data series are changed successfully
  When Repeat step 5, select Chart Type
  Then Pop Up Chart Type dialog
  When Change chart type and click OK
  Then Change chart type correctly

Scenario: Verify text cell properties can be applied/modified properly - numbers - format code
  When New a spreadsheet
  Then New spreadsheet is created
  When Enter a decimal into one cell, then select the cell
  When Enter 'Format Cells' dialog and active Numbers tab
  Then Category should be General as default, and Format code field is disabled
  When Change category
  Then Category is changed, default format in format list is selected, and related format code displays in Format code field
  When Enter your format code (including specific colors), into Format code field
  Then Customized format code is entered, and preview in preview field should update properly
  When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button
  Then New format is added into format list of related category
  When Click OK button
  Then New format should be properly applied
  When Repeat steps 2 to 7 several times
  Then Ditto
  When Enter a decimal into one cell, then select the cell
  When Apply a customized format via dialog
  Then Specific format should be properly applied
  When Repeat steps 9 and 10 several times
  Then Ditto
  When Undo several times, then redo several times
  Then Undo and redo should perform properly. Customized format codes should not be removed when perform undo
  When Save and close file
  When Open the file
  Then File should be saved properly
