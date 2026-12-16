# Cluster: 48
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Context Menu Functionality for Drawing Objects

  Background:
    Given a new spreadsheet document is created
    And some data is inputted
    And a chart is created

  Scenario Outline: Test context menu functionality when selecting a drawing object
    When a drawing object is <action>
    Then the <expectedOutcome>

    Examples:
      | action                                                                 | expectedOutcome                        |
      | insert correctly in the chart area                                     | drawing object is inserted correctly   |
      | right-clicked on the inserted drawing object                           | pop-up context menu is displayed      |
      | choose Line                                                            | Line dialog is displayed               |
      | make some changes and click OK                                         | changes applied to shape correctly     |
      | choose Area                                                            | Area dialog is displayed               |
      | make some changes and click OK                                         | changes applied correctly               |

  Scenario: Test context menu functionality with copied drawing object
    When a drawing object is copied from a separate document and pasted into the chart
    Then the chart is pasted correctly

    When the inserted drawing object is right-clicked
    Then the pop-up context menu is displayed

    When Text Object Properties is selected
    Then the text object properties dialog is displayed

    When changes are made and OK is clicked
    Then changes applied to shape correctly

    When Position and Size is selected
    Then position and size dialog is displayed

    When changes are made and OK is clicked
    Then changes applied to shape correctly