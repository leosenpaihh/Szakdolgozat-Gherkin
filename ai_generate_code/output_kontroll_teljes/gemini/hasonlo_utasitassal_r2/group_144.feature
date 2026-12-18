# Csoport: 144
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document
And input data is provided
And a chart is created with all chart elements enabled

Scenario Outline: Verify context menu operations for chart elements
Given a data series is selected
When the user opens the context menu and selects <feature_action>
Then the <feature_result> should be created successfully
When the user right clicks the <feature_element> to open the context menu
And selects the format option
Then the <dialog_name> should appear
And changes are applied successfully
When the user right clicks the <feature_element> to open the context menu
And selects <sub_action>
Then the <sub_dialog> should appear
And the <sub_result> should be applied successfully

Examples:
| feature_action | feature_result | feature_element | dialog_name | sub_action | sub_dialog | sub_result |
| Create Y Error Bars | Y Error Bars | Y Error Bars | Error Bars dialog | Data Range | data range dialog | chart |
| Create Mean Value Line | Mean Value Line | mean value line | Mean value Line dialog | Data Range | data range dialog | chart |
| Create data label | data label | data label | Data Labels dialog | Chart Type | Chart Type dialog | chart type |
