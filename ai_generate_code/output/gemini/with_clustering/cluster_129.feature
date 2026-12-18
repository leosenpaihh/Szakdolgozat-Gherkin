# Cluster: 129
# AI: GEMINI
# Tesztesetek száma: 5

Feature: Spreadsheet Auto Filter functionality

Background:
  Given I have created a spreadsheet document

Scenario Outline: Filter data using Auto Filter options
  Given I input a list of "<count>" numbers in a column with a label in the first cell
  And I select the data range
  And I perform "<action>"
  When I click the 'Data -) Filter -) Auto Filter' menu
  Then a small icon button is added at the top right corner of the first cell
  When I click the icon button and select "<filter_option>"
  Then the data should be filtered according to "<filter_option>"
  And the chart reflects the "<filter_option>" if applicable

  Examples:
    | count | action              | filter_option    |
    | 10    | None                | specific data    |
    | 10    | Insert a chart      | specific data    |
    | 20    | None                | Top 10           |
    | 20    | Insert a chart      | Top 10           |

Scenario: Use Standard Filter on a data set
  Given I input a list of numbers in a column with a label in the first cell
  And I select the data range
  When I click the 'Data -) Filter -) Auto Filter' menu
  Then a small icon button is added at the top right corner of the first cell
  When I click the icon button and select 'Standard Filter'
  Then the 'Standard Filter' dialog should pop up
  And I set the filtering options and click OK
  Then data should be arrayed as customized sort