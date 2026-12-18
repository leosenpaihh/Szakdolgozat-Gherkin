# Csoport: 14
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-1944_Cross_reference_endnote.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: Subtotals and Charts Functionality

  Background:
    Given the user has launched the application
  
  Scenario: Calculate subtotals using Product function
    When the user creates a new spreadsheet document
    And the user inserts the following data for subtotals:
      | Level Code | No | Team Name |
      | BS        | 20 | 4 | B Elle |
      | BS        | 20 | 6 | C Sweet |
      | BS        | 20 | 2 | A Chcomic |
      | CS        | 30 | 5 | A Ally |
      | MS        | 10 | 1 | A Joker |
      | MS        | 10 | 3 | B Kevin |
    And the user selects the cell range to calculate subtotals
    And the user clicks 'Data' then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the user selects the label of a column to group the data
    And the user selects the check box for the column labels to subtotal
    And the user selects the function 'Product'
    And the user clicks 'OK'
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    And the user clicks the cell that contains the result of subtotal
    Then the formula =SUBTOTAL(6,...) is shown in the formula bar

  Scenario: Verify Fold Basic Emphasis Animation Effect in AOO
    Given the user has an apache.org account
    When the user opens the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx in MS PowerPoint 2007
    And the user plays the animation
    Then the animation effect is displayed
    When the user opens the document in AOO
    Then it can be opened successfully
    When the user plays it in AOO
    Then it displays the same as in MS PowerPoint

  Scenario: Create a Column Chart in SC
    When the user launches the application and creates a SC document
    And the user inputs data in several columns and rows
    And the user selects the data and clicks 'Insert' then 'Chart'
    And the user clicks 'Finish'
    Then a default Normal Column chart is created
    When the user double clicks the chart
    Then the chart is in edit mode
    When the user changes Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When the user selects '3D Look' and 'Simple Box'
    Then Simple Box chart is displayed
    When the user selects 'Simple Cylinder'
    Then Simple Cylinder chart is displayed
    When the user selects 'Simple Cone'
    Then Simple Cone chart is displayed
    When the user selects 'Simple Pyramid'
    Then Simple Pyramid chart is displayed

  Scenario: Using existing data in table to create a Column Chart in Writer
    When the user launches AOO and creates a text document
    And the user creates a table
    And the user selects the table and clicks 'Insert' then 'Object' then 'Chart'
    Then 'Chart Wizard' dialog pops up
    When the user modifies the data in the table
    Then the chart refreshes correctly

  Scenario: Copy column to another table
    When the user creates a new text document
    And the user creates a table and inputs some data in cells
    And the user selects column(s) and copies them
    And the user inserts another table with less columns
    And the user selects a cell and pastes
    Then the data is pasted from the cell and data beyond the second table column are lost
    And the second table does not add a column for them
    When the user performs undo/redo
    Then it is successful

  Scenario: Check font attributes in Cell Style
    Given the user has an apache.org account
    When the user opens the sample document MS2007FFCSC_CellStyle_Font.xlsx in MS Excel 2007
    Then it can be opened successfully
    When the user checks the font attributes
    Then it displays same between MS Excel and AOO Calc

  Scenario: Verify Built-in TOC styles
    When the user checks the TOC in the first page and compares it with MS Word 2003
    Then the TOC in AOO is the same as in MS Word 2003
    When the user updates the TOC
    Then the TOC after update is the same as before

  Scenario: Check Cross reference (endnote) feature in AOO
    Given the user has an apache.org account
    When the user opens the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then it can be opened successfully
    When the user checks the bookmark as cross reference
    Then it displays the same in AOO Writer

  Scenario: Manually add, modify and remove TOC entries
    When the user starts AOO and opens sample file TOCSettings-ManuallyAddedModifiedTOCEntry-1
    Then the sample file is opened successfully
    When the user checks the TOC and compares it with MS Word 2003
    Then the TOC in AOO is the same as in MS Word 2003
    When the user saves it as DOC format
    Then it saves successfully
    When the user closes the new saved DOC file and repeats the previous steps
    Then the same result appears for the new saved DOC file
    When the user reopens the new saved DOC file in MS Word 2003
    Then the TOC displays well
    When the user opens original sample file in AOO Writer
    Then the sample file is opened successfully
    When the user saves it as ODT format and reopens it
    Then the TOC in AOO is the same as in MS Word 2003
    When the user repeats the steps for sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2
    Then the results are the same as previous steps
