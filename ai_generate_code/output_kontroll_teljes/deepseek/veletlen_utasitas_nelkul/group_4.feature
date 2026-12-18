# Csoport: 4
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html

Feature: AOOTest-378 Cell is not locked after switch from validity cell to source cells

Scenario: Verify cells remain editable after switching from validity cell to source cells
Given the sample file is open
When on sheet1, I select a value for Cell F19
And I select F14 (any cell from Cell F14 to F17)
And I try to enter edit mode
Then cells in sheet1 are editable
When I repeat several times
Then the same expected result is observed

Feature: AOOTest-180 PureText Insert in Table

Scenario: Insert text in table and verify after save and reopen
Given AOO is open
When I create a new writer document
Then the new document is created successfully
When I insert a table and input some text in a table cell
Then the setting is successful
When I save to odt, close, and reopen to check the text in the table
Then the text is the same as the setting in step 2
When I save to doc, close, and reopen to check the text in the table
Then the text is the same as the setting in step 2
When I close AOO
Then AOO closes successfully

Feature: AOOTest-2046 User Variable Input Field Edit of input fields in read-only mode

Scenario: Edit input fields in read-only mode
Given AOO is open
When I start AOO Writer
Then Writer starts successfully
When I create a new field by "Create->Field->Others..."
Then the reference is inserted in Frame successfully
When I save as .odt file and change file property to read-only
Then the file is saved as read-only
When I open the document in read-only mode and edit input fields
Then editing of input fields is enabled in read-only mode
When I check the field shadings for input fields
Then the field shadings for input fields are also visible in read-only mode

Feature: AOOTest-678 Apply Outline to paragraph

Scenario: Apply Outline style to paragraphs
Given a new Text Document is created
When I input some paragraphs
Then paragraphs are entered
When I move the cursor into one paragraph and select menu Format->Bullets and Numbering in Outline tab
Then the Outline style is applied to the paragraph
When I move the cursor to the end of the paragraph, press Enter, and press Tab
Then Level 2 is created
When I input some text, press Enter, and press Tab
Then Level 3 is created
When I do step 4 several times
Then the sub levels are created
When I select all levels and apply another Outline
Then the Outline style is applied to the paragraphs

Feature: AOOTest-1980 Animation Entrance Float In Float Down Direction Effect

Scenario: Check OOXML support for Float In Float Down Direction Effect entrance animation
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5, and see the animation effect
Then the animation effect is observed in MS PowerPoint
When I open it in AOO
Then it can be opened successfully
When I play it by main menu or press F5
Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-1761 Existing Text DB CSV Table

Scenario: Connect to existing text CSV files as database tables
Given Spreadsheet is used to edit and save one or more text csv
When I launch AOO and click Database
Then the Database Wizard opens
When in Database Wizard, I check option "Connect to an existing database file" and select "Text" in dropdown listbox, then click "Next"
Then the next wizard page appears
When I click "Browse" and select the folder where csv file(s) are and click OK
Then one csv is one table, and if more csv in this folder, all csv tables are retrieved
When I check option "'Comma separated value' files (*.csv)" and click Finish
Then the wizard finishes
When I save it as an odb file
Then it can be saved successfully
When I check the Tasks zone
Then task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
When I check the Description zone
Then nothing is in it
When I check the Tables zone
Then all csv tables are listed
When I check the Preview zone and select Document
Then a snapshot of the table is listed for each table
When I check the Status bar
Then the database type is Text, database name/database file path is C:\text (for example), user is none, and IP is none
