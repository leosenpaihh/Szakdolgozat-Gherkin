# Csoport: 67
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html

Feature: Create and validate Table of Contents

  Background: 
    Given a document with multiple paragraphs

  Scenario: Insert Table of Content with Index marks
    When the user creates a new text document
    And inputs 3 paragraphs
    And creates entries for paragraph 1*3 by inserting Indexes and Tables Entries
    And selects Table of Content and Level
    Then the Indexes and Tables dialog pops up
    And the user checks off Index marks and clicks OK
    Then the TOC is inserted and paragraph 1*3 are not in the TOC
    When the user reopens the Indexes and Tables dialog by editing the TOC
    And checks on Index marks and clicks OK
    Then the TOC is inserted and paragraph 1*3 are in the TOC

Feature: Validate Fly In From Bottom-Right Effect in AOO

  Background: 
    Given a sample document of type FFCMS2007FFCSD_Animation_Fly0060.pptx

  Scenario: Check OOXML support for Fly In From Bottom-Right Effect
    When the user opens the sample document in MS PowerPoint 2007
    And plays it by main menu or presses F5
    Then the animation effect is displayed
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays it by main menu or presses F5
    Then it displays the same animation effect as in MS PowerPoint
