# Cluster: 98
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 98
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-397_FFC252FFCSC_XML_Datarange0235Ignore_blank_-_Date_00026.html
Feature: Data validation Ignore blank Date in OpenOffice

Scenario: Verify data validation Ignore blank Date functionality
Given I launch Microsoft Excel 2003
When I open the sample file 'FFC252FFCSC_XML_Datarange0235.xml'
Then the sample file should be opened correctly
When I select any cell of the table
And I double click it and delete its content
Then the content should be deleted successfully
But if the content cannot be deleted
When I open the sample file 'FFC252FFCSC_XML_Datarange0235.xls'
Then the sample file should be opened correctly
When I select any cell of the table
And I double click it and delete its content
Then the content should be deleted successfully

