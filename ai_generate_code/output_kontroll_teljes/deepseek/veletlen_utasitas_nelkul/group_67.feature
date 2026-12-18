# Csoport: 67
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html

Feature: TOC creation from index marks and OOXML Fly In From Bottom-Right animation effect support

  Scenario: AOOTest-663 TOC - Create from - Index marks
    Given a new Text Document is created
    And 3 paragraphs are input and entries are created for paragraph 1*3 by Insert-Indexes and Tables-Entries, selecting Table of Content and Level
    When menu Insert-Indexes and Tables-Indexes and Tables-Index/Table tab is selected
    Then Indexes and Tables dialog pops up
    When Index marks is unchecked and OK is clicked
    Then TOC is inserted and paragraph 1*3 are not in the TOC
    When Indexes and Tables dialog is reopened by editing the TOC
    And Index marks is checked and OK is clicked
    Then TOC is inserted and paragraph 1*3 are in the TOC

  Scenario: AOOTest-2004 Animation-Extrance-Fly_In_From_Bottom-Right_Effect
    Given Check OOXML(MS PowerPoint) support with feature Fly In From Bottom-Right Effect Extrance Animation Effect in AOO
    When the sample document FFCMS2007FFCSD_Animation_Fly0060.pptx from svn is opened in MS PowerPoint 2007 and played by main menu or pressing F5
    Then animation effect is observed
    When it is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
