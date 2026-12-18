# Cluster: 190
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 190
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-322_CoreFunctionFilter-Standard_Filterwith_chart.html
Feature: Core Function Filter - Standard Filter with chart

Scenario: Filter data range with standard filter and verify chart updates
  Given a spreadsheet document is created
  And a list of numbers is entered in a column with a label in the first cell of the data range
  When all of the data range is selected
  And the menu "Create -) Chart" is clicked
  Then a dialog appears
  When the "Finish" button is clicked
  Then the chart depending on the data range is created
  When the data range is selected
  And the menu "Data -) Filter -) Standard Filter" is clicked
  Then the "Standard Filter" dialog appears
  When the filter criteria are set
  And the "OK" button is clicked
  Then only the numbers that comply with the filter criteria are displayed
  And the chart object is updated too

