# Csoport: 84
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-10_Rename_Sheet_name.html
# Teszt: AOOTest-168_PureText-Hidden.html

Feature: Chart Context Menu Axis

  Scenario: Test context menu can work well when select Axis
    Given I create a new spreadsheet document with some data and a chart
    When I add chart title, grid, and data series
    And I select the X or Y axis
    And I right-click the mouse
    Then the context menu pops up
    When I select Format Axis
    Then the X Axis dialog pops up
    When I make some changes and click OK
    Then the changes are applied correctly
    When I repeat selecting the axis and right-clicking
    And I select Create Major Grid
    Then the grid is created correctly
    When I repeat selecting the axis and right-clicking
    And I select Format Major Grid
    Then the Format Major Grid dialog pops up
    When I make some changes and click OK
    Then the changes are applied correctly
    When I repeat selecting the axis and right-clicking
    And I select Create Axis Title
    Then the axis title is created correctly
    When I repeat selecting the axis and right-clicking
    Then Create Axis Title is removed from the context menu
    When I select Create Minor Grid
    Then the minor grid is created
    When I repeat selecting the axis and right-clicking
    Then Format Minor Grid is added to the context menu
    When I select Format Minor Grid
    Then the Minor Grid dialog pops up
    When I make some changes and click OK
    Then the settings are applied correctly

Feature: TOC Settings Manually Added Modified TOC Entry

  Background:
    Given I download the sample file locally

  Scenario: After TOC was created, manually add, modify and remove TOC entries
    When I start AOO and open the sample file TOCSettings-ManuallyAddedModifiedTOCEntry-1
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare it with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file and repeat opening and checking in AOO
    Then the same result as the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When I repeat the above steps for the sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2
    Then the same result

Feature: Animation Emphasis Basic Line Color Effect

  Scenario: Check OOXML MS PowerPoint support with Line Color Basic Emphasis Animation Effect in AOO
    Given I have an apache.org account to get the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx in MS PowerPoint 2007 and play it by main menu or press F5
    Then the animation effect is displayed
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Rename Sheet Name

  Scenario: Rename sheet name and make sure it can be saved successfully
    Given I create a new spreadsheet document
    Then the spreadsheet document is created successfully
    When I select a sheet and rename the sheet name
    Then the sheet name is renamed successfully
    When I save the document
    Then it is saved successfully
    When I reopen the saved document and verify the sheet name
    Then the document opens successfully and the sheet name is the same as the changed name

Feature: Pure Text Hidden

  Background:
    Given I open AOO

  Scenario: Test set text hidden, save to ODT, close and reopen, save to DOC, close and reopen
    When I create a new writer document
    Then it is created successfully
    When I input some text and set hidden effect for the text
    Then the setting is successful
    When I save as ODT, close and reopen to check the hidden effect
    Then it is the same as the setting
    When I save to DOC, close and reopen to check the hidden effect
    Then it is the same as the setting
    When I close AOO
    Then it is closed successfully
