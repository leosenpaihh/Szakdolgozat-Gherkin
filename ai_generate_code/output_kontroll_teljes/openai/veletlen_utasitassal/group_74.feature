# Csoport: 74
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Outline Level Formatting in TOC

  Background:
    Given the following actions and expected results:
      | Action                                                                                     | Expected Result                                                       |
      | Start AOO and open sample file                                                            | Sample file was opened successfully.                                 |
      | Check the TOC in first page, and compare it with that in MS Word 2003.                   | - TOC in AOO is same as that in MS Word 2003                        |
      | Save it as DOC format                                                                      | Save as successfully.                                               |
      | Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.   | \xa0Same result as corresponding steps                               |
      | Reopen the new saved DOC file in MS Word 2003.                                           | - TOC display well, same as original doc file in MS Word 2003      |
      | Open original sample file in AOO writer                                                   | Sample file was opened successfully.                                 |
      | Save it as ODT format. Close and reopen the new saved ODT file in AOO.                   | - TOC in AOO is same as that in MS Word 2003                        |

  Scenario Outline: Verify TOC for Outline-level formatting
    Given the action <Action>
    Then I expect <Expected Result>

    Examples:
      | Action                                                                                     | Expected Result                                                       |
      | Start AOO and open sample file                                                            | Sample file was opened successfully.                                 |
      | Check the TOC in first page, and compare it with that in MS Word 2003.                   | - TOC in AOO is same as that in MS Word 2003                        |
      | Save it as DOC format                                                                      | Save as successfully.                                               |
      | Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.   | \xa0Same result as corresponding steps                               |
      | Reopen the new saved DOC file in MS Word 2003.                                           | - TOC display well, same as original doc file in MS Word 2003      |
      | Open original sample file in AOO writer                                                   | Sample file was opened successfully.                                 |
      | Save it as ODT format. Close and reopen the new saved ODT file in AOO.                   | - TOC in AOO is same as that in MS Word 2003                        |

Feature: Chart Context Menu for Data Series

  Background:
    Given the following actions and expected results:
      | Action                                                                                     | Expected Result                                    |
      | New a sc document, input some data and create a chart                                      |                                                    |
      | Add chart title, grid, data series etc (All chart element should be enable)               |                                                    |
      | Select data series                                                                           | Chart area is select correctly.                   |
      | Right click mouse                                                                           | Pop up context menu.                              |
      | Select Create Trend Line                                                                    | Pop Up trend Line dialog.                         |
      | Make some change and click Ok                                                               | Trend line is created for this data series.      |
      | Select this data series again and click right mouse                                         | Pop up context menu, Format Trend Line and Delete Trend Line is added. |
      | Select Create Trend Line Equation                                                            | A equation is created.                            |
      | Repeat step 7                                                                               | Pop up context menu.                              |
      | Select Create Mean Value Line                                                                | Mean Value line is added.                         |
      | Repeat step 7                                                                               | Pop up context menu.                              |
      | Select Format Mean Value Line                                                                 | Pop up dialog.                                    |
      | Make some change and click ok                                                                | Setting is applied.                               |
      | Repeat step 7                                                                               |                                                    |
      | Select Create Y Error Bars                                                                    | Pop up dialog.                                    |
      | Make some change and click Ok                                                                | Setting applied correctly.                         |
      | Repeat step 7                                                                               | Pop Up context menu.                              |
      | Select Format Y Error Bars                                                                    | Pop up Error bars dialog.                         |
      | Make some changes and click Ok                                                                | Changes applied correctly.                        |
      | Repeat step 7, from context menu select Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively | Could delete successfully.                        |
      | Manual                                                                                        | Importance:                                       |

  Scenario Outline: Test context menu with Data Series
    Given the action <Action>
    Then I expect <Expected Result>

    Examples:
      | Action                                                                                     | Expected Result                                    |
      | New a sc document, input some data and create a chart                                      |                                                    |
      | Add chart title, grid, data series etc (All chart element should be enable)               |                                                    |
      | Select data series                                                                           | Chart area is select correctly.                   |
      | Right click mouse                                                                           | Pop up context menu.                              |
      | Select Create Trend Line                                                                    | Pop Up trend Line dialog.                         |
      | Make some change and click Ok                                                               | Trend line is created for this data series.      |
      | Select this data series again and click right mouse                                         | Pop up context menu, Format Trend Line and Delete Trend Line is added. |
      | Select Create Trend Line Equation                                                            | A equation is created.                            |
      | Repeat step 7                                                                               | Pop up context menu.                              |
      | Select Create Mean Value Line                                                                | Mean Value line is added.                         |
      | Repeat step 7                                                                               | Pop up context menu.                              |
      | Select Format Mean Value Line                                                                 | Pop up dialog.                                    |
      | Make some change and click ok                                                                | Setting is applied.                               |
      | Repeat step 7                                                                               |                                                    |
      | Select Create Y Error Bars                                                                    | Pop up dialog.                                    |
      | Make some change and click Ok                                                                | Setting applied correctly.                         |
      | Repeat step 7                                                                               | Pop Up context menu.                              |
      | Select Format Y Error Bars                                                                    | Pop up Error bars dialog.                         |
      | Make some changes and click Ok                                                                | Changes applied correctly.                        |
      | Repeat step 7, from context menu select Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively | Could delete successfully.                        |
      | Manual                                                                                        | Importance:                                       |
