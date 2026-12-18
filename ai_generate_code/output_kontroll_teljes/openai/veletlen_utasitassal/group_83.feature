# Csoport: 83
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-1887_Comments_font_size.html

Feature: Test Document and Data Manipulation

  Background:
    Given an apache.org account to access sample documents

  Scenario Outline: Nested table column width adjustment
    Given I have a text document
    When I create a table, insert another table in a cell, and input data in the inner table
    And I select the menu Table -> AutoFit -> Column Width
    Then the Column width dialog pops up
    When I modify the width and click OK
    Then it is set correctly

  Scenario Outline: Chart type adjustment
    Given I launch the application and create a spreadsheet document with data
    And I select a range from the data and click Insert -> Chart
    And I click the Finish button
    And I double-click the chart to enter chart edit mode
    When I click Layout -> Chart Type
    Then the Chart Type dialog pops up
    And I check 'Net' in the left panel
    Then the Net type is displayed in the right panel
    When I select a type from the type list
    Then the chart changes to the selected Net type
    When I check the option 'Stack series' and choose 'On top' or 'Percent'
    Then the chart changes to the setting
    And I click OK
    When I save and close the document and then re-open it
    Then the chart setting is not lost

  Scenario Outline: OOXML font attribute check in MS Excel
    Given I open the sample document MS2007FFCSC_CellStyle_Font.xlsx in MS Excel 2007
    When I open it in AOO
    Then it can be opened successfully
    When I check the font attributes in both steps
    Then the display is the same between MS Excel and AOO Calc

  Scenario Outline: Auto filter for user-defined data
    Given I create a spreadsheet document
    When I input a list of numbers in a column and a label in the first cell of the data range
    And I select all of them
    When I click the menu Data -> Filter -> Auto Filter
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select a specific data in the popped-up list box
    Then only the row with the specific data is shown

  Scenario Outline: Comments font size check with MS Word
    Given I open the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    When I check the font size of text in comment in both steps
    Then the display is the same between MS Word and AOO Writer
