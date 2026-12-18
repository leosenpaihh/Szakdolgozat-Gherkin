# Csoport: 8
# Feltetel: veletlen_utasitas_nelkul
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

Feature: OOXML Multiple Properties Support in AOO
  Scenario: Check OOXML MS Word support with multiple properties in AOO
    Given need apache.org account to get sample document
    When open the sample documents from svn in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    And check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
    And it displays same between MS Word and AOO Writer

Feature: OOXML Character Space Support in AOO
  Scenario: Check OOXML MS Word support with feature Character space in AOO
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx from svn in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    And check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
    And it displays same between MS Word and AOO Writer

Feature: Writer 2D Chart Chart Wall Area Tab Via Context Menu
  Scenario: Test Writer 2D Chart Chart Wall Area Tab via Context Menu
    When new a Text Document
    And go to main menu select Insert Object Chart and create 2D chart
    And double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When from the drop down combo box for Fill select color item then from the color panel select any color and click on the OK button
    Then verify the selected color will apply to the fill the background of the chart
    When click undo redo from the edit menu
    Then verify the undo and redo works correctly
    When open the chart wall dialogue again and select any color
    Then verify the color will change according to the selection
    When select Gradient from the drop down combo box
    Then verify the available options will be listed and checkbox for Automatic is checked
    When click undo redo from the edit menu
    Then verify the undo and redo works correctly
    When open the chart wall dialogue again and select any gradient
    Then verify the selected gradient will be refreshed
    When select Hatching from the Fill Combo box and from the listed item select anyone from the list
    Then the selected hatching will refresh in the bottom in the right way
    When click undo redo from the edit menu
    Then verify the undo and redo works correctly
    When open the chart wall dialogue again and select any hatching and changes its background color
    Then verify changes will be refreshed correctly
    When select Bitmap from the Fill drop down combo box and select any bitmap from the list
    Then verify the selected bitmap will be refreshed
    When click undo redo from the edit menu
    Then verify the undo and redo works correctly
    When reopen the chart wall dialogue and change the properties of the bitmap and hit reset button
    Then verify the bitmap will be stored to the initial one

Feature: Extend Text Cell Properties Alignment Reference Edge
  Scenario: Verify that text cell properties can be applied and modified properly for alignment reference edge
    When new a spreadsheet
    Then new spreadsheet is created
    When input texts into a cell then select the cell
    And enter Format Cells dialog then active Alignment tab page
    And select an option of reference edge then click OK button
    Then specific option should be applied
    When change text degrees via sidebar or dialog
    Then texts should be rotated properly
    When repeat step 5 several times
    Then ditto
    When repeat steps 2 to 6 several times try different reference edge options
    Then ditto
    When select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    When check degrees in Text and Cell Properties dialog
    Then none option is selected if there are more than one reference edge options in selected range
    When select an option of reference edge then click OK button
    Then specific option should be applied
    When undo several times then redo several times
    Then undo and redo should perform properly
    When save and close file
    And re-open the file and check
    Then file should be saved properly

Feature: OOXML Footnotes Endnotes PageBreak Support in AOO
  Scenario: Check OOXML MS Word support with feature Footnotes and Endnotes PageBreak in AOO
    Given need apache.org account to get sample document
    When open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    And check the bookmark as cross reference in step 1 and step 2 to see display in step 2 is the same with display in step 1
    And it displays same between MS Word and AOO Writer

Feature: Pure Text Relief Effect
  Scenario: Test set pure text relief effect and save to odt and doc
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text and set relief effect
    Then setting successfully
    When save to odt close and reopen to check the pure text relief effect
    Then same with setting in step 2
    When save to doc close and reopen to check the pure text relief effect
    Then same with setting in step 2
    When close AOO
    Then close successfully

Feature: OOXML Animation Entrance Flash Once Effect
  Scenario: Check OOXML MS PowerPoint support with feature Flash Once Effect Entrance Animation Effect in AOO
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_FlashOnce0010.pptx from svn in MS PowerPoint 2007 and play it by main menu or press F5 and see animation effect
    And open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

Feature: Upgrade Install AOO on Linux
  Scenario: Test upgrade install AOO on Linux
    When navigate to the Apache OpenOffice file you downloaded then launch the unpacking and installation program
    Then the Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When click Next
    Then the Select Folder window is displayed
    When accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files and click Unpack
    Then once the files are unpacked the AOO 4.x Installation Wizard is displayed
    When click Next
    Then the Customer Information window appears
    When complete Customer Information form and click Next
    Then the Setup Type window is displayed
    When select a setup type Typical or Custom and click Next
    Then the Ready to Install the Program window is displayed
    When click the Back button to return previous windows to change your installation options otherwise click Install to begin the installation process
    Then once the installation process done the Installation Wizard Completed window is displayed
    When in Ready to Install the Program window if the current version is 3.x do one of the following and click Install to remove 3.x and install 4.x select Remove all older product versions or to have both 3.x and 4.x on your computer deselect Remove all older product versions and if the current version is 4.x but is older than the point version that you want to install click Install
    Then if the current version is 3.x AOO 3.x will be removed and 4.x will be installed the startup group item desktop icon and entry in the Add Remove Programs list will all refer to 4.x or AOO 4.x is installed each version will have its own startup group item desktop icon and entry in the Add Remove Programs list and if the current version is 4.x but is older than the point version that you want to install the older version will be removed and the later one will be installed the startup group item desktop icon and entry in the Add Remove Programs list will all refer to the later version
    When click the Finish button
    Then AOO is installed on your system
    When launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

Feature: Move a Sheet in Spreadsheet Document
  Scenario: Move a sheet in Spreadsheet document
    When new a SpreadSheet document
    Then the Document create successfully
    When input some values in Sheet1 cell ranges
    Then the value can input successfully and the content and cell position should same as expect
    When move this Sheet to other position
    Then moved successfully the Sheet move to correct position in SpreadSheet document only this sheet position get changed it will not affect other sheet and the sheet name sheet content should not changed after move
    When save the document
    Then save successfully
    When reopen the document check the every sheet
    Then same result as Step 3

Feature: OOXML Page Break Support in AOO
  Scenario: Check OOXML MS Word support with feature Page break in AOO
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from svn in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    And check the page in step 1 and step 2 to see display in step 2 is the same with display in step 1
    And it displays same between MS Word and AOO Writer

Feature: Adjust Chart Chart Type Column Normal
  Scenario: Adjust chart Chart type Column Normal
    Given launch Applications and create a sc document and input data such as Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    And select a range from the data then click Insert Chart
    And click Finish button and a chart is created on the selected range
    And double-click the chart to chart edit mode
    When click Layout Chart Type
    Then Chart Type dialog pops up
    When check Column in left panel
    Then Column type is displayed in right panel
    When select one type in type list
    Then the chart changes to the selected normal type
    When click OK
    And save and close document then re-open
    Then the chart setting is not lost

Feature: Pure Text Locale
  Scenario: Test default locale and save to odt and doc
    Given open AOO
    When new a writer document
    Then new successfully
    When save to odt close and reopen to check the locale
    Then same with default setting
    When save to doc close and reopen to check the locale
    Then same with default setting
    When close AOO
    Then close successfully
