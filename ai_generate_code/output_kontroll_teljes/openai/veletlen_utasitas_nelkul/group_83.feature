# Csoport: 83
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-1887_Comments_font_size.html

Feature: Nested Table Column Width Adjustment
  Background: 
    Given the user has opened the application
  Scenario: Adjust column width of a nested table
    When the user creates a table and inserts another table in a cell
    And the user inputs data in the inner table
    And the user selects menu Table-)AutoFit-)Column Width
    Then the Column width dialog pops up
    When the user modifies the width and clicks OK
    Then the width is set correctly
    And the importance of manual adjustment is displayed

Feature: Chart Type Adjustment 
  Background: 
    Given the user has launched the application and created a spreadsheet document with item data
  Scenario: Change chart type to Net
    When the user selects a range of data and clicks Insert-)Chart
    And the user clicks the Finish button to create a chart
    And the user double-clicks the chart to enter edit mode
    Then the Layout-)Chart Type dialog pops up
    When the user checks 'Net' in the left panel
    Then the Net type is displayed in the right panel
    When the user selects a type from the type list
    Then the chart changes to the selected Net type
    When the user checks the option 'Stack series' and chooses 'On top' or 'Percent'
    Then the chart changes according to the setting
    When the user clicks OK
    And the user saves and closes the document then re-opens it
    Then the chart setting is not lost

Feature: Font Attributes Comparison in OOXML
  Background: 
    Given the user has the required Apache account to access the sample document
  Scenario: Verify font attributes in a sample OOXML document
    When the user opens the sample document in MS Excel 2007
    And the user opens it in AOO
    Then it can be opened successfully
    When the user checks the font attributes in both applications
    Then the display in AOO is the same as in MS Excel

Feature: Auto Filter Functionality
  Background: 
    Given the user has created a spreadsheet document
  Scenario: Apply auto filter to a data range
    When the user inputs a list of numbers in a column with a label
    And the user selects all of them
    And the user clicks the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell
    When the user clicks the icon button and selects specific data from the list
    Then only the row with the specific data is shown

Feature: Comments Font Size Comparison in OOXML
  Background: 
    Given the user has the required Apache account to access the sample document
  Scenario: Check font size of comments in an OOXML document
    When the user opens the sample document in MS Word 2007
    And the user opens it in AOO
    Then it can be opened successfully
    When the user checks the font size of text in comments in both applications
    Then the display in AOO is the same as in MS Word
