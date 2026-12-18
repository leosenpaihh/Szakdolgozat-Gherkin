# Csoport: 40
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html

Feature: Text Formatting and Animation in AOO

  Scenario Outline: Apply Bullets from menu
    Given <step1>
    When <step2>
    Then <expectedResult1>
    And <step3>
    Then <expectedResult2>
    And <step4>
    Then <expectedResult3>
    And <step5>
    Then <expectedResult4>
    And <step6>
    Then <expectedResult5>

    Examples:
      | step1                                             | step2                                                     | expectedResult1                                    | step3                                      | expectedResult2                                   | step4                            | expectedResult3                                     |
      | New a Text Document                               | Move cursor in one paragraph, select menu Format-)Bullets and Numbering-)Bullets tab | The Bullets style is applied to the paragraph     | Select multi paragraph, apply Bullets   | The Bullets style is applied to the paragraphs      | Apply different Bullets to other paragraphs | The Bullets styles are applied to the paragraphs |

  Scenario Outline: Animation Emphasis Basic Blast Effect
    Given <step1>
    When <step2>
    Then <expectedResult1>
    And <step3>
    Then <expectedResult2>
    And <step4>
    Then <expectedResult3>

    Examples:
      | step1                                             | step2                                   | expectedResult1                                | step3                                  | expectedResult2                                     | step4                          | expectedResult3                               |
      | Open the sample document                          | Play it by main menu (or press F5)    | It can be opened successfully                  | Open it in AOO                         | It displays same between MS PowerPoint and AOO Impress  |

  Scenario Outline: Graphic Bullet Export Multilevel
    Given <step1>
    When <step2>
    Then <expectedResult1>
    And <step3>
    Then <expectedResult2>
    And <step4>
    Then <expectedResult3>
    And <step5>
    Then <expectedResult4>
    And <step6>
    Then <expectedResult5>
    And <step7>
    Then <expectedResult6>

    Examples:
      | step1                                             | step2                                                       | expectedResult1                                  | step3                                                 | expectedResult2                             | step4                               | expectedResult3                          | step5                          | expectedResult4                                |
      | open the sample file with AOO                    | go to page 6, insert some text between two line text      | can open it and all bullets display well        | select some different level graphic bullet and modify it | can modify it successfully                  | select some different level graphic bullet and delete it | can delete successfully        | undo all previous steps, then redo all previous steps | undo/redo ok                                 | save the sample file in *.doc type, then reopen it with AOO | can reopen it and all graphic bullet display well.   | close the sample file and reopen it with MS word 2003 | can reopen it and all graphic bullet display well.  |

  Scenario Outline: Extend Text Cell Properties Numbers Format code Color
    Given <step1>
    When <step2>
    Then <expectedResult1>
    And <step3>
    Then <expectedResult2>
    And <step4>
    Then <expectedResult3>
    And <step5>
    Then <expectedResult4>
    And <step6>
    Then <expectedResult5>
    And <step7>
    Then <expectedResult6>
    And <step8>
    Then <expectedResult7>
    And <step9>
    Then <expectedResult8>
    And <step10>
    Then <expectedResult9>
    And <step11>
    Then <expectedResult10>
    And <step12>
    Then <expectedResult11>
    And <step13>
    Then <expectedResult12>

    Examples:
      | step1                               | step2                                      | expectedResult1                               | step3                                            | expectedResult2                                       | step4                          | expectedResult3                        | step5                         | expectedResult4                          | step6                       | expectedResult5                                      | step7          | expectedResult6                        |
      | New a spreadsheet                  | Enter a decimal into one cell, then select the cell | New spreadsheet is created                    | Enter 'Format Cells' dialog and active Numbers tab. | Category should be General as default, and Format code field is disabled | Change category      | Category is changed, default format in format list is selected | Enter your format code into Format code field | Customized format code is entered, and preview updates properly | Make sure the customized format code is not duplicated | New format is added into format list of related category | Click OK button | New format should be properly applied. |
  
  Scenario Outline: Sort Options Custom sort order Predefined in preferences
    Given <step1>
    When <step2>
    Then <expectedResult1>
    And <step3>
    Then <expectedResult2>
    And <step4>
    Then <expectedResult3>
    And <step5>
    Then <expectedResult4>
    And <step6>
    Then <expectedResult5>
  
    Examples:
      | step1                                              | step2                             | expectedResult1                                    | step3                        | expectedResult2                                      | step4                     | expectedResult3                                      | step5                                | expectedResult4                  |
      | Launch application then create a sc document.    | Input some data.                 | Sort dialog pops up                                | Select an item in 'Sort by' list and choose 'Ascending'. | Verify data is sorted by the selected item ascending in alphabet order | Undo * Redo for several times.    | Work correctly                                          | Save and close document.    | Verify data sort is not lost.
