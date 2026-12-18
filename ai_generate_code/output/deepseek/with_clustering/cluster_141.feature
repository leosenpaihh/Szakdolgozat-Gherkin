# Cluster: 141
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 141
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-301_Chart_Wizard_SC.html
Feature: Chart Wizard for SC document

Scenario: Create and configure a chart using the Chart Wizard
  Given the application is launched and a SC document is created
  When some data is input in several columns and rows
  And the data is selected and the Chart menu or Create chart icon on the toolbar is clicked
  And a random Chart type and a chart are selected
  And Next is clicked
  Then the wizard is switched to the data range tab
  When Next is clicked on the Data range tab
  Then the wizard is switched to the Data series tab
  When the Add button is clicked on the Data series tab
  Then a data series is added correctly
  When the shrink button for Range for Name is clicked and a data source is selected
  Then the data source is selected correctly
  When an existing data series is selected and the Remove button is clicked
  Then the data series is removed correctly
  When the Up arrow is clicked on the Data series tab
  Then the selected data series is moved up correctly
  When the Down arrow is clicked on the Data series tab
  Then the selected data series is moved down correctly
  When Next is clicked on the Data series tab
  Then the wizard is switched to the chart elements tab
  When content is input for the edit text on this dialog
  Then the content is input correctly
  When another radio box is selected for the display Legend, such as top or bottom
  Then the option is selected correctly
  When Finish is clicked
  Then the chart is created correctly according to the above settings

