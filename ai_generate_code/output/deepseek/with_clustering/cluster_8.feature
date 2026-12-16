# Cluster: 8
# AI: DEEPSEEK
# Tesztesetek száma: 12

Feature: Adjust chart type settings in spreadsheet documents

Background:
Given Launch Applications and create a sc document and input data, such as this Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
And Select a range from the data then click Insert-Chart
And Click Finish button and a chart is created on the selected range
And Double-click the chart to chart edit mode

Scenario Outline: Adjust chart type and verify settings persist
Given Click Layout-Chart Type
Then Chart Type dialog pops up
When Check <chart_type> in left panel
Then <chart_type> type is displayed in right panel
When Select one type in type list
Then The chart changes to the selected <chart_type> type
And <additional_action>
When Click OK
And Save and close document then re-open
Then The chart setting is not lost

Examples:
| chart_type | additional_action |
| Line | Check the option 'Smooth lines' then click button Properties, check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK, Smooth lines properties is saved |
| Column | |
| Bar | |
| Column | Change the 3D Look to Simple or Realistic, the chart changes to the setting, change the 3D Look Shape, the chart changes to the setting |
| XY(Scatter) | Check the option 'Smooth lines' then click button Properties, check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK, Smooth lines properties is saved, check or uncheck the option 'Sort by X values', chart changes to the setting |
| Pie | Check the option '3D Look', the chart changes to the setting |
| Net | Check the option 'Stack series' then choose 'On top' or 'Percent', the chart changes to the setting |
| Bar | Change the 3D Look to Simple or Realistic, the chart changes to the setting, change the 3D Look Shape, the chart changes to the setting |
| Area | Check the option '3D Look', the chart changes to the setting |
| Column and Line | Change the Number of lines, the chart changes to the setting |
| Stock | |
| Line | Check the option 'Stack series' then choose 'On top' or 'Percent', the chart changes to the setting correctly |