# Csoport: 62
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Pull down list height in text and cell properties

  Scenario: Verify pull down list heights in Format Cells dialog for cell properties
    Given a new spreadsheet is created
    And "Asian languages support" is enabled
    When the "Format Cells" dialog is opened
    And the "Font" tab page is selected
    Then the height of the 2 "Font" pull down lists is 7 rows
    And the height of the 2 "Size" pull down lists is 7 rows
    And the height of the 2 "Language" pull down lists is 7 rows
    When the "Font Effects" tab page is selected
    Then the height of the "Underlining" pull down list is 7 rows
    When the "Alignment" tab page is selected
    Then the height of the "Vertical" pull down list is 4 rows

  Scenario: Verify pull down list heights in Text properties sidebar
    Given a new spreadsheet is created
    And "Asian languages support" is enabled
    And some text is entered
    And the "Format Cells" dialog has been checked for pull down list heights
    When the "Text properties" sidebar is checked
    Then all pull down lists' height and scroll bar are right
