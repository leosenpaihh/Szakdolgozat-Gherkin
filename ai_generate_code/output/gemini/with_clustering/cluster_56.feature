# Cluster: 56
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Context menu UI wording for charts

  Scenario Outline: Verify context menu UI wording after right-clicking a chart
    Given a new <document_type> document
    And a chart is inserted into the document
    When the user right-clicks the selected chart in non-edit mode
    Then the context menu should display the expected UI wording

    Examples:
      | document_type |
      | SC            |
      | SW            |