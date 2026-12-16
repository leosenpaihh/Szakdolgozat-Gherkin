# Cluster: 26
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Table of Contents Management

  Background:
    Given a new text document with 3 paragraphs styled as Heading 1, Heading 2, and Heading 3

  Scenario Outline: Insert and Edit Table of Contents
    When <action>
    Then <result>

  Examples:
    | action                                                                                   | result                                      |
    | Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Background tab             | Indexes and Tables dialog pops up         |
    | Select a color, OK                                                                      | TOC is inserted                            |
    | Edit the TOC, select Background tab, select other color, OK                             | Successfully                               |
    | Select menu Insert-)Indexes and Tables-)Indexes and Tables in Entries tab, select Level 1 | Indexes and Tables dialog pops up         |
    | Click T button in Structure, change Fill character to _, OK                             | TOC is inserted, tab stop becomes _       |
    | Edit the TOC, select Entries tab, apply other style to the buttons of structures, OK    | Successfully                               |
    | Select Graphic from Background type,                                                   | TOC is inserted                            |
    | Edit the TOC, select Background tab, select Area option, OK                            | The background is covered by the stretched graphic |
    | Edit the TOC, select Background tab, select Position option, click a position, such as Left, OK | Successfully                               |