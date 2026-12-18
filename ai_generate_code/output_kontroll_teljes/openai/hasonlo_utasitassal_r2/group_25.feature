# Csoport: 25
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Chart Wall Transparency Tab Functionality

  Background:
    Given a new Text Document is created
    When I go to the main menu, select Insert -> Object -> Chart and create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue

  Scenario Outline: Verify Chart Wall Transparency Tab functionality
    When I go to the Area tab and select color from drop down combo box from Fill
    And I go to Transparency tab
    And I select no transparency
    Then I verify no transparency applied for the selected color
    When I select transparency radio box and change its value from 0% to 100%
    Then I verify the color will become increasingly transparent and when the value is 100%, it becomes a blank area
    When I select gradient radio button and change the type to <GradientType>
    Then I verify the style will change accordingly
    When I click on the <ButtonType> button of the dialogue
    Then I verify that <ExpectedOutcome> 
    And I click undo/redo from the edit menu
    Then I verify the undo and redo works correctly

  Examples:
    | GradientType          | ButtonType | ExpectedOutcome                      |
    | CenterX CenterY      | CANCEL     | NO changes apply                     |
    | CenterX CenterY      | OK         | All the changes apply correctly      |
    | Angle                 | CANCEL     | NO changes apply                     |
    | Angle                 | OK         | All the changes apply correctly      |
    | Border                | CANCEL     | NO changes apply                     |
    | Border                | OK         | All the changes apply correctly      |
    | Start Value           | CANCEL     | NO changes apply                     |
    | Start Value           | OK         | All the changes apply correctly      |
    | End Value             | CANCEL     | NO changes apply                     |
    | End Value             | OK         | All the changes apply correctly      |
