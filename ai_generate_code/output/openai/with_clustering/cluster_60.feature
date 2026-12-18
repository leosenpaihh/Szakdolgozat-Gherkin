# Cluster: 60
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Wall Tab Functionality

  Background: 
    Given a new text document is created
    When I go to the main menu and select Insert -> Object -> Chart to create a 2D chart

  Scenario Outline: Modify Chart Wall Properties
    When I double click on the chart
    Then the Chart Wall dialogue should pop out
    When I select <FillType> from the drop down combo box for Fill
    And I select any <SelectionType> and click <Action>
    Then <Expectation>
    And I click undo/redo from the edit menu
    Then verify the undo and redo works correctly
    When I open the chart wall dialogue again and select any <SelectionType>
    Then verify the changes will be refreshed correctly

    Examples: 
      | FillType         | SelectionType | Action | Expectation                                             |
      | color            | color         | OK     | The selected color will apply to the fill of the chart |
      | color            | color         | Cancel | The selected color will NOT apply to the background of the chart |
      | Gradient         | gradient      | OK     | The selected gradient will be refreshed                |
      | Hatching         | hatching      | OK     | The selected hatching will refresh in the bottom       |
      | Bitmap           | bitmap        | OK     | The selected bitmap will be refreshed                  |

  Scenario: Reset Bitmap Properties
    When I reopen the chart wall dialogue
    And I change the properties of the bitmap and hit reset button
    Then verify the bitmap will be stored to the initial one