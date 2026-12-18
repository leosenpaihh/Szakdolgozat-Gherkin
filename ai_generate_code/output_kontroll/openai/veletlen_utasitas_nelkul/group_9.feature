# Csoport: 9
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-102_Table-TableName.html
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html

Feature: OOXML Support and Document Handling

  Background:
    Given I have an apache.org account to get sample documents

  Scenario: Check 25% Amount Transparency Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx from svn in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then I see animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Field Names are no longer shown for Input Fields
    Given Open AOO
    When Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Check Field name in text area
    Then Field Names are no longer shown for Input Field

  Scenario: Set and Verify Table Name
    Given Open AOO
    When New a text document
    Then new successfully
    When Insert a table and set table name
    Then setting successfully
    When Save to odt, close and reopen to check the table name
    Then table name is same with step 2 setting
    When Save to doc, close and reopen to check the table name
    Then table name is same with step 2 setting
    When close AOO
    Then close successfully

  Scenario: Check number attributes in Cell Style in AOO
    Given Open the sample document MS2007FFCSC_CellStyle_Number.xlsx from svn in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the number attributes in step 1 and step 2
    Then It displays same between MS Excel and AOO Calc

  Scenario: Check Bubble chart inherits high contrast schema
    Given Go to Control Panel -) Accessibility Options
    When On the Display tab, check the option 'Use High Contrast'
    And Click the 'Settings' button and select the high contrast scheme 'High Contrast White'
    And Click the OK button and then the Apply button
    When New a sc document and create some data
    Then 
    When Select the input data and click Create chart, on chart type page select Net -Filled
    Then Check Net chart icon inherit high contrast scheme 'High Contrast White'
    When Click Ok
    Then Net Filled chart is created, check bubble inherit high contrast scheme 'High Contrast White'
    When Repeat step 2-3
    Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited.
    When Repeat step 2-3.
    Then To check the system color scheme with Extra Large Font size can be inherited.

  Scenario: Copy column to inner table
    Given New a Text Document
    When Create a table, input some data in cells, and format the table
    Then 
    When Select column(s), copy
    And Insert another table in a cell, make sure the column is less than the first, select a cell in inner table, paste
    Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.
    When Undo/Redo
    Then Successfully

  Scenario: Create and edit Table of Contents
    Given New a Text Document
    When Input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.
    Then 
    When Select menu Insert-)Indexes and Tables-)Indexes and Tables in Entries tab, select Level 1
    Then Indexes and Tables dialog pops up
    When Click T button in Structure, change Fill character to _, OK
    Then TOC is inserted, tab stop becomes _
    When Edit the TOC, select Entries tab, apply other style to the buttons of structures, OK
    Then Successfully 

  Scenario: Sort Options Include Formats
    Given Launch application then create a sc document.
    When Input some data including format, for example, data with different Currency setting
    Then Sort dialog pops up.
    When Select Units in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and include its format.
    When Undo * Redo for several times
    Then Work correctly.
    When Copy the original data to another sheet
    Then 
    When Select Units in 'Sort first by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and without its format.
    When Undo * Redo for several times
    Then Work correctly.
    When Save and close document
    Then 
    When Reopen document
    Then Verify data sort is not lost.
