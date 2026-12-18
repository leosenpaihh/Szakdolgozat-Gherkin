# Csoport: 129
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Core Function Filter Auto Filter

Background:
Given I have created a spreadsheet document

Scenario: Standard Filter
Given I input a list of numbers in a column and a label in the first cell of the data range
And I select the entire data range
When I click the menu Data - Filter - Auto Filter
Then a small icon button is added at the top right corner of the first cell of the list
When I click the icon button and select Standard Filter in the popped list box
Then the Standard Filter dialog pops up
When I set the Filtering options and click the OK button
Then data should be arrayed as customized sort

Scenario: User-defined data with chart
Given I input a list of numbers in a column and a label in the first cell of the data range
And I select the entire data range
When I select main menu Insert - Chart
Then a chart is created successfully
When I select all data range again
And I click the menu Data - Filter - Auto Filter
Then a small icon button is added at the top right corner of the first cell of the list
When I click the icon button and select a specific data in the popped list box
Then only the row with that specific data is shown
And only the specific data object in the chart is shown

Scenario: Top 10 with chart
Given I input at least 20 numbers in a column and a label in the first cell of the data range
And I select the entire data range
When I select Insert - Chart
Then a chart is created successfully
When I select all data range again
And I click the menu Data - Filter - Auto Filter
Then a small icon button is added at the top right corner of the first cell of the list
When I click the icon button and select Top 10 in the popped list box
Then only the numbers in top 10 are displayed
And only data objects in top 10 are displayed in the chart

Scenario: User-defined data
Given I input a list of numbers in a column and a label in the first cell of the data range
And I select the entire data range
When I click the menu Data - Filter - Auto Filter
Then a small icon button is added at the top right corner of the first cell of the list
When I click the icon button and select a specific data in the popped list box
Then only the row with that specific data is shown

Scenario: Top 10
Given I input at least 20 numbers in a column and a label in the first cell of the data range
And I select the entire data range
When I click the menu Data - Filter - Auto Filter
Then a small icon button is added at the top right corner of the first cell of the list
When I click the icon button and select Top 10 in the popped list box
Then only the numbers in top 10 are displayed
