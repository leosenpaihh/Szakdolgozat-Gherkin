# Csoport: 26
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents

  Scenario: TOC Background Color
    Given a new text document with 3 paragraphs styled as Heading 1, Heading 2, and Heading 3
    When the Indexes and Tables dialog is opened from Insert > Indexes and Tables > Indexes and Tables > Background tab
    And a color is selected and confirmed
    Then the TOC is inserted with the selected background color
    When the TOC is edited and a different color is selected from the Background tab and confirmed
    Then the background color is successfully changed

  Scenario: TOC Entries Structures
    Given a new text document with 3 paragraphs styled as Heading 1, Heading 2, and Heading 3
    When the Indexes and Tables dialog is opened from Insert > Indexes and Tables > Indexes and Tables > Entries tab and Level 1 is selected
    And the T button in Structure is clicked and the fill character is changed to _ and confirmed
    Then the TOC is inserted and the tab stop becomes _
    When the TOC is edited and a different style is applied to the structure buttons from the Entries tab and confirmed
    Then the style is successfully applied

  Scenario: TOC Background Graphic
    Given a new text document with 3 paragraphs styled as Heading 1, Heading 2, and Heading 3
    When the Indexes and Tables dialog is opened from Insert > Indexes and Tables > Indexes and Tables > Background tab
    And Graphic is selected from the Background type
    Then the TOC is inserted
    When the TOC is edited and the Area option is selected from the Background tab and confirmed
    Then the background is covered by the stretched graphic
    When the TOC is edited and the Position option is selected from the Background tab, a position such as Left is clicked, and confirmed
    Then the position is successfully applied
