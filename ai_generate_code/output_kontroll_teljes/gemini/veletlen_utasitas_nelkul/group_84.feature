# Csoport: 84
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-10_Rename_Sheet_name.html
# Teszt: AOOTest-168_PureText-Hidden.html

Feature: Chart Context Menu Axis Functionality
  Scenario: Test context menu can work well when select Axis
    Given a new spreadsheet document is created with data and a chart
    And all chart elements including title, grid, and data series are enabled
    When I select the X or Y axis
    And I right click the mouse
    Then the context menu should display
    When I select Format Axis
    Then the Axis dialog should pop up
    When I make changes and click OK
    Then the changes should be applied correctly
    When I select Create Major Grid
    Then the grid should be created correctly
    When I select Format Major Grid
    Then the Format Major Grid dialog should pop up
    When I select Create Axis Title
    Then the axis title should be created
    And the Create Axis Title option should be removed from the context menu
    When I select Create Minor Grid
    Then the Minor Grid should be created
    And Format Minor Grid should be added to the context menu
    When I select Format Minor Grid
    Then the Minor Grid dialog should pop up
    And the settings should be applied correctly

Feature: TOC Settings Manually Added Modified TOC Entry
  Scenario Outline: Verify TOC preservation in AOO and MS Word
    Given I start AOO and open sample file <sample_file>
    Then the TOC should match the version in MS Word 2003
    When I save the file as <format>
    And I close and reopen the saved file in AOO
    Then the TOC should be preserved
    When I reopen the saved file in MS Word 2003
    Then the TOC should display correctly
    Examples:
      | sample_file | format |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 | DOC |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 | ODT |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 | DOC |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 | ODT |

Feature: Animation Emphasis Basic Line Color Effect
  Scenario: Check OOXML support with Line Color Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx is opened in MS PowerPoint 2007
    When I play the animation in MS PowerPoint
    And I open the same document in AOO
    Then it should open successfully
    When I play the animation in AOO Impress
    Then it should display the same effect as MS PowerPoint

Feature: Rename Sheet Name
  Scenario: Rename sheet name and save document
    Given a new spreadsheet document is created
    When I select a sheet and rename it
    And I save the document
    And I reopen the document
    Then the sheet name should reflect the changes made

Feature: Pure Text Hidden Effect
  Scenario: Set text hidden and verify persistence
    Given I have a new writer document
    When I input text and set the hidden effect
    And I save the document as ODT, close and reopen
    Then the hidden effect should be preserved
    When I save the document as DOC, close and reopen
    Then the hidden effect should be preserved
    And I close AOO successfully
