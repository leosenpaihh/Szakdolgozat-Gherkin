# Csoport: 117
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html

Feature: OOXML and Chart Features in AOO

Background:
  Given the user has an apache.org account to access sample documents

Scenario: Check OOXML support with cell merge in AOO
  Given the user opens the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx in MS Excel 2007
  When the user opens it in AOO
  Then it can be opened successfully
  And the user checks the cell merge attributes in step 1 and step 2
  Then the display in step 2 is the same as display in step 1

Scenario Outline: Adjust chart type in AOO
  Given the user launches the application
  And the user creates a new document and inputs data
  When the user selects a range from the data and clicks Insert -> Chart
  And the user clicks the Finish button
  And the user double-clicks the chart to enter chart edit mode
  Then the expected result is as follows:
    | Action                                 | Expected Result                                |
    | Click Layout -> Chart Type.            | Chart Type dialog pops up.                    |
    | Check 'Bar' in left panel.             | Bar type is displayed in right panel.        |
    | Select one type in type list:          | The chart changes to the selected 3D type.   |
    | Change the 3D Look to Simple or Realistic. | The chart changes to the setting.            |
    | Change the 3D Look Shape:              | The chart changes to the setting.            |
    | Click OK.                               |                                                |
    | Save and close the document then re-open. | The chart setting is not lost.                |

Examples: 
  | Action         | Expected Result         |
  | Click Layout   | Chart Type dialog pops up. |
  | Check 'Bar'    | Bar type is displayed.   |
  | Select type    | Chart changes to 3D type.|
  | Change 3D Look | Chart changes to setting. | 
  | Click OK       |                          |
  | Save and close  | Chart setting not lost.  |
