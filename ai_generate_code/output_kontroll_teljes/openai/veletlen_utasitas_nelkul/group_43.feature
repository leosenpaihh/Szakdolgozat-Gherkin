# Csoport: 43
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-1997_Animation-Extrance-Flip_Effect.html
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html

Feature: Misc Usability Enhancements and Animation Effects

  Background:
    Given a user has access to the necessary sample documents

  Scenario: Height of Pull down Lists Text Properties
    When the user creates a new spreadsheet
    And enables 'Aisan languages support'
    And inputs some text and opens the 'Format Cells' dialog
    And switches to 'Font' tab page
    Then the height of the 2 'Font' pull down lists is 7 rows
    And checks the 2 'Size' pull down lists
    Then the height of the 2 pull down lists is 7 rows
    And checks the 2 'Language' pull down lists
    Then the height of the 2 pull down lists is 7 rows
    And switches to 'Font Effects' tab page
    And checks 'Underlining' pull down list
    Then the height of the pull down list is 7 rows
    And repeats the checks with the 'Text properties' sidebar
    Then all pull down lists' height and scroll bar are correct

  Scenario: Check OOXML support for Flip Effect Entrance Animation
    When the user opens the sample document FFCMS2007FFCSD_Animation_Flip0010.pptx in MS PowerPoint 2007
    And plays it by main menu or presses F5
    Then the animation effect is displayed
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it by main menu or presses F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML support for Lighten Basic Emphasis Animation
    When the user opens the sample document FFCMS2007FFCSD_Animation_Lighten0010.pptx in MS PowerPoint 2007
    And plays it by main menu or presses F5
    Then the animation effect is displayed
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it by main menu or presses F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify Built-in TOC styles in AOO
    When the user checks the TOC in the first page
    And compares it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    And the jump function works well, meaning Ctrl+Click on TOC entry jumps to the corresponding main content
    When the user updates the TOC
    Then the TOC after update is the same as before the update
