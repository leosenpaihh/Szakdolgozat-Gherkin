# Csoport: 62
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Misc Usability Enhancements - Height of Pull down Lists - Text Properties and Cell Properties

  Scenario: AOOTest-272 - Check pull down list heights in text properties
    Given a new spreadsheet document is created
    And Asian languages support is enabled
    When some texts are entered and the Format Cells dialog is opened
    And the Font tab page is selected
    Then the 2 Font pull down lists have a height of 7 rows
    And the 2 Size pull down lists have a height of 7 rows
    And the 2 Language pull down lists have a height of 7 rows
    When the Font Effects tab page is selected
    Then the Underlining pull down list has a height of 7 rows
    When the same checks are repeated with the Text properties sidebar
    Then all pull down lists' height and scroll bar are right

  Scenario: AOOTest-271 - Check pull down list heights in text and cell properties with Asian languages support
    Given a new spreadsheet document is created
    And Asian languages support is enabled from Tools-Option-Show UI elements for East Asian writings
    When the Format Cells dialog is opened
    And the Font tab page is selected
    Then the 2 Font pull down lists have a height of 7 rows
    And the 2 Size pull down lists have a height of 7 rows
    And the first Language pull down list has a height of 7 rows
    When the Font Effects tab page is selected
    Then the Underlining pull down list has a height of 7 rows
    When the Alignment tab page is selected
    Then the Vertical pull down list has a height of 4 rows
    When the same checks are repeated with the Text properties sidebar
    Then all pull down lists' height and scroll bar are right
    And on Linux the Font and Size are not pull down lists so they are skipped

  Scenario Outline: AOOTest-271 - Verify pull down list heights on the Format Cells dialog tab pages
    Given a new spreadsheet document is created
    And Asian languages support is enabled from Tools-Option-Show UI elements for East Asian writings
    When the Format Cells dialog is opened
    And the <tab> tab page is selected
    Then the <list> pull down list has a height of <rows> rows

    Examples:
      | tab            | list         | rows |
      | Font           | Font         | 7    |
      | Font           | Size         | 7    |
      | Font           | Language     | 7    |
      | Font Effects   | Underlining  | 7    |
      | Alignment      | Vertical     | 4    |
