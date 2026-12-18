# Csoport: 84
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-10_Rename_Sheet_name.html
# Teszt: AOOTest-168_PureText-Hidden.html

Feature: Chart Context Menu and TOC Entry Management

  Background:
    Given the application is open

  Scenario Outline: Chart context menu operations on axis and grids
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select <axis>
    Then <axis> is selected correctly
    When Right click mouse
    Then Pop up context menu appears
    When Select <action>
    Then <dialog> dialog is pop up
    When Make some changes and click OK
    Then Changes applied correctly
    When Repeat step 3 and 4
    Then <additional checks>
    
    Examples:
      | axis          | action               | dialog          | additional checks                          |
      | X or Y axis   | Format Axis         | X Axis         |                                          |
      | Major Grid    | Create Major Grid    |                 | Grid created correctly                     |
      | Major Grid    | Format Major Grid    |                  |                                          |
      | Axis Title    | Create Axis Title    |                  | Axis title created correctly               |
      | Minor Grid    | Create Minor Grid    |                  | Minor Grid is created                      |
      | Minor Grid    | Format Minor Grid    |                  | Pop up Minor Grid dialog                   |

  Scenario Outline: TOC entry management
    Given Start AOO and open sample file <file>
    Then Sample file was opened successfully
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
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

    Examples:
      | file                                         |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 |

  Scenario: Check OOXML support for animation in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx in MS PowerPoint 2007
    When Play it by main menu or press F5
    Then animation effect is displayed
    Given Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Rename sheet name in a spreadsheet
    Given New a spreadsheet document
    Then The spreadsheet document created successfully
    When Select a sheet, then rename the sheet name
    Then The sheet name renamed successfully
    When Save the document
    Then Save successfully
    When Reopen the saved document, verify the sheet name
    Then Open the document successfully, the sheet name should be the same as changed name

  Scenario: Test set text hidden in text documents
    Given New a writer document
    Then New successfully
    When Input some text and set hidden effect for the text
    Then Setting successfully
    When Save to odt, close and reopen to check the hidden effect
    Then Same with setting in step 2
    When Save to doc, close and reopen to check the hidden effect
    Then Same with setting in step 2
    When Close AOO
    Then Close successfully
