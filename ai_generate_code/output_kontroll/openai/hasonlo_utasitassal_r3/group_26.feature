# Csoport: 26
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents Functionality

  Background:
    Given a new text document is created
    And 3 paragraphs are input with Heading 1-3 styles applied

  Scenario Outline: Change the background of the Table of Contents
    When the user selects menu Insert -> Indexes and Tables -> Background tab
    Then the Indexes and Tables dialog pops up
    And the user selects "<background_type>" from Background type
    Then the TOC is inserted
    And the user edits the TOC, selects Background tab, selects "<edit_option>", OK
    Then "<edit_result>" is displayed

    Examples:
      | background_type | edit_option            | edit_result                                          |
      | color           | another color          | Successfully                                         |
      | graphic         | Area option            | The background is covered by the stretched graphic   |
      | graphic         | Position option, Left  | Successfully                                         |

  Scenario: Change the structure of the Table of Contents entries
    When the user selects menu Insert -> Indexes and Tables -> Entries tab and selects Level 1
    Then the Indexes and Tables dialog pops up
    And the user clicks the T button in Structure, changes Fill character to "_", OK
    Then the TOC is inserted and the tab stop becomes "_"
    And the user edits the TOC, selects Entries tab, applies other style to the buttons of structures, OK
    Then Successfully is displayed
