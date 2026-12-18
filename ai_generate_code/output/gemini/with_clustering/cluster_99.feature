# Cluster: 99
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 99
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-314_Support_CoreFunction_Only_one_filter_exist_in_one_sheet.html
Feature: Verify the basic function of instant filter

Background:
Given I have launched the application
And I have opened a sample file

Scenario: Verify application of filters on the sheet
When I instant filter Column A
Then a filter icon button should be added at the top right corner of the first cell of Column A
When I place the cell cursor inside the data range besides Column A
And I select Data then Filter then Standard Filter
Then the whole data range should be selected and highlighted
And the Standard Filter dialog should appear
When I set the Filter criteria and options and click OK
Then the data should be filtered as user-defined
When I select Data then Filter then Advance Filter
Then the Advance Filter dialog should appear
When I set the Advance Filter options and click OK
Then the previous Standard Filter should be removed
And the data range should be filtered as specified by the Advance Filter

Scenario Outline: Verify filter interaction sequence
When I apply filters in a different sequence using <FilterTypeA> and <FilterTypeB>
Then the data should be filtered correctly

Examples:
| FilterTypeA      | FilterTypeB      |
| Auto Filter      | Standard Filter  |
| Standard Filter  | Advance Filter   |
| Advance Filter   | Auto Filter      |

