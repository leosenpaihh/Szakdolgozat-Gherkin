# Csoport: 8
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1812_Multiple_properties.html
# Teszt: AOOTest-1806_Character_space.html
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-1969_Footnotes_Endnotes_PageBreak.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-1996_Animation-Extrance-Flash_Once_Effect.html
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-1781_Page_Break.html
# Teszt: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
# Teszt: AOOTest-166_PureText-Locale.html

Feature: OOXML MS Word Character Support in AOO
  Scenario: Check OOXML MS Word support with multiple properties
    Given an Apache account to get the sample document
    When I open the sample document from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And character styles display the same between MS Word and AOO Writer

  Scenario: Check OOXML MS Word support with feature Character space
    Given an Apache account to get the sample document
    When I open the sample document from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And character styles display the same between MS Word and AOO Writer

  Scenario: Check OOXML MS Word support with feature Footnotes and Endnotes PageBreak
    Given an Apache account to get the sample document
    When I open the sample document from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And the bookmark as cross reference displays the same between MS Word and AOO Writer

  Scenario: Check OOXML MS Word support with feature Page break
    Given an Apache account to get the sample document
    When I open the sample document from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And the page displays the same between MS Word and AOO Writer

Feature: OOXML MS PowerPoint Animation Support in AOO
  Scenario: Check OOXML MS PowerPoint support with Flash Once Effect Extrance Animation Effect
    Given an Apache account to get the sample document
    When I open the sample document from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play the animation by main menu or pressing F5 to see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    And it displays the same between MS PowerPoint and AOO Impress when played by main menu or pressing F5

Feature: Writer 2D Chart ChartWall AreaTab
  Scenario: Verify chart wall fill and undo/redo behavior
    Given A new text document is created
    When I go to main menu and select Insert Object Chart and create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select a color item from the fill drop down combo box and select any color and click OK
    Then the selected color applies to fill the background of the chart
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any color
    Then the color will change according to the selection
    When I select Gradient from the drop down combo box
    Then the available options will be listed and checkbox for Automatic is checked
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any gradient
    Then the selected gradient will be refreshed
    When I select Hatching from the Fill Combo box and select any from the list
    Then the selected hatching will refresh in the bottom in the right way
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any hatching and change its background color
    Then changes will be refreshed correctly
    When I select Bitmap from the Fill drop down combo box and select any bitmap from the list
    Then the selected bitmap will be refreshed
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I reopen the chart wall dialogue and change the properties of the bitmap and hit reset button
    Then the bitmap will be stored to the initial one

Feature: Spreadsheet Cell Properties Alignment Reference Edge
  Scenario: Verify text and cell properties alignment reference edge
    Given a new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter Format Cells dialog and activate Alignment tab page
    And I select an option of reference edge and click OK
    Then the specific option should be applied
    When I change text degrees via sidebar or dialog
    Then texts should be rotated properly
    When I repeat changing text degrees several times
    Then it behaves the same
    When I repeat steps 2 to 6 several times with different reference edge options
    Then each behaves the same
    When I select a cell range which covers the cell
    Then cells are selected
    When I check degrees in Text and Cell Properties dialog
    Then None option is selected if there are more than one reference edge options in selected range
    When I select an option of reference edge and click OK
    Then the specific option should be applied
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file and re-open the file
    Then the file should be saved properly

Feature: Pure Text Relief Effect
  Scenario: Test pure text relief effect and persistence
    Given AOO is open
    When I create a new writer document
    Then it is created successfully
    When I input some text and set relief effect
    Then setting is successful
    When I save to odt close and reopen to check the pure text relief effect
    Then it is the same with setting in step 2
    When I save to doc close and reopen to check the pure text relief effect
    Then it is the same with setting in step 2
    When I close AOO
    Then it closes successfully

Feature: Upgrade Install AOO on Linux
  Scenario: Install AOO on Linux with various upgrade options
    Given I navigate to the Apache OpenOffice file I downloaded and launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder name or enter a folder name and click Unpack
    Then the AOO 4.x Installation Wizard is displayed once files are unpacked
    When I click Next
    Then the Customer Information window appears
    When I complete Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type Typical or Custom and click Next
    Then the Ready to Install the Program window is displayed
    When I click Back to return to previous windows to change options otherwise click Install to begin installation
    Then the Installation Wizard Completed window is displayed once installation is done
    When in Ready to Install the Program window I either remove all older product versions or deselect it when current version is 3.x and click Install or when current version is 4.x older than point version click Install
    Then for 3.x remove option AOO 3.x is removed and 4.x installed with references to 4.x; for 3.x keep option AOO 4.x installed with separate entries; for 4.x older point version replaced and references refer to later version
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO from desktop shortcut or startup group item
    Then AOO is launched as expected

Feature: Move a Sheet in Spreadsheet Document
  Scenario: Move a sheet and verify persistence
    Given a new SpreadSheet document is created
    Then the document is created successfully
    When I input some values in Sheet1 cell ranges
    Then the values can be input successfully and the content and cell position should be as expected
    When I move this Sheet to another position
    Then it is moved successfully to the correct position without affecting other sheets and the sheet name and content remain unchanged
    When I save the document
    Then it saves successfully
    When I reopen the document and check every sheet
    Then the same result as Step 3 is observed

Feature: Adjust Chart Chart Type Column Normal
  Scenario: Adjust chart to Column Normal and verify persistence
    Given I launch applications and create a sc document and input the data Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    When I select a range from the data then click Insert Chart
    And I click Finish button and a chart is created on the selected range
    And I double-click the chart to enter chart edit mode
    When I click Layout Chart Type
    Then Chart Type dialog pops up
    When I check Column in left panel
    Then Column type is displayed in right panel
    When I select one type in type list
    Then the chart changes to the selected normal type
    When I click OK
    And I save and close document then re-open
    Then the chart setting is not lost

Feature: Pure Text Locale
  Scenario: Test default locale and persistence
    Given AOO is open
    When I create a new writer document
    Then it is created successfully
    When I save to odt close and reopen to check the locale
    Then it is the same with default setting
    When I save to doc close and reopen to check the locale
    Then it is the same with default setting
    When I close AOO
    Then it closes successfully
