# Cluster: 49
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Advanced Filter functionality

  Background:
    Given the sample file is open

  Scenario Outline: Filter records using Advanced Filter
    Given the user copies column headers to an empty area
    And the user enters the following filter criteria in the rows beneath headers:
      | Month | Standard |
      | <Month> | <Standard> |
    And the user selects the data range to be filtered
    When the user navigates to "Data -) Filter -) Advance Filter"
    Then the "Advance Filter" dialog appears
    When the user selects the cell range that defines the filter conditions
    And the user selects the "Case sensitive" option if required
    And the user clicks "OK"
    Then only the records that comply with the filter conditions are displayed

    Examples:
      | Month    | Standard | Case sensitive |
      | February | <1800    | false          |
      | February |          | true           |