# Csoport: 52
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Cell Properties Modification

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify that text cell properties can be applied/modified
    When input a <value> into one cell, then select the cell
    And enter 'Format Cells' dialog and activate Numbers tab
    Then category should be <defaultCategory>
    When change category to <category>
    And <actions>
    And click OK button
    Then <expectedResult>
    And undo several times, then redo several times
    And save and close file
    And open the file
    Then file should be saved properly

  Examples:
    | value      | defaultCategory | category | actions                                                      | expectedResult                        |
    | number     | General         | Date     | change to Date, then click OK                             | default date format should be applied properly |
    | number     | General         | Language  | change category, select an option from Language list, select an option from format list | specific format should be applied properly |
    | decimal    | General         | Percent   | change category to Percent                                 | default percent format should be applied properly |
