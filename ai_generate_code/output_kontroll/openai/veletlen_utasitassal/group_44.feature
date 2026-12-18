# Csoport: 44
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1832_Column_with_table.html

Feature: Chart Context Menu and Data Point Functionality

  Scenario Outline: Interactions with Chart Data Point
    Given <action>
    When <actionOutcome>
    Then <expectedOutcome>

    Examples:
      | action                                                                                      | actionOutcome                                                    | expectedOutcome                                                       |
      | New a sc document, input some data and create a chart                                     | ''                                                             | ''                                                                   |
      | Add chart title, grid, data series etc (All chart element should be enable)               | ''                                                             | ''                                                                   |
      | Select chart data point                                                                      | Chart point is select correctly. Like below picture            | ''                                                                   |
      | Right click mouse                                                                           | Pop up context menu Like below picture.                        | (If chart is not 3D type, 3D view will not display)                 |
      | Select Format Data Point                                                                     | Data Point dialog is pop up                                     | ''                                                                   |
      | Make some setting on Data Point dialog and click ok                                        | Setting applied to select column correctly.                     | ''                                                                   |
      | Repeat step 3 and step 4                                                                     | ''                                                             | ''                                                                   |
      | Select Create Single Data Label                                                              | Data Label is created for the select data point                 | ''                                                                   |
      | Select the data point which select in step 3 again, right click mouse                     | Pop up context menu like below: check: There is               | ''                                                                   |
      | Select Format Single Data Label                                                              | Pop up below dialog                                             | ''                                                                   |
      | Make some changes and click oK                                                              | Setting is applied correctly                                     | ''                                                                   |
      | Repeat step 9                                                                                | ''                                                             | ''                                                                   |
      | Select Delete Single Data Label                                                               | Data Label deleted correctly                                     | ''                                                                   |
      | Repeat step 9                                                                                | ''                                                             | ''                                                                   |
      | Select Reset Data Point                                                                       | Data point ret correctly.                                       | ''                                                                   |
      | Manual                                                                                       | Importance:                                                    | ''                                                                   |

Feature: TOC Settings in MS Word and AOO

  Scenario Outline: Handling TOC in MS Word and AOO
    Given <action>
    When <actionOutcome>
    Then <expectedOutcome>

    Examples:
      | action                                                                                      | actionOutcome                                                     | expectedOutcome                                                      |
      | Start AOO and open sample file                                                             | Sample file was opened successfully.                            | ''                                                                  |
      | Check the TOC in first page, and compare it with that in MS Word 2003.                    | - TOC in AOO is same as that in MS Word 2003                   | ''                                                                  |
      | Save it as DOC format                                                                        | Save as successfully.                                           | ''                                                                  |
      | Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO. | Same result as corresponding steps                               | ''                                                                  |
      | Reopen the new saved DOC file in MS Word 2003.                                            | - TOC display well, same as original doc file in MS Word 2003  | ''                                                                  |
      | Open original sample file in AOO writer.                                                   | Sample file was opened successfully.                            | ''                                                                  |
      | Save it as ODT format. Close and reopen the new saved ODT file in AOO.                     | - TOC in AOO is same as that in MS Word 2003                   | ''                                                                  |

Feature: OOXML(MS Word) Underline Style Support in AOO

  Scenario Outline: Verify Character Styles in AOO and MS Word
    Given <action>
    When <actionOutcome>
    Then <expectedOutcome>

    Examples:
      | action                                                                                     | actionOutcome                             | expectedOutcome                              |
      | Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007 | ''                                       | ''                                          |
      | Open it in AOO                                                                           | It can be opened successfully             | ''                                          |
      | Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1 | It displays same between MS Word and AOO Writer | ''                                          |
