# Csoport: 4
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html

Feature: Spreadsheet cell editability after switching from validity cell to source cells

  Scenario: Cell is not locked after switching from validity cell to source cells
    Given the sample file is open
    When I select a value for Cell F19 on sheet1
    And I select F14
    And I try to enter edit mode
    Then the cells in sheet1 are editable
    When I repeat the above steps several times
    Then the same result is observed each time

Feature: Insert pure text in a table

  Scenario: Insert text in table and verify after save and reopen
    Given AOO is open
    When I create a new Writer document
    Then the new document is created successfully
    When I insert a table and input some text in a table cell
    Then the settings are applied successfully
    When I save to odt, close and reopen to check the text in the table
    Then the text is the same as in step 2
    When I save to doc, close and reopen to check the text in the table
    Then the text is the same as in step 2
    When I close AOO
    Then AOO closes successfully

Feature: User variable input field editing in read-only mode

  Scenario: Edit input fields in read-only mode
    Given AOO is open
    When I start AOO Writer
    Then AOO Writer starts successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference is inserted in the frame successfully
    When I save as an odt file and change the file property to read-only
    And I open the document in read-only mode and edit input fields
    Then editing of input fields is enabled in read-only mode
    When I check the field shadings for input fields
    Then the field shadings for input fields are visible in read-only mode

Feature: Apply outline to paragraph

  Scenario: Apply outline style to paragraphs
    Given a new text document is created
    When I input some paragraphs
    And I move the cursor into one paragraph and select menu Format->Bullets and Numbering in the Outline tab
    Then the outline style is applied to the paragraph
    When I move the cursor to the end of the paragraph, press Enter and press Tab
    Then level 2 is created
    When I input some text, press Enter and press Tab
    Then level 3 is created
    When I repeat step 4 several times
    Then the sub levels are created
    When I select all levels and apply another outline
    Then the outline style is applied to the paragraphs

Feature: Animation entrance float in float down direction effect

  Scenario: Check OOXML float in float down direction entrance animation effect
    Given the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx is opened in MS PowerPoint 2007 and played by main menu or F5 to see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Existing text CSV database table

  Scenario: Connect to existing text CSV database
    Given Spreadsheet is used to edit and save one or more text csv files
    When I launch AOO and click Database
    And in Database Wizard I check "Connect to an existing database file" and select "Text" in the dropdown listbox and click "Next"
    And I click "Browse" and select the folder where csv file(s) are and click OK
    Then one csv gives one table and if more csv files are in the folder all csv tables are obtained
    When I check "'Comma separated value' files (*.csv)" and click Finish
    And I save it as an odb file
    Then it can be saved successfully
    When I check the Tasks zone
    Then task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    When I check Description
    Then there is nothing in it
    When I check the Tables zone
    Then all csv tables are listed
    When I check the Preview zone
    Then selecting Document shows a snapshot of the table for each table
    When I check the Status bar
    Then Database type is Text, Database name/database file path is C:\text (for example), User is none and IP is none
