# Cluster: 43
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Spreadsheet Subtotals Functionality

  Background:
    Given a spreadsheet document is created

  Scenario Outline: Calculate subtotals with optional page breaks
    Given input data into range "<data_range>"
    And select the area in the sheet for subtotals
    When I click "Data -> Subtotals"
    Then the "Subtotals" dialog appears
    And select the "Group By" column
    And select the "Calculate subtotals for" columns
    And select the "Use function"
    And choose "Option" tab
    And set "Page break between groups" to <page_break>
    And click "OK"
    Then the subtotal result is displayed in hierarchy
    And if <page_break> is true a blue page break line is inserted after each group

    Examples:
      | data_range                                   | page_break |
      | rows 1048560 to 1048570                      | true       |
      | rows 1048560 to 1048570                      | false      |
      | default selection                            | true       |
      | columns 1000 to 1024 (ALM to AMJ)            | true       |