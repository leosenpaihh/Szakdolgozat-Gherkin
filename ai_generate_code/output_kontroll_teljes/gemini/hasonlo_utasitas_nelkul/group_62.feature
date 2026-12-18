# Csoport: 62
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Misc Usability Enhancements - Height of Pull-down Lists

Scenario: Verify height of pull-down lists in Text Properties
  Given a new Spreadsheet document
  And Asian languages support is enabled
  When I input some texts and open the Format Cells dialog
  And I switch to the Font tab page
  Then the 2 Font pull down lists have a height of 7 rows
  And the 2 Size pull down lists have a height of 7 rows
  And the 2 Language pull down lists have a height of 7 rows
  And switching to the Font Effects tab page, the Underlining pull down list has a height of 7 rows
  And repeating these steps with the Text properties sidebar, all pull down lists height and scroll bars are correct

Scenario: Verify height of pull-down lists in Text and Cell Properties
  Given a new Spreadsheet document
  And Asian languages support is enabled from Tools-Option-Show UI elements for East Asian writings
  When I open the Format Cells dialog
  And I switch to the Font tab page
  Then the 2 Font pull down lists have a height of 7 rows
  And the 2 Size pull down lists have a height of 7 rows
  And the first Language pull down list has a height of 7 rows
  And switching to the Font Effects tab page, the Underlining pull down list has a height of 7 rows
  And switching to the Alignment tab page, the Vertical pull down list has a height of 4 rows
  And repeating these steps with the Text properties sidebar, all pull down lists height and scroll bars are correct
  But for Linux platforms, skip verifying the Font and Size pull down lists
