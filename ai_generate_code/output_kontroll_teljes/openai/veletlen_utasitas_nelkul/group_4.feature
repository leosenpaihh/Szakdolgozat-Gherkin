# Csoport: 4
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html

Feature: Test Cases for Document and Spreadsheet Operations

  Background:
    Given Open AOO

  Scenario: Cell is not locked after switching from validity cell to source cells
    When Open the sample file
    And On sheet1, select a value for Cell F19
    And Select F14 (Any cell from Cell F14 to F17)
    And Try to enter the edit mode
    Then Verify cells in sheet1 are editable
    And Repeat several times
    
  Scenario: Insert text into a table and verify
    When New a writer document
    Then new successfully
    And Insert a table and input some text in table cell
    Then setting successfully 
    And Save to odt, close and reopen to check the text in table
    Then same with setting in step 2
    And Save to doc, close and reopen to check the text in table
    Then same with setting in step 2
    And Close AOO
    Then close successfully

  Scenario: In-place editing of input fields in read-only mode
    When Start AOO Writer
    Then Start Successfully.
    And Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    And Save as .odt file and change file property to read-only
    When Open the document is in read-only mode, Edit input fields
    Then Enable to edit of Input Fields in read-only mode
    And Check the field shadings for Input Fields
    Then Also the field shadings for Input Fields are visible in read-only mode.

  Scenario: Apply outline to paragraphs in a text document
    When New a Text Document
    And Input some paragraphs
    And Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Outline tab
    Then The Outline style is applied to the paragraph
    And Move cursor to the end of the paragraph, Enter, press Tab key
    Then Level 2 is created
    And Input some text, Enter, press Tab key
    Then Level 3 is created
    And Do step 4 several times
    Then The sub levels are created
    And Select all levels, apply another Outline
    Then The Outline style is applied to the paragraphs

  Scenario: Check OOXML support with Float In Float Down Direction Effect
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx from svn in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Use Spreadsheet to edit and save text CSV
    When Launch AOO and click Database
    And In Database Wizard, check option "Connect to an existing database file" and select "Text" in dropdown listbox, then click "Next"
    And Click "Browse" and select folder where csv file(s) in and click OK
    Then One csv one table, if more csv in this folder, then will get all csv tables
    And Check option "'Comma separated value' files (*.csv)" and click Finish
    Then It can be saved successfully
    And Check Tasks zone
    Then Task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    And Check Description
    Then Nothing in it
    And Check Tables zone
    Then All csv tables are listed
    And Check Preview zone
    Then Select Document, a snapshot of table is listed for each table
    And Check Status bar
    Then Database type: Text; Database name/database file path: C:\\text(for example); User: none; IP: none
