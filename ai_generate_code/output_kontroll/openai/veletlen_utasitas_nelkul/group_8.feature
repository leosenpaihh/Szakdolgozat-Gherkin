# Csoport: 8
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-746_Adjust_chart_Chart_type_Pie.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-1827_Column_right.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html

Feature: AOO Test Cases

  Background:
    Given a user has access to the Apache OpenOffice application

  Scenario: Test case AOOTest-318
    Given the document "AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html" is opened
    When the filter setup is applied
    Then the expected results match the defined criteria

  Scenario: Test case AOOTest-1970
    Given the user has an Apache.org account
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    And it is opened in AOO
    Then it can be opened successfully
    And the bookmark as cross reference displays the same in both applications

  Scenario: Test case AOOTest-384
    Given a spreadsheet document is created
    When the user selects a cell range and sets validity criteria 
    And different dates are input into the range
    Then the appropriate message dialogs are triggered based on the validity conditions

  Scenario: Test case AOOTest-742
    Given a sc document is created and data is input
    When a chart is inserted from the selected range
    And the chart type is changed to a normal column type
    Then the chart changes appropriately and persists after saving and reopening

  Scenario: Test case AOOTest-740
    Given a sc document is created and data is input
    When a chart is inserted from the selected range
    And the chart type is changed to column and line
    Then the chart changes to the selected type and persists after saving and reopening

  Scenario: Test case AOOTest-746
    Given a sc document is created and data is input
    When a chart is inserted from the selected range
    And the chart type is changed to pie
    Then the chart changes to the selected type and persists after saving and reopening

  Scenario: Test case AOOTest-704
    Given a text document is created with an inner table
    When the user copies and pastes columns within the inner table
    Then the data is pasted correctly and the results are as expected 

  Scenario: Test case AOOTest-678
    Given a text document is created with paragraphs
    When the outline format is applied to selected paragraphs
    Then the outline levels are correctly created and can be modified

  Scenario: Test case AOOTest-1827
    Given the user has an Apache.org account
    When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    And it is opened in AOO
    Then the display remains consistent between both applications

  Scenario: Test case AOOTest-702
    Given a text document is created with test data
    When the data is selected and converted to a table
    Then the conversion is successful and the results are as expected

  Scenario: Test case AOOTest-333
    Given the user has a sample file with formulas using meta characters
    When the file is opened in AOO
    Then the formulas with wildcards operate correctly as expected

  Scenario: Test case AOOTest-1784
    Given the user has an Apache.org account
    When the sample document FFCMS2007FFCSD_Animation_30.pptx is opened in MS PowerPoint 2007
    And it is opened in AOO
    Then the animation plays similarly in both applications
