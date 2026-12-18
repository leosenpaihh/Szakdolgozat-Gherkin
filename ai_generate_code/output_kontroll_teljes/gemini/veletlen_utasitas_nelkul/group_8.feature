# Csoport: 8
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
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

Feature: OOXML Support and Application Functionality

  Scenario: AOOTest-1812 Multiple properties
    Given an apache.org account
    When I open the sample document from the SVN repository in MS Word 2007
    And I open the same document in AOO
    Then the character styles should display the same between MS Word and AOO Writer

  Scenario: AOOTest-1806 Character space
    Given an apache.org account
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx from the SVN repository in MS Word 2007
    And I open the same document in AOO
    Then the character styles should display the same between MS Word and AOO Writer

  Scenario: AOOTest-637 Writer 2D Chart ChartWall AreaTab Via ContextMenu OK
    Given a new Text Document
    When I select Insert Object Chart to create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    And I select a color for Fill and click OK
    Then the selected color should apply to the background of the chart
    When I click undo and redo from the edit menu
    Then the undo and redo should work correctly
    When I open the chart wall dialogue again and select a new color
    Then the color should change according to the selection
    When I select Gradient and check the Automatic checkbox
    Then available options should be listed
    When I click undo and redo from the edit menu
    Then the undo and redo should work correctly
    When I open the chart wall dialogue and select a gradient
    Then the gradient should be refreshed
    When I select Hatching and choose an item
    Then the selected hatching should refresh
    When I click undo and redo from the edit menu
    Then the undo and redo should work correctly
    When I open the chart wall dialogue and change hatching background color
    Then changes should be refreshed correctly
    When I select Bitmap and choose an item
    Then the selected bitmap should be refreshed
    When I click undo and redo from the edit menu
    Then the undo and redo should work correctly
    When I reopen the chart wall dialogue and hit reset
    Then the bitmap should revert to the initial one

  Scenario: AOOTest-274 Extend Text Cell Properties Alignment Reference edge
    Given a new spreadsheet
    When I input texts into a cell and select it
    And I enter the Format Cells dialog and active Alignment tab page
    And I select an option of reference edge and click OK
    Then the specific option should be applied
    When I change text degrees
    Then texts should be rotated properly
    When I select a cell range
    Then no option should be selected if there are conflicting reference edge options
    When I undo and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

  Scenario: AOOTest-1969 Footnotes Endnotes PageBreak
    Given an apache.org account
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository in MS Word 2007
    And I open the same document in AOO
    Then the bookmark cross reference should display the same between MS Word and AOO Writer

  Scenario: AOOTest-172 PureText Relief Effect
    Given I have opened AOO
    When I create a new writer document
    And I input text and set a relief effect
    And I save to odt and reopen to check the effect
    Then the effect should match the setting
    And I save to doc and reopen to check the effect
    Then the effect should match the setting
    And I close AOO

  Scenario: AOOTest-1996 Animation Extrance Flash Once Effect
    Given an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_FlashOnce0010.pptx from the SVN repository in MS PowerPoint 2007
    And I play the animation
    And I open the same document in AOO
    And I play the animation in AOO
    Then the animation should display the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2184 Upgrade Install AOO on Linux
    Given I have downloaded the Apache OpenOffice file
    When I launch the unpacking and installation program
    And I click Next to reach the Select Folder window
    And I click Unpack
    And I click Next through Customer Information and Setup Type
    And I click Install
    And I click Finish
    Then AOO should be installed on the system
    And I launch AOO from the desktop shortcut

  Scenario: AOOTest-17 Move a sheet in SpreadSheet
    Given a new SpreadSheet document
    When I input values in Sheet1 cell ranges
    And I move the sheet to a different position
    Then the sheet should move to the correct position without affecting content or other sheets
    And I save the document
    And I reopen the document
    Then the sheet position and content should be preserved

  Scenario: AOOTest-1781 Page Break
    Given an apache.org account
    When I open the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from the SVN repository in MS Word 2007
    And I open the same document in AOO
    Then the page break should display the same between MS Word and AOO Writer

  Scenario: AOOTest-742 Adjust chart Chart type Column Normal
    Given a new spreadsheet with data
    When I select a range and click Insert Chart
    And I double-click the chart to enter edit mode
    And I click Layout Chart Type
    And I select Column in the left panel
    And I select a normal type from the list
    And I click OK
    And I save, close, and re-open the document
    Then the chart setting should be preserved

  Scenario: AOOTest-166 PureText Locale
    Given I have opened AOO
    When I create a new writer document
    And I save to odt and reopen to check the locale
    Then the locale should be the default setting
    And I save to doc and reopen to check the locale
    Then the locale should be the default setting
    And I close AOO
