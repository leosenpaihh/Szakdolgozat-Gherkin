# Csoport: 37
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Default TOC functionality

  Scenario: Modify the TOC after changing a heading style
    Given a new text document is open
    And two paragraphs are entered
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user clicks Insert - Index and Tables - Indexes and Tables
    Then the Insert Index/Table dialog pops up
    When the user clicks the OK button
    Then a default Index and Table is inserted correctly
    When the second paragraph style is changed to Heading 3
    And the user right clicks on the TOC and selects Update
    Then the TOC updates correctly and the Heading 2 item changes to Heading 3 in the TOC

  Scenario: Insert TOC with default settings
    Given a new text document is open
    And two paragraphs are entered
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user clicks Insert - Index and Tables - Indexes and Tables
    Then the Insert Index/Table dialog pops up
    When the user clicks the OK button
    Then a default Index and Table is inserted correctly
