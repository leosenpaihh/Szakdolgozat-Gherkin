# Csoport: 9
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-102_Table-TableName.html
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html

Feature: OOXML and Document Handling

  Background: 
    Given I have an apache.org account to get sample documents
    
  Scenario Outline: Check OOXML support and document feature
    When I open the sample document <document> in <application>
    And I play it by main menu (or press F5)
    Then I should see the animation effect
    
  Examples: 
    | document                                                    | application             |
    | FFCMS2007FFCSD_Animation_Transparency0010.pptx           | MS PowerPoint 2007     |
    | MS2007FFCSC_CellStyle_Number.xlsx                          | MS Excel 2007          |

  Scenario: User variable input field field names
    Given I open AOO
    When I start AOO Writer
    Then it should start successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When I check Field name in text area
    Then field names should no longer be shown for Input Field

  Scenario: Set and verify table name
    Given I open AOO
    When I create a new text document
    Then it should be successful
    When I insert a table and set the table name
    Then it should be set successfully
    When I save to odt, close and reopen to check the table name
    Then table name should be the same as step 2 setting
    When I save to doc, close and reopen to check the table name
    Then table name should be the same as step 2 setting
    When I close AOO
    Then it should close successfully

  Scenario: Chart high contrast schema inheritance
    Given I go to Control Panel and select Accessibility Options
    When I check the option 'Use High Contrast'
    And I select 'High Contrast White' and apply it
    When I create a new sc document and input some data
    And I select the input data and create a Net -Filled chart
    Then the Net chart icon should inherit high contrast scheme 'High Contrast White'
    When I click Ok
    Then the Net Filled chart should be created and inherit 'High Contrast White'
    When I repeat the steps for 'High Contrast Black(Extra Large)'
    And I repeat the steps for Extra Large Font size
    Then the appropriate high contrast schemes should be inherited

  Scenario: Nested table copy column behavior
    Given I create a new Text Document
    When I create a table, input data, and format it
    And I select column(s) and copy
    When I insert another table in a cell and paste
    Then the data should be pasted from the cell, with data beyond the inner table column lost
    And the inner table should not add columns for them

  Scenario: Table of contents entries and structure
    Given I create a new Text Document
    When I input 3 paragraphs and apply Heading 1-3 style
    And I select Insert -> Indexes and Tables -> Indexes and Tables
    Then the Indexes and Tables dialog should pop up
    When I change the Fill character to _ and click OK
    Then the TOC should be inserted with a tab stop of _

  Scenario: Sort options include formats
    Given I launch the application and create a sc document
    When I input data with different Currency settings
    Then the sort dialog should pop up
    When I select Units in 'Sort by' list and choose 'Ascending'
    Then the data should be sorted by the selected item ascending and include its format
    When I undo and redo several times
    Then it should work correctly
    When I copy the original data to another sheet
    And I select Units in 'Sort first by' list and choose 'Ascending'
    Then the data should be sorted by the selected item ascending and without its format
    When I save and close the document
    And I reopen the document
    Then the data sort should not be lost
