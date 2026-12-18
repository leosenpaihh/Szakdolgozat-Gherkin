# Csoport: 14
# Feltetel: veletlen_utasitas_nelkul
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

Feature: Data Subtotals Functionality

  Scenario: Calculate subtotals for a product
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data' then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label in the 'Group by' combo box
    And I select the check boxes in the 'Calculate subtotals for' box
    And I select the function 'Product' in the 'Use function' box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then a formula =SUBTOTAL(6,...) is shown in the formula bar


Feature: Animation Emphasis Basic Fold Effect

  Scenario: Check OOXML support with Fold Basic Emphasis Animation Effect
    Given I have an apache.org account to get sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: Create Column Chart in Spreadsheets

  Scenario: Create and modify a column chart
    Given I launch the application and create a spreadsheet document
    When I input some data in several columns and rows
    And I select these data and from menu 'Insert' then 'Chart' and click 'Finish' button
    Then a default Normal Column chart is created
    When I double click the chart
    Then the chart type is changed
    When I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When I select '3D Look' and choose 'Simple' select 'Box' for 'Shape' option
    Then a Simple Box chart is displayed
    When I select 'Simple' select 'Cylinder' and click 'OK'
    Then a Simple Cylinder chart is displayed
    When I select 'Simple' select 'Cone' and click 'OK'
    Then a Simple Cone chart is displayed
    When I select 'Simple' select 'Pyramid' and click 'OK'
    Then a Simple Pyramid chart is displayed


Feature: Using Existing Data in Table to Create Column Chart in Writer

  Scenario: Create column chart using existing table data
    Given I launch AOO and create a text document
    And I create a table
    When I select the table and click menu 'Insert' then 'Object' then 'Chart'
    Then the 'Chart Wizard' dialog pops up
    When I modify the data in the table
    Then the chart refreshes correctly


Feature: Copy Column to Another Table

  Scenario: Copy column data between tables
    Given I create a new text document
    And I create a table and input some data in cells
    And I format the table
    When I select column(s) and copy
    And I insert another table
    And I paste into a cell ensuring the column is less than the first
    Then the data is pasted from the cell, and the data beyond the second table column are lost
    When I undo
    Then it is successful
    When I redo
    Then it is successful


Feature: Font in Cell Style

  Scenario: Check OOXML support with font in Cell Style
    Given I have an apache.org account to get the sample document
    When I open the sample document MS2007FFCSC_CellStyle_Font.xlsx in MS Excel 2007
    Then I see the attached screenshot
    When I open it in AOO
    Then it can be opened successfully
    When I check the font attributes
    Then it displays the same between MS Excel and AOO Calc


Feature: Built-in TOC Styles Verification

  Scenario: Verify Built-in TOC styles with MS Word 2003
    Given I have a sample file
    When I check the TOC in the first page
    Then it is the same with that in MS Word 2003
    And the jump function works well
    When I update the TOC
    Then the TOC after update is the same as before update


Feature: Cross Reference Endnote Support

  Scenario: Check OOXML support with Cross reference (endnote)
    Given I have an apache.org account to get the sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then I see the attached screenshot
    When I open it in AOO
    Then it can be opened successfully
    When I check the bookmark as a cross reference
    Then it displays the same between MS Word and AOO Writer


Feature: Manual TOC Entry Modification

  Scenario: Manually add, modify, and remove TOC entries after TOC creation
    Given I start AOO and open the sample file TOCSettings-ManuallyAddedModifiedTOCEntry-1
    Then the sample file was opened successfully
    When I check the TOC in the first page
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then save is successful
    When I close the new saved DOC file and repeat the steps for the new saved DOC file in AOO
    Then the same result as corresponding steps is observed
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well
    When I open the original sample file in AOO Writer
    Then the sample file was opened successfully
    When I save it as ODT format and close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When I repeat the above steps for sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2
    Then I observe the same results
