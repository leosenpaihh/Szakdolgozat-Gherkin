# Csoport: 84
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-722_Chart_ContextMenu_Axis.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-10_Rename_Sheet_name.html
# Teszt: AOOTest-168_PureText-Hidden.html

Feature: Context Menu and TOC Functionality in AOO

  Background:
    Given AOO is open

  Scenario: Context menu operations on chart axis
    Given I create a new document, input some data and create a chart
    And I add chart title, grid, data series etc
    And I select the X or Y axis
    When I right-click the mouse
    Then a context menu is displayed
    When I select "Format Axis"
    Then the X Axis dialog is displayed
    When I make some changes and click OK
    Then the changes are applied correctly
    When I repeat the steps to select "Create Major Grid"
    Then the grid is created correctly
    When I repeat the steps to select "Format Major Grid"
    Then the pop-up dialog is displayed
    When I make some changes and click OK
    Then the changes are applied correctly
    When I select "Create Axis Title"
    Then the axis title is created correctly
    When I check the context menu
    Then "Create Axis Title" is removed from the context menu
    When I select "Create Minor Grid"
    Then the minor grid is created
    When I check the context menu
    Then "Format Minor Grid" is added to the context menu
    When I select "Format Minor Grid"
    Then the Minor Grid dialog is displayed
    When I make some changes and click OK
    Then the settings are applied correctly

  Scenario: Manually add, modify and remove TOC entries
    Given I open the sample file "TOCSettings-ManuallyAddedModifiedTOCEntry-1"
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file and repeat the previous steps for the new saved DOC file in AOO
    Then the same result as the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as original doc file in MS Word 2003
    Given I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as ODT format and close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When I repeat the above steps for the sample file "TOCSettings-ManuallyAddedModifiedTOCEntry-2"
    Then it is the same

  Scenario: Check animation effects in OOXML
    Given I open the sample document "FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx" in MS PowerPoint 2007
    When I play it by the main menu or press F5
    Then the animation effect is displayed
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Rename sheet name and verify save
    Given I create a new spreadsheet document
    Then the spreadsheet document is created successfully
    When I select a sheet and rename the sheet name
    Then the sheet name is renamed successfully
    When I save the document
    Then it is saved successfully
    When I reopen the saved document and verify the sheet name
    Then the sheet name is the same as the changed name

  Scenario: Test hidden text functionality
    Given I create a new writer document
    Then it is created successfully
    When I input some text and set the hidden effect for the text
    Then the setting is successful
    When I save it as ODT, close and reopen to check the hidden effect
    Then it is the same as the setting
    When I save it to DOC, close and reopen to check the hidden effect
    Then it is the same as the setting
    When I close AOO
    Then it closes successfully
