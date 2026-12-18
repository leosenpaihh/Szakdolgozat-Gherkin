# Csoport: 43
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-1997_Animation-Extrance-Flip_Effect.html
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html

Feature: Miscellaneous Usability and Compatibility Enhancements

  Scenario: AOOTest-272 Verify height of pull-down lists in Text Properties
    Given a new spreadsheet document
    And Asian languages support is enabled
    When I input some texts and open the Format Cells dialog
    And I switch to the Font tab page
    Then the height of the 2 Font pull down lists is 7 rows
    And the height of the 2 Size pull down lists is 7 rows
    And the height of the 2 Language pull down lists is 7 rows
    When I switch to the Font Effects tab page
    Then the height of the Underlining pull down list is 7 rows
    When I repeat the checks with the Text properties sidebar
    Then all pull down lists height and scroll bars are correct

  Scenario: AOOTest-1997 Check OOXML Flip Effect Entrance Animation support
    Given the sample document FFCMS2007FFCSD_Animation_Flip0010.pptx from svn
    When I open it in AOO
    Then it can be opened successfully
    When I play the presentation
    Then it displays the same animation between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1851 Check OOXML Lighten Basic Emphasis Animation support
    Given the sample document FFCMS2007FFCSD_Animation_Lighten0010.pptx from svn
    When I open it in AOO
    Then it can be opened successfully
    When I play the presentation
    Then it displays the same animation between MS PowerPoint and AOO Impress

  Scenario: AOOTest-67 Verify Built-in TOC styles from Template
    Given a TOC sample file
    When I check the TOC in the first page
    Then the TOC in AOO is same with that in MS Word 2003
    And Ctrl+Click on TOC entry jumps to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update
