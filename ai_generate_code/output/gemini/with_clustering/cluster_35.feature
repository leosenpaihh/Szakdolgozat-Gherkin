# Cluster: 35
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Create and update charts from tables in Apache OpenOffice

  Scenario Outline: Create and update a column chart using existing table data
    Given I have launched Apache OpenOffice and created a <document_type> document
    And I have created a table in the document
    When I select the table and navigate to Insert, Object, Chart
    Then the Chart Wizard dialog should appear
    When I modify the data in the table
    Then the chart should refresh correctly

    Examples:
      | document_type |
      | text          |
      | SW            |