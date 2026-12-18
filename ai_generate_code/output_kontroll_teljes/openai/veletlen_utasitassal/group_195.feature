# Csoport: 195
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: Sort Options and Document Functions

  Background:
    Given the application is launched
    And a sc document is created

  Scenario Outline: Verify sorting and document functionality
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                       | expected_result                                            |
      | Input some data.                                                                                           | Sort dialog pops up.                                      |
      | Select an item in 'Sort by' list and choose 'Ascending'.                                                  | Verify data is sorted by the selected item ascending and case sensitively. |
      | Undo * Redo for several times.                                                                              | Work correctly.                                          |
      | Move focus to another sheet then select a cell range.                                                      | A named range is created.                                 |
      | Set focus to the original data.                                                                             |                                                          |
      | Select an item in 'Sort by' list and choose 'Ascending'.                                                  | Verify data is sorted by the selected item ascending and case sensitively. |
      | Undo * Redo for several times.                                                                              | Work correctly.                                          |
      | Save and close document.                                                                                   |                                                          |
      | Reopen document.                                                                                            | Verify data sort is not lost.                            |

Feature: OOXML Animation Effect Verification

  Background:
    Given an apache.org account is available for accessing the sample document

  Scenario: Verify animation effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_55.pptx in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then It displays animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
