# Csoport: 11
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1969_Footnotes_Endnotes_PageBreak.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-1946_Cross_reference_figure.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: Test OOXML Support and Data Manipulation in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (PageBreak) in AOO
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Verify that text * cell properties can be applied/modified properly - effects - strikethrough
    Given New a spreadsheet.
    Then New spreadsheet is created.
    When Input data into a cell, then select the cell.
    When Enter 'Format Cells' dialog then active Font Effects tab page.
    When Select an option from strikethrough list, then click OK button.
    Then Preview in preview field should update, and after click OK button strikethrough is applied properly.
    When Repeat steps 3 and 4 several times, try different strikethroughs.
    Then Ditto.
    When Select a cell range which covers the cell mentioned in step 2.
    Then Cells are selected.
    When Check strikethrough in Text and Cell Properties dialog.
    Then Strikethrough is blank if there are more than one strikethroughs in selected range.
    When Select a strikethrough, then click OK button.
    Then Preview in preview field should update, and after click OK button, strikethrough is applied to all selected cells.
    When Undo several times, then redo several times.
    Then Undo and redo should perform properly.
    When Save and close file.
    When Re-open the file and check.
    Then Applied strikethrough should be saved properly.

  Scenario: Check OOXML(MS Word) support with feature Cross reference(figure) in AOO
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Using existing data in table to create Column Chart in SW
    Given Launch AOO and create a SW document.
    When Create table, e.g.
    When Select the table, click menu 'Insert-)Object-)Chart'
    Then 'Chart Wizard' dialog popup.
    When Modify the data in table
    Then Chart refresh correctly

  Scenario: Support 1024 Columns Data - Filter - Advance Filter
    Given Open the sample file
    Then Month
    When Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet, and then enter the criteria for the filter in a row beneath the headers.
    Then Month
    When Select the records to be filtered.
    Then 
    When Click 'Data -) Filter -) Advance Filter'.
    Then The 'Advance Filter' dialog appears.
    When Select the cell range that defines the filter conditions.
    Then Specify that only rows which either have the value 'February' in the Month cells OR a value of under 1800 in the Standard cells will be displayed.
    When Click 'OK' button.
    Then only the records that comply the filter conditions are displayed. The other rows are hidden from view.

  Scenario: Check OOXML(MS PowerPoint) support with feature 50% Amount Transparency Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Data Subtotals Function StDevPpopulation
    Given Launch Application.
    When Create a new spreadsheet document.
    When Insert some data for Subtotals.
    Then 
    When Select the cell range that you want to calculate subtotals for.
    When Click 'Data-) Subtotals'.
    Then The 'Subtotal' dialog appears.
    When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data.
    When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
    When In the 'Use function' box, select the function 'StDevP(population)'.
    When Click 'OK' button.
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
    When Click the cell that contains the result of subtotal.
    Then There is a formula =SUBTOTAL(8,...) shown in formula bar.
