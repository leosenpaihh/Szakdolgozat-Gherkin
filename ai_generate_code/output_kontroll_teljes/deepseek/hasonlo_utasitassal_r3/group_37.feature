# Csoport: 37
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: TOC Insertion and Update

  Scenario: Modify TOC after changing heading style
    Given a new text document is open
    And two paragraphs are entered
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user clicks Insert - Index and Tables - Indexes and Tables
    Then an Insert Index/Table dialog appears
    When the user clicks OK
    Then a default Index and Table is inserted correctly
    When the second paragraph style is changed to Heading 3
    And the user right-clicks on the TOC and selects Update
    Then the TOC updates correctly
    And the Heading 2 item changes to Heading 3 in the TOC

  Scenario: Insert TOC with default settings
    Given a new text document is open
    And two paragraphs are entered
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user clicks Insert - Index and Tables - Indexes and Tables
    Then an Insert Index/Table dialog appears
    When the user clicks OK
    Then a default Index and Table is inserted correctly
