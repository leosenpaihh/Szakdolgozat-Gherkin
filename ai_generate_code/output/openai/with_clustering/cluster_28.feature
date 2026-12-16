# Cluster: 28
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Apply Formatting Styles to Paragraphs

  Background:
    Given New a Text Document
    And Input some paragraphs

  Scenario Outline: Apply formatting styles to paragraphs
    When <action>
    Then <result>

  Examples:
    | action                                                                                                      | result                                         |
    | Move cursor in one paragraph, select menu Format-)Bullets and Numbering-)Bullets tab                       | The Bullets style is applied to the paragraph  |
    | Reopen Bullets and Numbering dialog, select another style, OK                                            | The new Bullets style is applied to the paragraph |
    | Select multi paragraph, apply Bullets                                                                      | The Bullets style is applied to the paragraphs   |
    | Apply different Bullets to other paragraphs                                                                | The Bullets styles are applied to the paragraphs  |
    | Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Outline tab                    | The Outline style is applied to the paragraph    |
    | Move cursor to the end of the paragraph, Enter, press Tab key                                             | Level 2 is created                               |
    | Input some text, Enter, press Tab key                                                                      | Level 3 is created                               |
    | Do step 4 several times                                                                                     | The sub levels are created                        |
    | Select all levels, apply another Outline                                                                    | The Outline style is applied to the paragraphs    |
    | Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Graphics tab                   | The Graphic style is applied to the paragraph     |
    | Reopen Bullets and Numbering dialog, select another Graphic style, OK                                       | The new Graphic style is applied to the paragraph  |
    | Select multi paragraph, apply Graphic style                                                                 | The Graphic style is applied to the paragraphs     |
    | Apply different Graphic to other paragraphs                                                                  | The Graphic styles are applied to the paragraphs    |
    | Input some paragraphs, make sure Context Sensitive bar is shown                                            |                                                 |
    | Move cursor in one paragraph, click Bullets icon from toolbar                                               | The default Bullets style is applied to the paragraph |
    | Click Bullets icon from toolbar again                                                                        | The Bullets style is removed                      |
    | Select multi paragraph, click Bullets icon from toolbar                                                      | The default Bullets style is applied to the paragraphs |
    | Click Bullets icon from toolbar again                                                                        | The default Bullets styles are removed            |
    | Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Numbering type tab              | The Numbering style is applied to the paragraph   |
    | Reopen Bullets and Numbering dialog, select another style, OK                                              | The new Numbering style is applied to the paragraph |
    | Select multi paragraph, apply Numbering                                                                      | The Numbering style is applied to the paragraphs   |
    | Apply different Numbering to other paragraphs                                                                | The Numbering styles are applied to the paragraphs  |