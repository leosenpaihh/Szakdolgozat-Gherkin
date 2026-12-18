# Csoport: 84
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-10_Rename_Sheet_name.html
# Teszt: AOOTest-168_PureText-Hidden.html

Feature: Apache OpenOffice Testing

  Scenario: AOOTest-722 Chart Context Menu Axis
    Given a new spreadsheet document with data and a chart
    And all chart elements are enabled
    When I select the X or Y axis
    And right click the mouse
    Then the context menu should display
    And I select Format Axis
    And I modify the axis settings and click OK
    Then the changes should be applied correctly
    When I select Create Major Grid
    Then the grid should be created
    When I select Format Major Grid
    Then the Format Major Grid dialog should pop up
    When I modify the grid settings and click OK
    Then the changes should be applied correctly
    When I select Create Axis Title
    Then the axis title should be created
    And the Create Axis Title option should be removed from the context menu
    When I select Create Minor Grid
    Then the Minor Grid should be created
    And Format Minor Grid should be added to the context menu
    When I select Format Minor Grid
    Then the Minor Grid dialog should pop up
    And I modify the settings and click OK
    Then the settings should be applied correctly

  Scenario Outline: AOOTest-77 TOC Settings for Manually Added or Modified TOC Entries
    Given I start AOO and open sample file <filename>
    Then the TOC in AOO should match the TOC in MS Word 2003
    When I save the document as <format>
    And I close and reopen the <format> file in AOO
    Then the TOC should be the same as the original
    When I reopen the <format> file in MS Word 2003
    Then the TOC should display correctly as in the original
    Examples:
      | filename | format |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 | DOC |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 | ODT |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 | DOC |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 | ODT |

  Scenario: AOOTest-1823 Check OOXML Line Color Basic Emphasis Animation
    Given I have the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx
    When I open the document in AOO Impress
    Then it should open successfully
    When I play the presentation
    Then it should display the same animation effect as in MS PowerPoint 2007

  Scenario: AOOTest-10 Rename Sheet Name
    Given a new spreadsheet document
    When I select a sheet and rename it
    And I save the document
    And I reopen the document
    Then the sheet name should reflect the change

  Scenario Outline: AOOTest-168 Test Hidden Text Effect
    Given a new writer document
    When I input text and set it to hidden
    And I save the document to <format>
    And I close and reopen the document
    Then the hidden text effect should be preserved
    Examples:
      | format |
      | odt    |
      | doc    |
