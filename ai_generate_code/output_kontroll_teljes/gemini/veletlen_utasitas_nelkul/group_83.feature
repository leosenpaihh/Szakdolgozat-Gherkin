# Csoport: 83
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-1887_Comments_font_size.html

Feature: Nested Table Column Width
  Scenario: Verify Column Width dialog in nested table
    Given a new text document is created
    And a table is created and another table is inserted in a cell
    And some data is input in the inner table
    When I select menu Table then AutoFit then Column Width
    Then the Column width dialog pops up
    When I modify the width and click OK
    Then the width is set correctly

Feature: Adjust Chart Type Net
  Scenario: Verify chart type Net functionality
    Given I launch the application and create a spreadsheet document
    And I input the data
    And I select a range from the data
    And I click Insert then Chart
    And I click Finish to create a chart
    And I double-click the chart to enter edit mode
    When I click Layout then Chart Type
    Then the Chart Type dialog pops up
    When I check 'Net' in the left panel
    Then 'Net' type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected Net type
    When I check the option 'Stack series' and choose 'On top' or 'Percent'
    Then the chart changes to the setting
    When I click OK
    And I save and close the document and then re-open it
    Then the chart setting is not lost

Feature: OOXML Font Support in Cell Style
  Scenario: Check OOXML MS Excel support with feature font in Cell Style
    Given I have a sample document MS2007FFCSC_CellStyle_Font.xlsx
    When I open the document in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And the font attributes in AOO Calc display the same as in MS Excel

Feature: Auto Filter user-defined data
  Background:
    Given I create a spreadsheet document

  Scenario: Filter data using Auto Filter
    Given I input a list of numbers in a column and a label in the first cell
    And I select the data range
    When I click the menu Data then Filter then Auto Filter
    Then a small icon button is added at the top right corner of the first cell
    When I click the icon button and select a specific data in the list box
    Then only the row with that specific data is shown

Feature: OOXML Comments Font Size Support
  Scenario: Check OOXML MS Word support with feature Comments font size
    Given I have a sample document FFCMS2007FFCSW_Comment_fontsize0000.docx
    When I open the document in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And the font size of text in the comment in AOO Writer displays the same as in MS Word
