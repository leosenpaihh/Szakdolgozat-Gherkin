# Csoport: 8
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
# Teszt: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
# Teszt: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
# Teszt: AOOTest-746_Adjust_chart_Chart_type_Pie.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html

Feature: Adjust Chart Types

Background:
  Given the user has launched the application
  And created a spreadsheet document with the following data:
    | Item       | Units | Counts | Total   |
    | Binders    | $3.00 | 38     | $114.00 |
    | Desk       | $5.00 | 47     | $235.00 |
    | PEN        | $8.00 | 34     | $272.00 |
    | Pen Sets   | $12.00| 15     | $180.00 |
    | Pencils    | $1.00 | 55     | $55.00  |
  And the user selected the range and inserted a chart
  And the user double-clicked the chart to enter edit mode

Scenario: Adjust Line chart with smooth lines
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Line' in the left panel
  Then the Line type is displayed in the right panel
  When the user selects a line type
  Then the chart updates to the selected line type
  When the user checks 'Smooth lines' and clicks Properties
  Then the Smooth Lines dialog pops up
  When the user selects 'Cubic spline' or 'B-Spline' and sets options
  And clicks OK
  Then the smooth lines properties are saved
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Column chart to normal type
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Column' in the left panel
  Then the Column type is displayed in the right panel
  When the user selects a normal type
  Then the chart updates to the selected normal type
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Bar chart to normal type
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Bar' in the left panel
  Then the Bar type is displayed in the right panel
  When the user selects a normal type
  Then the chart updates to the selected normal type
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Column chart to 3D
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Column' in the left panel
  Then the Column type is displayed in the right panel
  When the user selects a 3D type
  Then the chart updates to the selected 3D type
  When the user changes the 3D look and shape
  Then the chart updates to the new 3D settings
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust XY Scatter chart
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'XY(Scatter)' in the left panel
  Then the XY(Scatter) type is displayed in the right panel
  When the user selects a type
  Then the chart updates to the selected XY(Scatter) type
  When the user configures smooth lines and 'Sort by X values'
  Then the chart updates to the settings
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Pie chart
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Pie' in the left panel
  Then the Pie type is displayed in the right panel
  When the user selects a type
  Then the chart updates to the selected Pie type
  When the user toggles '3D Look'
  Then the chart updates to the setting
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Net chart
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Net' in the left panel
  Then the Net type is displayed in the right panel
  When the user selects a type
  Then the chart updates to the selected Net type
  When the user checks 'Stack series' and selects 'On top' or 'Percent'
  Then the chart updates to the setting
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Bar chart with 3D Look
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Bar' in the left panel
  Then the Bar type is displayed in the right panel
  When the user selects a 3D type
  Then the chart updates to the selected 3D type
  When the user changes the 3D look and shape
  Then the chart updates to the settings
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Area chart
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Area' in the left panel
  Then the Area type is displayed in the right panel
  When the user selects a type
  Then the chart updates to the selected Area type
  When the user toggles '3D Look'
  Then the chart updates to the setting
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Column and Line combination chart
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Column and Line' in the left panel
  Then the Column and Line type is displayed in the right panel
  When the user selects a type
  Then the chart updates to the selected Column and Line type
  When the user changes the number of lines
  Then the chart updates to the setting
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Stock chart
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Stock' in the left panel
  Then the Stock type is displayed in the right panel
  When the user selects a type
  Then the chart updates to the selected Stock type
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved

Scenario: Adjust Line chart with stacked series
  When the user clicks Layout -> Chart Type
  Then the Chart Type dialog pops up
  When the user checks 'Line' in the left panel
  Then the Line type is displayed in the right panel
  When the user selects a type
  Then the chart updates to the selected Line type
  When the user checks 'Stack series' and selects 'On top' or 'Percent'
  Then the chart updates correctly
  When the user saves, closes, and re-opens the document
  Then the chart settings are preserved
