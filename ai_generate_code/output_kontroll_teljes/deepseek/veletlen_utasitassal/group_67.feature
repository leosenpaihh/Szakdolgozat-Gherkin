# Csoport: 67
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html

Feature: TOC Creation from Index Marks

  Scenario: Create TOC without Index marks
    Given a new Text Document is created
    And 3 paragraphs are input and entries are created for paragraphs 1 to 3 via Insert - Indexes and Tables - Entries
    And Table of Content and Level are selected
    When the menu Insert - Indexes and Tables - Indexes and Tables - Index/Table tab is selected
    Then the Indexes and Tables dialog pops up
    When Index marks is unchecked and OK is clicked
    Then the TOC is inserted and paragraphs 1 to 3 are not in the TOC
    When the Indexes and Tables dialog is reopened by editing the TOC and Index marks is checked and OK is clicked
    Then the TOC is inserted and paragraphs 1 to 3 are in the TOC

  Scenario: Verify Fly In From Bottom-Right entrance animation effect in OOXML presentation
    Given the sample document FFCMS2007FFCSD_Animation_Fly0060.pptx is opened in MS PowerPoint 2007
    And the animation effect is played via main menu or F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played via main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress
