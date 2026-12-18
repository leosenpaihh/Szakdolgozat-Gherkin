# Csoport: 8
# Feltetel: veletlen_utasitassal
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

Feature: OOXML Support and Document Manipulation Testing

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support in AOO
    Given I open the sample document "<document_url>" in MS Word 2007
    When I open it in AOO
    Then it should be opened successfully
    And the display should be the same between MS Word and AOO Writer

    Examples:
      | document_url                                                                                      |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break/FFCMS2007FFCSW_Break_PageBreak0000.docx |

  Scenario: Test 2D Chart functionalities
    Given I create a new Text Document
    When I go to main menu, select Insert-Object-Chart and create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select a color item from the Fill dropdown and click OK
    Then the selected color should apply to the fill of the chart
    And I click undo from the edit menu
    Then the undo should work correctly

  Scenario: Verify Text Cell Properties Alignment
    Given I create a new spreadsheet
    When I input texts into a cell and select the cell
    And I enter the 'Format Cells' dialog and activate the Alignment tab
    And I select an option of reference edge and click OK
    Then the specific option should be applied
    And the texts should be rotated properly after changing degrees

  Scenario: Test pure text relief effect
    Given I open AOO
    When I create a new writer document
    And I input some text and set relief effect
    Then the setting should be successful
    When I save to odt, close, and reopen
    Then it should be same with the setting
    When I save to doc, close, and reopen
    Then it should be same with the setting

  Scenario: Test Upgrade and Install AOO on Linux
    Given I navigate to the Apache OpenOffice file I downloaded
    When I launch the unpacking and installation program
    Then the Installation Preparation window should be displayed
    When I click Next
    Then the Select Folder window should be displayed
    When I accept the folder name and click Unpack
    Then the AOO 4.x Installation Wizard should be displayed
    When I complete the Customer Information form and click Next
    Then the Setup Type window should be displayed

  Scenario: Move a sheet in Spreadsheet document
    Given I create a new Spreadsheet document
    When I input some values in Sheet1 cell ranges
    And I move this Sheet to another position
    Then it should be moved successfully to the correct position
    When I save the document
    And I reopen the document and check every sheet
    Then it should show the same result

  Scenario: Test Page Break feature in OOXML support
    Given I open the sample document in MS Word 2007
    When I open it in AOO
    Then it should be opened successfully
    And the display should be the same between MS Word and AOO Writer

  Scenario: Adjust chart type in a Spreadsheet document
    Given I launch AOO and create a new spreadsheet
    When I input data and select a range then click Insert-Chart
    And I click Finish
    Then a chart should be created on the selected range
    And I double-click the chart to enter edit mode
    When I click Layout-Chart Type
    Then the Chart Type dialog should pop up
    And I select a Column type in the type list
    Then the chart should change to the selected normal type

  Scenario: Test default locale
    Given I open AOO
    When I create a new writer document
    And I save to odt, close, and reopen
    Then it should be the same with default setting
    And I save to doc, close, and reopen
    Then it should be the same with default setting
    When I close AOO
    Then it should close successfully
