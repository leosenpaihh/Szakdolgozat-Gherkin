# Csoport: 138
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Text Cell Properties for Numbers  

  Background:  
    Given a new spreadsheet  

  Scenario Outline: Verify text cell properties for numbers  
    When <action>  
    Then <expected result>  

  Examples:  
    | action                                                                                      | expected result                                                                      |  
    | Input numbers (including positive, negative, whole number, decimal, etc.) into some cells, then select the cells. |                                                                                       |  
    | Enter 'Format Cells' dialog, and active Numbers tab.                                     | Category should be General by default, and Negative numbers red check box should be disabled.                    |  
    | Change category several times.                                                           | Negative numbers red check box is enabled only when category is Number, Percent or Currency.                    |  
    | Change category to Number, Percent or Currency.                                          | Category is changed, default format in format list is selected, and Negative numbers red check box is enabled. |  
    | Check on Negative numbers red check box.                                                 | Check box is checked, and preview in preview field should update properly.                                    |  
    | Click OK button.                                                                          | Specified number format should be applied properly, negative should display in red.                           |  
    | Select some of the cells, and check off Negative numbers red check box in dialog.        | Selected negative should display in default color.                                                                       |  
    | Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).   | Ditto.                                                                                                            |  
    | Undo several times, then redo several times.                                             | Undo and redo should perform properly.                                                                               |  
    | Save and close file.                                                                      |                                                                                        |  
    | Open the file.                                                                            | File should be saved properly.                                                                                     |  

  Scenario Outline: Verify thousands separator for text cell properties  
    When <action>  
    Then <expected result>  

  Examples:  
    | action                                                                                     | expected result                                                                      |  
    | Input numbers into some cells, then select the cells.                                    |                                                                                       |  
    | Enter 'Format Cells' dialog, and active Numbers tab.                                     | Category should be General by default, and Thousands separator check box should be disabled. |  
    | Change category several times.                                                            | Thousands separator check box is enabled only when category is Number, Percent or Currency.                      |  
    | Change category to Number, Percent or Currency.                                          | Category is changed, default format in format list is selected, and Thousands separator check box is enabled. |  
    | Check on Thousands separator check box.                                                  | Check box is checked, preview in preview field should update properly.                                   |  
    | Click OK button.                                                                          | Specified number format should be applied properly, proper separator is inserted between thousands.         |  
    | Select some of the cells, and check off Thousands separator check box in dialog.         | Separators should not be removed.                                                                                        |  
    | Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).  | Ditto.                                                                                                            |  
    | Undo several times, then redo several times.                                             | Undo and redo should perform properly.                                                                               |  
    | Save and close file.                                                                      |                                                                                        |  
    | Open the file.                                                                            | File should be saved properly.                                                                                     |
