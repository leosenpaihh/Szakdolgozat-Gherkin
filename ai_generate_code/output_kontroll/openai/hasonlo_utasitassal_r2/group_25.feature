# Csoport: 25
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: 2D Chart Chart Wall Transparency Tab

  Background:
    Given I have a new text document

  Scenario Outline: Verify Chart Wall Transparency Functionality
    When I go to the main menu and select Insert -> Object -> Chart to create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I go to the Area tab and select a color from the drop-down combo box from Fill
    And I go to the Transparency tab
    When I select the transparency mode as "<transparencyMode>"
    Then I verify "<transparencyVerification>"
    When I select the gradient radio button and change the type, CenterX, CenterY, Angle, Border, Start Value and End Value for the area
    Then I verify the style changes accordingly
    When I repeat the previous steps for "<styleType>"
    Then I verify the same as above for "<styleType>"
    When I click on the "<buttonType>" button of the dialogue
    Then I verify "<finalVerification>"
    When I click undo/redo from the edit menu
    Then I verify the undo and redo works correctly

  Examples:
    | transparencyMode        | transparencyVerification                        | styleType   | buttonType | finalVerification                       |
    | no transparency         | no transparency applied for the selected color | Gradient    | CANCEL     | NO changes applied                      |
    | no transparency         | no transparency applied for the selected color | Hatching    | CANCEL     | NO changes applied                      |
    | no transparency         | no transparency applied for the selected color | Bitmap      | CANCEL     | NO changes applied                      |
    | transparency mode change | color will become increasingly transparent    | Gradient    | OK        | All the changes applied correctly       |
    | transparency mode change | color will become increasingly transparent    | Hatching    | OK        | All the changes applied correctly       |
    | transparency mode change | color will become increasingly transparent    | Bitmap      | OK        | All the changes applied correctly       |
