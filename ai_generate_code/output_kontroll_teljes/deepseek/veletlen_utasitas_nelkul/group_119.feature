# Csoport: 119
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html

Feature: Bullets and Animation Tests

  Scenario: Apply and remove bullets from toolbar
    Given New a Text Document
    And Input some paragraphs, make sure Context Sensitive bar is shown
    When Move cursor in one paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraph
    When Click Bullets icon from toolbar again
    Then The Bullets style is removed
    When Select multi paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraphs
    When Click Bullets icon from toolbar again
    Then The default Bullets styles are removed

  Scenario: Check OOXML support with Checkerboard Across Direction Effect Entrance Animation Effect
    Given Check OOXML(MS PowerPoint) support with feature Checkerboard Across Direction Effect Extrance Animation Effect in AOO
    And Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached: FFCMS2007FFCSD_Animation_Checkerboard0010.avi)
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
