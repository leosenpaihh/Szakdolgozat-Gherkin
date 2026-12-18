# Csoport: 26
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents Customization

  Background:
    Given I have a new text document

  Scenario Outline: Insert and customize Table of Contents
    When <action>
    Then <result>

    Examples:
      | action                                                                                         | result                                                      |
      | input 3 paragraphs, apply Heading 1-3 style to them for each paragraph                        |                                                          |
      | select menu Insert-)Indexes and Tables-)Indexes and Tables-)Background tab                   | Indexes and Tables dialog pops up                         |
      | select a color, OK                                                                             | TOC is inserted                                           |
      | edit the TOC, select Background tab, select other color, OK                                   | Successfully                                              |
      | input 3 paragraphs, apply Heading 1-3 style to them for each paragraph                        |                                                          |
      | select menu Insert-)Indexes and Tables-)Indexes and Tables in Entries tab, select Level 1    | Indexes and Tables dialog pops up                         |
      | click T button in Structure, change Fill character to _, OK                                   | TOC is inserted, tab stop becomes _                      |
      | edit the TOC, select Entries tab, apply other style to the buttons of structures, OK          | Successfully                                              |
      | input 3 paragraphs, apply Heading 1-3 style to them for each paragraph                        |                                                          |
      | select menu Insert-)Indexes and Tables-)Indexes and Tables-)Background tab                   | Indexes and Tables dialog pops up                         |
      | select Graphic from Background type                                                            | TOC is inserted                                           |
      | edit the TOC, select Background tab, select Area option, OK                                   | The background is covered by the stretched graphic        |
      | edit the TOC, select Background tab, select Position option, click a position, such as Left, OK | Successfully                                              |
