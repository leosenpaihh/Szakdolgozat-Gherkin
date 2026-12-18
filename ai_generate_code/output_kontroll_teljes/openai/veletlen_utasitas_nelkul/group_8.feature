# Csoport: 8
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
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

Feature: Check OOXML(MS Word) support with multiple properties in AOO
  Background:
    Given Need apache.org account to get sample document
  Scenario: Open sample documents in MS Word and AOO
    When Open the sample documents from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It displays same between MS Word and AOO Writer

Feature: Check OOXML(MS Word) support with feature Character space in AOO
  Background:
    Given Need apache.org account to get sample document
  Scenario: Open character spacing document in MS Word and AOO
    When Open the sample document from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It displays same between MS Word and AOO Writer

Feature: Chart Wall Area Tab Via Context Menu
  Scenario: Create and modify a 2D chart
    Given New a Text Document
    When Go to main menu, select Insert-Object-Chart and create 2D chart
    Then The Chart Wall dialogue should pop out
    When Select a color item and click OK
    Then Verify the selected color will apply to the fill the background of the chart
    When Click undo/redo from the edit menu
    Then Verify the undo and redo works correctly
    When Change the background color and click undo/redo
    Then Verify the changes refresh correctly

Feature: Verify text and cell properties alignment reference edge
  Scenario: Modify text alignment in spreadsheet
    Given New a spreadsheet
    When Input texts into a cell and select the cell
    And Enter 'Format Cells' dialog then activate Alignment tab page
    And Select an option of reference edge and click OK
    Then Specific option should be applied
    When Change text degrees
    Then Texts should be rotated properly

Feature: Check OOXML(MS Word) support with feature Footnotes & Endnotes in AOO
  Background:
    Given Need apache.org account to get sample document
  Scenario: Open cross reference document in MS Word and AOO
    When Open the sample document from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It displays same between MS Word and AOO Writer

Feature: Test set pure text relief effect
  Scenario: Save and check pure text relief effect
    Given Open AOO
    When New a writer document
    Then New successfully
    When Input some text and set relief effect
    Then Setting successfully
    When Save to odt, close and reopen
    Then Same with setting
    When Save to doc, close and reopen
    Then Same with setting
    When Close AOO
    Then Close successfully

Feature: Check OOXML(MS PowerPoint) support with feature Flash Once Effect in AOO
  Background:
    Given Need apache.org account to get sample document
  Scenario: Open animation document in MS PowerPoint and AOO
    When Open the sample document from svn in MS PowerPoint 2007
    Then It can be opened successfully
    When Play it
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Upgrade and install AOO on Linux
  Scenario: Install AOO
    When Launch the unpacking and installation program
    Then The Installation Preparation window is displayed
    When Click Next
    Then The Select Folder window is displayed
    When Accept the folder name and click Unpack
    Then The AOO Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete the form and click Next
    Then The Setup Type window is displayed

Feature: Move a sheet in Spreadsheet document
  Scenario: Move and verify sheet position
    When New a Spreadsheet document
    Then The Document create successfully
    When Input some values in Sheet1 cell ranges
    Then The value can input successfully
    When Move this Sheet to other position
    Then Moved successfully
    When Save the document
    Then Save successfully
    When Reopen the document and check each sheet
    Then Same result as previous step

Feature: Check OOXML(MS Word) support with feature Page break in AOO
  Background:
    Given Need apache.org account to get sample document
  Scenario: Open page break document in MS Word and AOO
    When Open the sample document from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It displays same between MS Word and AOO Writer

Feature: Adjust chart type to Column Normal
  Scenario: Change and verify chart type
    When Launch Applications and create a sc document
    When Select a range from the data then click Insert-Chart
    Then A chart is created on the selected range
    When Double-click the chart to chart edit mode
    Then The Chart Type dialog pops up
    When Check Column in left panel
    Then Column type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected normal type

Feature: Test default locale in AOO
  Scenario: Save and check locale
    Given Open AOO
    When New a writer document
    Then New successfully
    When Save to odt, close and reopen
    Then Same with default setting
    When Save to doc, close and reopen
    Then Same with default setting
    When Close AOO
    Then Close successfully
