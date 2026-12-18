# Csoport: 44
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1832_Column_with_table.html

Feature: Chart Context Menu Interaction

  Background:
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario: Test context menu can work well when select chart data point
    When Select chart data point
    Then Chart point is select correctly
    When Right click mouse
    Then Pop up context menu
    And If chart is not 3D type, 3D view will not display
    When Select Format Data Point
    Then Data Point dialog is pop up
    When Make some setting on Data Point dialog and click ok
    Then Setting applied to select column correctly
    When Repeat step 3 and step 4
    When Select Create Single Data Label
    Then Data Label is created for the select data point
    When Select the data point which select in step 3 again, right click mouse
    Then Pop up context menu
    When Select Format Single Data Label
    Then Pop up dialog
    When Make some changes and click ok
    Then Setting is applied correctly
    When Repeat step 9
    When Select Delete Single Data Label
    Then Data Label deleted correctly
    When Repeat step 9
    When Select Reset Data Point
    Then Data point reset correctly


Feature: TOC Settings in MS Word

  Background:
    Given Start AOO and open sample file

  Scenario: Insert an empty TOC without any outline text
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003


Feature: OOXML Support for Underline Style

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check OOXML (MS Word) support with feature Underline style
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2
    Then It displays same between MS Word and AOO Writer
