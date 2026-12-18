# Csoport: 8
# Feltetel: veletlen_utasitassal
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

Feature: Apache OpenOffice Compatibility and Functionality Testing

  Scenario Outline: OOXML document compatibility testing
    Given I have access to the sample document from "<url>"
    When I open the document in MS Word 2007 or PowerPoint 2007
    And I open the same document in AOO
    Then it should open successfully
    And the display in AOO should match the original MS application

    Examples:
      | url |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/ |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/ |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis/ |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break/ |

  Scenario: Chart Wall functionality and formatting
    Given I create a new Text Document
    When I insert a 2D chart and double click to trigger the Chart Wall dialogue
    And I modify Fill settings with "color", "Gradient", "Hatching", or "Bitmap"
    And I perform undo and redo actions
    Then the chart wall should reflect the changes correctly after each action

  Scenario: Spreadsheet cell properties and alignment
    Given I create a new spreadsheet
    When I input text into a cell and open Format Cells alignment tab
    And I select a reference edge and change text rotation
    And I select a cell range and modify properties
    Then the changes should be applied correctly
    And undo/redo should work properly
    And the file should persist correctly after saving and reopening

  Scenario Outline: Text effect and locale persistence
    Given I open AOO and create a new writer document
    When I set "<feature>" and save to "<format>"
    And I close and reopen the document
    Then the settings should be preserved correctly

    Examples:
      | feature | format |
      | relief effect | odt |
      | relief effect | doc |
      | default locale | odt |
      | default locale | doc |

  Scenario: Upgrade and install AOO on Linux
    Given I have an Apache OpenOffice installer
    When I launch the unpacking and installation program
    And I follow the installation wizard steps including customer information and setup type
    And I complete the installation and launch AOO
    Then AOO should be installed and launched successfully based on the version path

  Scenario: Move a sheet in Spreadsheet
    Given I create a new SpreadSheet document and input values
    When I move Sheet1 to a different position
    And I save and reopen the document
    Then the sheet position should be updated without affecting other content or names

  Scenario: Adjust Chart Type
    Given I create a spreadsheet document with sample data
    And I insert a chart and enter chart edit mode
    When I navigate to Layout and Chart Type
    And I select a Column type and confirm with OK
    Then the chart should update to the selected type
    And the setting should persist after saving and reopening the document
