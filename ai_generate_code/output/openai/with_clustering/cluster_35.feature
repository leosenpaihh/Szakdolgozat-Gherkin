# Cluster: 35
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Create Column Chart from Existing Data in Table

  Background:
    Given the AOO application is launched

  Scenario Outline: Create Column Chart in Document
    When I create a "<document_type>" document
    And I create a table
    And I select the table and click menu 'Insert -> Object -> Chart'
    Then the 'Chart Wizard' dialog should pop up
    When I modify the data in the table
    Then the chart should refresh correctly

  Examples:
    | document_type |
    | text          |
    | SW            |