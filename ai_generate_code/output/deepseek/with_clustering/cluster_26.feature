# Cluster: 26
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Table of Contents configuration

  Scenario: Configure TOC background color
    Given a new text document
    And 3 paragraphs with Heading 1, Heading 2, and Heading 3 styles applied
    When the user opens Insert - Indexes and Tables - Indexes and Tables and selects the Background tab
    And selects a color and clicks OK
    Then the TOC is inserted with the selected background color
    When the user edits the TOC, selects the Background tab, selects another color, and clicks OK
    Then the background color is successfully changed

  Scenario: Configure TOC entry structure fill character
    Given a new text document
    And 3 paragraphs with Heading 1, Heading 2, and Heading 3 styles applied
    When the user opens Insert - Indexes and Tables - Indexes and Tables, selects Level 1 in the Entries tab, clicks the T button in Structure, and changes the Fill character to _
    Then the TOC is inserted with the tab stop changed to _
    When the user edits the TOC, selects the Entries tab, applies another style to the structure buttons, and clicks OK
    Then the entry structure style is successfully applied

  Scenario: Configure TOC background graphic
    Given a new text document
    And 3 paragraphs with Heading 1, Heading 2, and Heading 3 styles applied
    When the user opens Insert - Indexes and Tables - Indexes and Tables, selects the Background tab, and selects Graphic as the background type
    Then the TOC is inserted
    When the user edits the TOC, selects the Background tab, selects the Area option, and clicks OK
    Then the background is covered by the stretched graphic
    When the user edits the TOC, selects the Background tab, selects the Position option, clicks a position such as Left, and clicks OK
    Then the graphic position is successfully applied