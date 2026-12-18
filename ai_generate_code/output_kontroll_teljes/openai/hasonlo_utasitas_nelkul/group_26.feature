# Csoport: 26
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents Customization

  Background:
    Given a new text document

  Scenario: Insert Table of Contents with Background Color
    When inputting 3 paragraphs and applying Heading 1-3 style to them
    And selecting menu Insert -> Indexes and Tables -> Indexes and Tables -> Background tab
    Then the Indexes and Tables dialog should pop up
    When selecting a color and clicking OK
    Then the Table of Contents should be inserted
    When editing the Table of Contents, selecting Background tab, and choosing another color and clicking OK
    Then the change should be successful

  Scenario: Insert Table of Contents with Entries Structure
    When inputting 3 paragraphs and applying Heading 1-3 style to them
    And selecting menu Insert -> Indexes and Tables -> Indexes and Tables in Entries tab and selecting Level 1
    Then the Indexes and Tables dialog should pop up
    When clicking the T button in Structure, changing Fill character to _, and clicking OK
    Then the Table of Contents should be inserted and the tab stop should become _
    When editing the Table of Contents, selecting Entries tab, applying another style to the buttons of structures, and clicking OK
    Then the change should be successful

  Scenario: Insert Table of Contents with Graphic Background
    When inputting 3 paragraphs and applying Heading 1-3 style to them
    And selecting menu Insert -> Indexes and Tables -> Indexes and Tables -> Background tab
    Then the Indexes and Tables dialog should pop up
    When selecting Graphic from Background type
    Then the Table of Contents should be inserted
    When editing the Table of Contents, selecting Background tab, choosing Area option, and clicking OK
    Then the background should be covered by the stretched graphic
    When editing the Table of Contents, selecting Background tab, choosing Position option, clicking a position such as Left, and clicking OK
    Then the change should be successful
