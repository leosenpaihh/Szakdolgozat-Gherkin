# Csoport: 11
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1969_Footnotes_Endnotes_PageBreak.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-1946_Cross_reference_figure.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: OOXML Support and Functionality in AOO

  Background:
    Given an apache.org account to access sample documents

  Scenario Outline: Check OOXML support in AOO
    Given Open the sample document <document> in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the <feature> in both applications
    Then It displays same between MS Word and AOO Writer

  Examples:
    | document                                          | feature                                            |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx   | Footnotes & Endnotes                               |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx   | Cross reference (figure)                          |

  Scenario: Verify strikethrough effect in cell properties
    Given New a spreadsheet
    And Input data into a cell and select the cell
    When Enter 'Format Cells' dialog and activate Font Effects tab page
    And Select an option from the strikethrough list and click OK button
    Then Preview in preview field should update
    And Strikethrough is applied properly
    And Repeat steps 3 and 4 several times with different strikethroughs
    And Select a cell range which covers the cell mentioned
    Then Check strikethrough in Text and Cell Properties dialog
    And Strikethrough is blank if there are more than one strikethroughs
    When Select a strikethrough and click OK button
    Then Preview in preview field should update
    And Strikethrough is applied to all selected cells
    And Undo and redo should perform properly
    And Save and close file
    When Re-open the file
    Then Applied strikethrough should be saved properly

  Scenario: Create Column Chart using existing data in table
    Given Launch AOO and create a SW document
    When Create a table
    And Select the table and click menu 'Insert)Object)Chart'
    Then 'Chart Wizard' dialog should popup
    And Modify the data in the table
    Then Chart should refresh correctly

  Scenario: Verify Advance Filter functionality
    Given Open the sample file
    When Copy the column headers to an empty area and enter filter criteria
    And Select the records to be filtered
    And Click 'Data-) Filter-) Advance Filter'
    Then The 'Advance Filter' dialog appears
    And Select the cell range defining the filter conditions
    When Click 'OK' button
    Then Only records complying with the filter conditions are displayed

  Scenario Outline: Check 50% Amount Transparency Basic Emphasis Animation Effect support
    Given Open the sample document <document> in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect 
    When Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Examples:
    | document                                           |
    | FFCMS2007FFCSD_Animation_Transparency0020.pptx   |

  Scenario: Verify Subtotals with StDevP population function
    Given Launch Application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    When Select the cell range for subtotals
    And Click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears
    And In the 'Group by' combo box select column label
    And In the 'Calculate subtotals for' box, select the column labels
    And In the 'Use function' box, select the function 'StDevP(population)'
    When Click 'OK' button
    Then The subtotal result is displayed in hierarchy
    And There is a formula =SUBTOTAL(8,...) shown in formula bar
