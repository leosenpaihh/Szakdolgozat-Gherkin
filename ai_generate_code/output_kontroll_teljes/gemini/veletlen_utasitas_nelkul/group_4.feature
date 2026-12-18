# Csoport: 4
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html

Feature: Cell locking behavior after switching

Scenario: Verify cell is not locked after switching from validity cell to source cells
Given a sample file is opened
When I select a value for Cell F19 on sheet1
And I select a cell from F14 to F17
And I try to enter the edit mode
Then cells in sheet1 should be editable
And I repeat the action several times

Feature: Insert text in table and verify persistence

Scenario: Test insert text in table
Given AOO is open
When I create a new writer document
And I insert a table and input some text in a table cell
And I save to odt, close and reopen to check the text in table
Then the text should match the settings
And I save to doc, close and reopen to check the text in table
Then the text should match the settings
And I close AOO

Feature: Edit input fields in read-only mode

Scenario: In-place editing of Input Fields is allowed when the document is in read-only mode
Given AOO is open
When I start AOO Writer
And I create a new field by Create->Field->Others...
And I save as .odt file and change file property to read-only
And I open the document in read-only mode and edit input fields
Then I should be able to edit the Input Fields
And the field shadings for Input Fields should be visible in read-only mode

Feature: Apply Outline to paragraph

Scenario: Verify applying outline to paragraphs
Given a new text document
When I input some paragraphs
And I move the cursor in one paragraph and select menu Format->Bullets and Numbering in Outline tab
Then the Outline style is applied to the paragraph
When I move the cursor to the end of the paragraph, press Enter, and press Tab key
Then Level 2 is created
When I input some text, press Enter, and press Tab key
Then Level 3 is created
And I repeat the sub-level creation several times
When I select all levels and apply another Outline
Then the new Outline style is applied to the paragraphs

Feature: Animation Entrance Float In Float Down Direction Effect

Scenario: Check OOXML support with Float In Float Down Direction Effect
Given I have the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx
When I open it in AOO
Then it should open successfully
When I play the presentation by main menu or press F5
Then it should display the same effect as in MS PowerPoint

Feature: Existing Text DB CSV Table

Background:
Given I use Spreadsheet to edit/save one or more text csv files

Scenario: Test connection to existing text database
When I launch AOO and click Database
And in the Database Wizard, I select "Connect to an existing database file" and choose "Text"
And I browse to select the folder where csv files are located
And I check the option "Comma separated value" files (*.csv) and click Finish
And I save it as an odb file
Then it should be saved successfully
And the "Create Table in Design View" and "Use Wizard to Create Table" tasks should be disabled
And the description should be empty
And all csv tables should be listed in the Tables zone
And a snapshot of the table should be listed in the Preview zone for each table
And the status bar should show the correct database type, path, and user details
