# Cluster: 49
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
Feature: Advanced Filter with 1024 Columns Data

Scenario: Apply Advanced Filter with OR criteria
Given the sample file is open
And the column headers are copied to an empty area of the sheet
And criteria are entered in a row beneath the headers
When the records to be filtered are selected
And the user navigates to Data then Filter then Advance Filter
Then the Advance Filter dialog appears
When the cell range defining the filter conditions is selected
And the user specifies criteria where Month is February OR Standard is under 1800
And the OK button is clicked
Then only the records that comply with the filter conditions are displayed
And the other rows are hidden from view

# Source: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html
Feature: Advanced Filter Case Sensitive functionality

Scenario: Apply case-sensitive advanced filter
Given the sample file is open
And the column headers are copied to an empty area
And filter criteria 'Month=February' is entered in a row beneath the headers
When the records to be filtered are selected
And the user navigates to Manipulate - Filter - Advance Filter
Then the Advance Filter dialog appears
When the user selects the cell range defining the filter conditions
And the user clicks the more button
And the user checks the Case sensitive box in the Options group
And the user clicks the OK button
Then only records complying with the case-sensitive filter conditions are displayed
And other rows are hidden from view

