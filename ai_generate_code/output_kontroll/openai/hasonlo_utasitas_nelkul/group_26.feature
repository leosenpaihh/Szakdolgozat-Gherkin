# Csoport: 26
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents Functionality

  Background:
    Given a new text document is created
    And three paragraphs are added with Heading 1-3 styles applied

  Scenario: Inserting a Table of Contents with Background Color
    When the user selects menu "Insert -> Indexes and Tables -> Indexes and Tables" and goes to the Background tab
    Then the Indexes and Tables dialog should pop up
    When the user selects a color and clicks OK
    Then the Table of Contents should be inserted
    When the user edits the TOC, selects the Background tab, chooses another color and clicks OK
    Then the operation should be successful

  Scenario: Inserting a Table of Contents with Entries Structures
    When the user selects menu "Insert -> Indexes and Tables -> Indexes and Tables" in the Entries tab and selects Level 1
    Then the Indexes and Tables dialog should pop up
    When the user clicks the T button in Structure, changes the Fill character to "_" and clicks OK
    Then the Table of Contents should be inserted and the tab stop should become "_"
    When the user edits the TOC, selects the Entries tab, applies another style to the buttons of structures and clicks OK
    Then the operation should be successful

  Scenario: Inserting a Table of Contents with Background Graphic
    When the user selects menu "Insert -> Indexes and Tables -> Indexes and Tables" and goes to the Background tab
    Then the Indexes and Tables dialog should pop up
    When the user selects Graphic from the Background type
    Then the Table of Contents should be inserted
    When the user edits the TOC, selects the Background tab, chooses the Area option and clicks OK
    Then the background should be covered by the stretched graphic
    When the user edits the TOC, selects the Background tab, chooses the Position option, clicks a position such as Left and clicks OK
    Then the operation should be successful
