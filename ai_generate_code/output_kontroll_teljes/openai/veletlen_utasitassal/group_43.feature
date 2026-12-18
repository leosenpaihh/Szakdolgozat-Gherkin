# Csoport: 43
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-1997_Animation-Extrance-Flip_Effect.html
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html

Feature: Usability Enhancements and Animation Effects

  Background:
    Given a sample document available for testing

  Scenario Outline: Check pull down list heights for text properties
    When user enables 'Asian languages support'
    And user inputs some text and opens the 'Format Cells' dialog
    And user switches to the 'Font' tab page
    Then the height of the 'Font' pull down lists is 7 rows
    And the height of the 'Size' pull down lists is 7 rows
    And the height of the 'Language' pull down lists is 7 rows
    And user switches to the 'Font Effects' tab page
    Then the height of the 'Underlining' pull down list is 7 rows
    And user repeats the checks with the 'Text properties' sidebar
    Then all pull down lists' height and scroll bar are correct

  Examples: 
    | Step |
    | 1    |
  
  Scenario Outline: Check PowerPoint animation effects support
    When user opens the sample document <document> in MS PowerPoint 2007
    And user plays it using the main menu or presses F5
    Then the animation effect is displayed
    When user opens the same document in AOO
    Then it can be opened successfully
    When user plays it using the main menu or presses F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | document                                         |
    | FFCMS2007FFCSD_Animation_Flip0010.pptx          |
    | FFCMS2007FFCSD_Animation_Lighten0010.pptx       |

  Scenario: Verify Built-in TOC styles
    When user checks the TOC on the first page
    Then the TOC in AOO is the same as that in MS Word 2003
    And the jump function works correctly, allowing Ctrl+Click on TOC entries to jump to main content
    When user updates the TOC
    Then the TOC after update is the same as before update
