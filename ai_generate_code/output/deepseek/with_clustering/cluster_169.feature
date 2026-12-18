# Cluster: 169
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: AutoFit table rows and columns

  Scenario Outline: AutoFit optimal size and distribute size for table <dimension>
    Given a new text document is created
    And a table is created with data in cells having different string lengths
    When the user changes the <dimension> size
    And selects menu Table - AutoFit - <optimalAction>
    Then the <dimension> size is adjusted to match the contents of the cell
    When the user performs Undo/Redo
    Then the Undo/Redo operation succeeds
    When the user changes the size of some <dimension>s and selects them
    And selects menu Table - AutoFit - <distributeAction>
    Then the size of the selected <dimension>s is adjusted to match the <sizeReference> in the selection
    And the total size of the table does not exceed the page <dimension>

    Examples:
      | dimension | optimalAction         | distributeAction        | sizeReference         |
      | row       | Optimal Row Height    | Distribute Rows Equally | height of the tallest row |
      | column    | Optimal Column Width  | Distribute Columns Evenly | width of the widest column |