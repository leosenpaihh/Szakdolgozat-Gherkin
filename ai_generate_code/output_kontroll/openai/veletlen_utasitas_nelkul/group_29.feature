# Csoport: 29
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1812_Multiple_properties.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-106_PureText-Blink.html

Feature: Nested Table Conversion to Text
  Scenario: Convert a table with nested table to text
    Given New a Text Document
    And Create a table, create another table in a cell, and input some data in it
    When Focus the inner table, select menu Table-)Convert -)Table to Text
    Then Convert Table to Text dialog pops up
    When Choose an option for separate text, OK
    Then Convert Table to Text Successfully
    When Undo/Redo
    Then Successfully
    And Manual
    And Importance:

Feature: Animation Emphasis Basic Style
  Scenario: Check support for Style Emphasis Basic Animation Effect
    Given Check OOXML(MS PowerPoint) support with feature Style Emphasis Basic Emphasis Animation Effect in AOO
    And Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Data Subtotals Function
  Scenario: Calculate subtotals in a spreadsheet
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    When Select the cell range that you want to calculate subtotals for
    Then The contents in the first row will be regarded as column labels
    When Click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears
    When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data
    And In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal
    And In the 'Use function' box, select the function 'Var(sample)'
    When Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the cell that contains the result of subtotal
    Then There is a formula =SUBTOTAL(10,...) shown in formula bar

Feature: Footnotes and Endnotes Start At
  Scenario: Check support for Footnotes & Endnotes (StartAt)
    Given Check OOXML(MS Word) support with feature Footnotes&Endnotes (StartAt), in AOO
    And Need apache.org account to get sample document
    When Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

Feature: Apply Bullets from Toolbar
  Scenario: Apply and remove bullets in a text document
    Given New a Text Document
    And Input some paragraphs, make sure Context Sensitive bar is shown
    When Move cursor in one paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraph
    When Click Bullets icon from toolbar again
    Then The Bullets style is removed
    When Select multiple paragraphs, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraphs
    When Click Bullets icon from toolbar again
    Then The default Bullets styles are removed
    And Manual
    And Importance:

Feature: Multiple Properties
  Scenario: Check support for multiple properties in AOO
    Given Check OOXML(MS Word) support with multiple properties, in AOO
    And Need apache.org account to get sample document
    When Open the following sample documents in MS Word 2007
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

Feature: Animation Emphasis Basic Object Color Effect
  Scenario: Check support for Object Color Basic Emphasis Animation Effect
    Given Check OOXML(MS PowerPoint) support with feature Object Color Basic Emphasis Animation Effect in AOO
    And Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_45.pptx in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Support for Sorting with 1024 Columns
  Scenario: Sort data in a spreadsheet
    Given Launch application then create a spreadsheet document
    When Input some data then click Data-)Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then Verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    Then Re-open document and select the data and click Data-)Sort again
    When In Sort dialog, change another item in 'Sort by' list and choose 'Descending' and click OK
    Then Verify data is sorted by the selected item descending

Feature: Pure Text Blink Effect
  Scenario: Test text blink effect in a document
    Given Open AOO
    When New a writer document
    Then new successfully
    When Insert some text and set blink effect for text
    Then setting successfully
    When Save to odt, close and reopen to check text blink effect
    Then same with step 2
    When Save to doc, close and reopen to check text blink effect
    Then same with step 2
    When Close AOO
    Then close successfully
