# Csoport: 65
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: AOOTest-1959 Animation Entrance Color Typewriter Effect
  Scenario: Check OOXML MS PowerPoint support with Color Typewriter Effect Entrance Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-345 Sort Options Include Formats
  Scenario: Sort data with formats included
    Given the application is launched and a sc document is created
    And some data including format is input, for example data with different Currency setting
    When Units is selected in Sort by list and Ascending is chosen
    Then the sort dialog pops up
    And data is sorted by the selected item ascending and includes its format
    When Undo and Redo are performed several times
    Then it works correctly
    When the original data is copied to another sheet
    And Units is selected in Sort first by list and Ascending is chosen
    Then data is sorted by the selected item ascending and without its format
    When Undo and Redo are performed several times
    Then it works correctly
    When the document is saved and closed
    And the document is reopened
    Then data sort is not lost

Feature: AOOTest-66 TOC Settings Built-In Format Modern
  Scenario: Verify Built-in TOC styles match MS Word 2003 Modern style
    Given the sample file is available
    When the TOC in the first page is checked and compared with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    And the jump function works well, so Ctrl+Click on a TOC entry can jump to corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update
