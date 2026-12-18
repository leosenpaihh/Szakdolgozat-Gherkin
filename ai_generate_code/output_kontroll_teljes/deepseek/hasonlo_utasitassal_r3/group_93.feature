# Csoport: 93
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents creation and protection

  Scenario: TOC type and protected against manual changes
    Given a new text document
    And 10 paragraphs with Heading 1-10 styles applied
    When the user opens the Indexes and Tables dialog from Insert menu
    And enters a title, selects Table of Contents from Type combo box, checks Protected against manual changes, and clicks OK
    Then a TOC is inserted with 10 levels
    And the text of the TOC can be modified
    When the user reopens the Indexes and Tables dialog by editing the TOC
    And checks Protected against manual changes, sets Evaluate to level to 5, and clicks OK
    Then the TOC content cannot be modified

  Scenario: TOC created from index marks
    Given a new text document
    And 3 paragraphs with entries created via Insert Indexes and Tables Entries for Table of Content and Level
    When the user opens the Indexes and Tables dialog from Insert menu
    And unchecks Index marks and clicks OK
    Then a TOC is inserted
    And the 3 paragraphs are not in the TOC
    When the user reopens the Indexes and Tables dialog by editing the TOC
    And checks Index marks and clicks OK
    Then a TOC is inserted
    And the 3 paragraphs are in the TOC

  Scenario: TOC created from outline
    Given a new text document
    And 3 paragraphs with Heading 1-3 styles applied
    When the user opens the Indexes and Tables dialog from Insert menu
    And unchecks Outline and clicks OK
    Then a TOC is inserted
    And the 3 paragraphs are not in the TOC
    When the user reopens the Indexes and Tables dialog by editing the TOC
    And checks Outline and clicks OK
    Then a TOC is inserted
    And the 3 paragraphs are in the TOC
