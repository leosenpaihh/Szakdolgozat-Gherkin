# Csoport: 136
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html

Feature: Apply Graphic to Paragraph and Chart Wall Borders

  Background:
    Given a new text document

  Scenario Outline: Applying Graphic Styles to Paragraphs
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                          | expected_result                                              |
      | Input some paragraphs                                                                           |                                                            |
      | Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Graphics tab       | The Graphic style is applied to the paragraph               |
      | Reopen Bullets and Numbering dialog, select another Graphic style, OK                         | The new Graphic style is applied to the paragraph           |
      | Select multi paragraph, apply Graphic style                                                    | The Graphic style is applied to the paragraphs              |
      | Apply different Graphic to other paragraphs                                                    | The Graphic styles are applied to the paragraphs            |

  Scenario Outline: Setting Chart Wall Borders via Context Menu
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                   | expected_result                                                  |
      | Go to main menu, select Insert-)Object-)Chart and create 2D chart                                       |                                                                |
      | Double click on the chart to trigger the Chart Wall dialogue and go borders tab                         | The Chart Wall dialogue should pop out                         |
      | In the line property dialogue, select any one style from the styles drop down combo box                 | In the blank area of the dialogue, verify the style should change according to the choice |
      | In the color drop down combo box, select any color                                                     | From the blank area below, verify the color the border should change according to the choice |
      | In the width drop down combo box, click on the up/down arrow to increase/reduce the width for the border | Verify the width of the border will increase or reduce        |
      | Set the value for transparency, such as 0%,35%,50%,75% and 100%                                        | Verify the border will disappear when using 100%, and the border will become increasingly vague as the value increase |
      | Repeat the step 4 to step 7 several times                                                                | The save as above                                             |
      | Click on the OK button from the dialogue                                                                  | Verify all selected styles will apply to the chart successfully |
      | Click undo and redo from the edit menu                                                                    | Verify undo and redo work correctly                           |
