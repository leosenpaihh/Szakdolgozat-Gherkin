# Csoport: 84
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-10_Rename_Sheet_name.html
# Teszt: AOOTest-168_PureText-Hidden.html

Feature: Chart context menu axis
  Scenario Outline: Test context menu functionality when selecting axis
    Given a new spreadsheet document with data and a chart
    And chart elements are enabled with title, grid, and data series
    When I select the <axis> axis
    And I right-click the mouse
    Then the context menu pops up
    When I select "<menu_option>"
    Then the appropriate dialog or action occurs
    When I make changes and click OK
    Then changes are applied correctly

    Examples:
      | axis   | menu_option           |
      | X Axis | Format Axis           |
      | Y Axis | Format Axis           |
      | X Axis | Create Major Grid     |
      | Y Axis | Create Major Grid     |
      | X Axis | Format Major Grid     |
      | Y Axis | Format Major Grid     |
      | X Axis | Create Axis Title     |
      | Y Axis | Create Axis Title     |
      | X Axis | Create Minor Grid     |
      | Y Axis | Create Minor Grid     |
      | X Axis | Format Minor Grid     |
      | Y Axis | Format Minor Grid     |

  Scenario: Create axis title removes option from context menu
    Given a chart with axis title created
    When I right-click the selected axis
    Then the Create Axis Title option is removed from context menu

  Scenario: Create minor grid adds format option to context menu
    Given a chart with minor grid created
    When I right-click the selected axis
    Then the Format Minor Grid option is added to context menu

Feature: TOC settings manually added modified entries
  Background:
    Given the sample file TOCSettings-ManuallyAddedModifiedTOCEntry is available

  Scenario: Verify TOC entries preservation in DOC format
    Given AOO is started and the sample file is opened
    Then the TOC matches the TOC in MS Word 2003
    When I save the file as DOC format
    Then the file is saved successfully
    When I close and reopen the saved DOC file in AOO
    Then the TOC matches the TOC in MS Word 2003
    When I reopen the saved DOC file in MS Word 2003
    Then the TOC displays the same as the original file in MS Word 2003

  Scenario: Verify TOC entries preservation in ODT format
    Given the original sample file is opened in AOO Writer
    When I save the file as ODT format
    And I close and reopen the saved ODT file in AOO
    Then the TOC matches the TOC in MS Word 2003

  Scenario: Verify TOC entries for second sample file
    Given the sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2 is opened
    Then the TOC matches the TOC in MS Word 2003
    When I save the file as DOC format
    Then the file is saved successfully

Feature: Animation emphasis basic line color effect
  Scenario: Check OOXML PowerPoint support with line color basic emphasis animation
    Given the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx is available
    When I open the sample document in MS PowerPoint 2007 and play the animation
    Then the animation effect is observed
    When I open the sample document in AOO
    Then it opens successfully
    When I play the animation in AOO Impress
    Then it displays the same as in MS PowerPoint

Feature: Rename sheet name
  Scenario: Rename sheet name and save successfully
    Given a new spreadsheet document is created
    When I select a sheet and rename the sheet name
    Then the sheet name is renamed successfully
    When I save the document
    Then the document is saved successfully
    When I reopen the saved document
    Then the sheet name is the same as the changed name

Feature: Pure text hidden
  Scenario: Test hidden text effect in ODT and DOC formats
    Given AOO is open
    When I create a new writer document
    Then the document is created successfully
    When I input some text and set hidden effect for the text
    Then the setting is applied successfully
    When I save to ODT, close and reopen the document
    Then the hidden effect is the same as the setting
    When I save to DOC, close and reopen the document
    Then the hidden effect is the same as the setting
    When I close AOO
    Then AOO closes successfully
