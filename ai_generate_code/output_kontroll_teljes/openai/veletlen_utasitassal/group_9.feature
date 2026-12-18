# Csoport: 9
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-175_PureText-Font_Size.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1935_Animation-Extrance-Appear_Effect.html
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html

Feature: Excel and Document Operations

  Background:
    Given the application is launched

  Scenario Outline: Test Excel functionalities
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                         | expected_result                                                                                                      |
      | "Open excel sample file 'wildcard_countif.xls' with AOO."                                                   | "Sample file should be loaded successfully."                                                                         |
      | "Check actual results."                                                                                       | "Formulas with wildcard '*'; '?'; '~' can work correctly as expected result."                                        |
      | "Edit and save as Excel file, then open the sample file in excel."                                          | "Operation successfully."                                                                                             |
      | "Open this excel file in AOO and save as ODS file, then load it in symphony."                              | "Not support for now."                                                                                               |
      | "Open this ods file in AOO and save as Excel file again, then load it in excel."                           | "File should be saved successfully and no change when load it in excel."                                            |

  Scenario Outline: Verify Auto Text functionality
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                         | expected_result                                                                                                      |
      | "New a SW"                                                                                                   | ""                                                                                                                  |
      | "Select menu Edit-)Auto Text"                                                                                | "The Auto Text dialog pops up"                                                                                      |
      | "Select a Category in the list, click Auto Text button"                                                     | "The context menu is "                                                                                               |
      | "Select an Auto Text entry in the list, click Auto Text button"                                             | "The context menu is "                                                                                               |
      | "Switch between Category and Auto Text entry, check the context menu of Auto Text button"                   | "The context menu is correct"                                                                                        |

  Scenario Outline: Test graphic bullet export options
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                         | expected_result                                                                                                      |
      | "Create a new writer document, and create several paragraphs, apply bullets from toolbar 'Bullets On/Off'."| "The document, paragraphs, bullets can be successfully created"                                                     |
      | "Select paragraphs at different level, change their default bullets."                                        | "Different graphic bullets are correctly applied to paragraphs at different level"                                   |
      | "Insert a new paragraph between two paragraphs which have level 2 graphic bullets."                           | "Bullet will be added automatically beyond this text"                                                               |
      | "Select level 3 graphic bullet and modify it to other format graphic bullet."                                | "Can modify it successfully"                                                                                         |
      | "Select level 4 graphic bullet and delete it."                                                               | "Can delete successfully"                                                                                           |
      | "Promote 2 times on level 2 graphic bullet and Demote 2 times on level 4 graphic bullet."                    | "Level 2 graphic bullets will be the same with level 4 graphic bullets."                                            |
      | "Undo all previous steps then redo all previous steps."                                                     | "Undo\\redo ok"                                                                                                     |
      | "Save the sample file to *.odt format then reload then save to *.doc format."                                | "Both the two formats can be opened and all graphic bullet display well."                                           |
      | "Close the sample file and reopen it with MS Word 2003."                                                    | "Can reopen it and all graphic bullet display well."                                                                |

  Scenario Outline: Test font size functionality
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                         | expected_result                                                                                                      |
      | "new a writer document"                                                                                       | "new successfully"                                                                                                   |
      | "input some text, and set font size for the text"                                                           | "setting successfully"                                                                                               |
      | "save to odt, close and reopen to check the font size"                                                      | "same with setting in step 2"                                                                                       |
      | "save to doc, close and reopen to check the font size"                                                      | "same with setting in step 2"                                                                                       |
      | "close AOO"                                                                                                   | "close successfully"                                                                                                 |

  Scenario Outline: Verify sorting options
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                         | expected_result                                                                                                      |
      | "Launch application then create a sc document."                                                              | ""                                                                                                                  |
      | "Input some words which the first letter is upper-case and lower-case."                                      | "Sort dialog pops up."                                                                                              |
      | "Select an item in 'Sort by' list and choose 'Ascending'."                                                  | "Verify data is sorted by the selected item ascending and case sensitively."                                       |
      | "Undo * Redo for several times."                                                                               | "Work correctly."                                                                                                   |
      | "Save and close document."                                                                                     | ""                                                                                                                  |
      | "Reopen document."                                                                                            | "Verify data sort is not lost."                                                                                    |
      | "Select the data and click Data-)Sort again."                                                                | ""                                                                                                                  |
      | "In Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK."                | "Verify data is sorted first by the selected item ascending then sorted by selected item in descending."           |
      | "Click Data-)Sort."                                                                                            | "Verify data is sorted first by the selected item ascending then sorted by selected item in descending."           |
      | "Undo * Redo."                                                                                                | "Work correctly."                                                                                                   |
      | "Save and close document."                                                                                     | ""                                                                                                                  |
      | "Reopen document."                                                                                            | "Verify data sort is not lost."                                                                                    |

  Scenario Outline: Test animation support
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                         | expected_result                                                                                                      |
      | "Open the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx in MS PowerPoint 2007."           | ""                                                                                                                  |
      | "Open it in AOO"                                                                                            | "It can be opened successfully"                                                                                     |
      | "Play it by main menu (or press F5)"                                                                       | "It displays same between MS PowerPoint and AOO Impress"                                                          |

  Scenario Outline: Check Appear Effect
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                         | expected_result                                                                                                      |
      | "Open the sample document FFCMS2007FFCSD_Animation_Appear0010.pptx in MS PowerPoint 2007."               | ""                                                                                                                  |
      | "Open it in AOO"                                                                                            | "It can be opened successfully"                                                                                     |
      | "Play it by main menu (or press F5)"                                                                       | "It displays same between MS PowerPoint and AOO Impress"                                                          |
