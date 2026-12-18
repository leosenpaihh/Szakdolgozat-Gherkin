# Csoport: 62
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Height of Pull Down Lists Text Properties

  Scenario: Check height of pull down lists in Format Cells dialog and Text properties sidebar
    Given a new spreadsheet document is created
    And Asian language support is enabled
    And some texts are entered
    When the Format Cells dialog is opened
    And the Font tab page is selected
    Then the height of the two Font pull down lists is 7 rows
    And the height of the two Size pull down lists is 7 rows
    And the height of the two Language pull down lists is 7 rows
    When the Font Effects tab page is selected
    Then the height of the Underlining pull down list is 7 rows
    When the same checks are repeated with the Text properties sidebar
    Then all pull down lists height and scroll bar are correct

Feature: Height of Pull Down Lists Text and Cell Properties

  Scenario: Check height of pull down lists in Format Cells dialog with Asian language support
    Given a new spreadsheet document is created
    And Asian languages support is enabled from Tools Options Show UI elements for East Asian writings
    When the Format Cells dialog is opened
    And the Font tab page is selected
    Then the height of the two Font pull down lists is 7 rows
    And the height of the two Size pull down lists is 7 rows
    And the height of the first Language pull down list is 7 rows
    When the Font Effects tab page is selected
    Then the height of the Underlining pull down list is 7 rows
    When the Alignment tab page is selected
    Then the height of the Vertical pull down list is 4 rows
    When the same checks are repeated with the Text properties sidebar
    Then all pull down lists height and scroll bar are correct
