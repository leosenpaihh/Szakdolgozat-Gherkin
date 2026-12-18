# Csoport: 52
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Cell Properties Modification for Numbers

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify that text cell properties can be applied/modified properly - <property_type>
    When <action_1>
    And <action_2>
    And <action_3>
    And <action_4>
    And <action_5>
    And <action_6>
    And <action_7>
    And <action_8>
    And <action_9>
    And <action_10>
    And <action_11>
    And <action_12>
    Then <expected_result_1>
    And <expected_result_2>
    
  Examples:
    | property_type | action_1                                                        | action_2                                                                           | action_3                                                                   | action_4                                               | action_5                                                             | action_6                                                                    | action_7                                                       | action_8                                         | action_9                                               | action_10                          | action_11                          | expected_result_1                    | expected_result_2                               |
    | Numbers - Date | Input a number into one cell, then select the cell           | Enter 'Format Cells' dialog and active Numbers tab                                  | Change category to Date                                                   | Click OK button                                    | Repeat steps 3 to 5 several times, select some other options in Format list | Input a number into another cell, then repeat steps 3 to 5               | Select the two cells mentioned in steps 2 and 7      | Enter 'Format Cells' dialog and active Numbers tab | Change category to Date, and specify a format, then click OK button  | Undo several times, then redo several times | Save and close file                | Open the file                      | Default date format should be applied properly | File should be saved properly                   |
    | Numbers - Language | Input a decimal into one cell, then select the cell | Enter 'Format Cells' dialog and active Numbers tab                                   | Change category                                                         | Select an option from Language list             | Select an option from format list                                 | Repeat steps 5 and 6 several times                         | Repeat steps 4 to 7 several times                 | Click OK button                                       | Repeat steps 2 to 9 several times             | Undo several times, then redo several times | Save and close file              | Open the file                      | Specific format should be applied properly  | File should be saved properly                   |
    | Numbers - Percent | Input a decimal into one cell, then select the cell | Enter 'Format Cells' dialog and active Numbers tab                                   | Change category to Percent                                              | Click OK button                                    | Repeat steps 3 to 5 several times, select some other options in Format list | Input a decimal into another cell, then repeat steps 3 to 5                 | Select the two cells mentioned in steps 2 and 7      | Enter 'Format Cells' dialog and active Numbers tab | Change category to Percent, and specify a format, then click OK button  | Undo several times, then redo several times | Save and close file                | Open the file                      | Specific percent format should be applied properly | File should be saved properly                   |
