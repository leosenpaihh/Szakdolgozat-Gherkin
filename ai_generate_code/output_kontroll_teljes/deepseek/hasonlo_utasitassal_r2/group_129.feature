# Csoport: 129
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Auto Filter functionality in spreadsheet documents

Background:
Given a spreadsheet document is created

Scenario: Standard Filter with Auto Filter
Given a list of numbers in a column with a label in the first cell of the data range
And all cells in the data range are selected
When the menu "Data -) Filter -) Auto Filter" is clicked
Then a small icon button is added at the top right corner of the first cell of the list
When the icon button is clicked and "Standard Filter" is selected in the popped list box
Then the "Standard Filter" dialog pops up
When the filtering options are set and the OK button is clicked
Then the data is arrayed as customized sort

Scenario: Auto Filter with user-defined data and chart
Given a list of numbers in a column with a label in the first cell of the data range
And all cells in the data range are selected
When the main menu "Insert -) Chart" is selected
Then the chart is created successfully
When all data range is selected again
And the menu "Data -) Filter -) Auto Filter" is clicked
Then a small icon button is added at the top right corner of the first cell of the list
When the icon button is clicked and a specifical data is selected in the popped list box
Then only the row that contains the specifical data is shown
And only the specifical data object in the chart is shown

Scenario: Auto Filter Top 10 with chart
Given a list of at least 20 numbers in a column with a label in the first cell of the data range
And all cells in the data range are selected
When "Insert -) Chart" is selected
Then the chart is created successfully
When all data range is selected again
And the menu "Data -) Filter -) Auto Filter" is clicked
Then a small icon button is added at the top right corner of the first cell of the list
When the icon button is clicked and "Top 10" is selected in the popped list box
Then only the numbers in top 10 are displayed
And only the data objects in top 10 are displayed in the chart

Scenario: Auto Filter with user-defined data
Given a list of numbers in a column with a label in the first cell of the data range
And all cells in the data range are selected
When the menu "Data -) Filter -) Auto Filter" is clicked
Then a small icon button is added at the top right corner of the first cell of the list
When the icon button is clicked and a specifical data is selected in the popped list box
Then only the row that contains the specifical data is shown

Scenario: Auto Filter Top 10
Given a list of at least 20 numbers in a column with a label in the first cell of the data range
And all cells in the data range are selected
When the menu "Data -) Filter -) Auto Filter" is clicked
Then a small icon button is added at the top right corner of the first cell of the list
When the icon button is clicked and "Top 10" is selected in the popped list box
Then only the numbers in top 10 are displayed
