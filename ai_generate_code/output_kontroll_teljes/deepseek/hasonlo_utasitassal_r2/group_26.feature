# Csoport: 26
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: TOC Background and Entries Structure

  Scenario: Set TOC background color
    Given a new text document with 3 paragraphs styled as Heading 1, Heading 2, and Heading 3
    When the user opens Insert - Indexes and Tables - Indexes and Tables and selects the Background tab
    Then the Indexes and Tables dialog pops up
    When the user selects a color and clicks OK
    Then the TOC is inserted
    When the user edits the TOC, selects the Background tab, selects another color, and clicks OK
    Then the background color is successfully changed

  Scenario: Set TOC background graphic
    Given a new text document with 3 paragraphs styled as Heading 1, Heading 2, and Heading 3
    When the user opens Insert - Indexes and Tables - Indexes and Tables and selects the Background tab
    Then the Indexes and Tables dialog pops up
    When the user selects Graphic from the Background type
    Then the TOC is inserted
    When the user edits the TOC, selects the Background tab, selects the Area option, and clicks OK
    Then the background is covered by the stretched graphic
    When the user edits the TOC, selects the Background tab, selects the Position option, clicks a position such as Left, and clicks OK
    Then the background graphic position is successfully set

  Scenario: Modify TOC entries structure
    Given a new text document with 3 paragraphs styled as Heading 1, Heading 2, and Heading 3
    When the user opens Insert - Indexes and Tables - Indexes and Tables, selects the Entries tab, and selects Level 1
    Then the Indexes and Tables dialog pops up
    When the user clicks the T button in Structure, changes the Fill character to _, and clicks OK
    Then the TOC is inserted and the tab stop becomes _
    When the user edits the TOC, selects the Entries tab, applies another style to the buttons of structures, and clicks OK
    Then the entries structure style is successfully changed
