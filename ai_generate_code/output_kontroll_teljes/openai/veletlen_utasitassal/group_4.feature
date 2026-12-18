# Csoport: 4
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html

Feature: Application Functionality Tests

  Background:
    Given the application is open

  Scenario Outline: Test cell locking functionality
    Given I open the sample file
    And I select a value for Cell F19 on sheet1
    And I select F14 (Any cell from Cell F14 to F17)
    When I try to enter the edit mode
    Then I verify cells in sheet1 are editable
    And I repeat several times

  Scenario Outline: Insert text in table and verify
    Given I create a new writer document
    When I insert a table and input some text in a table cell
    Then I verify the setting is successful
    When I save to odt and close the document
    And I reopen to check the text in the table
    Then I verify it is the same as the setting in step 2
    When I save to doc and close the document
    And I reopen to check the text in the table
    Then I verify it is the same as the setting in step 2
    When I close AOO
    Then I verify it is closed successfully

  Scenario: Edit input fields in read-only mode
    Given I start AOO Writer
    When I create a new field by "Create->Field->Others..."
    Then I verify the reference is inserted in Frame successfully
    When I save as .odt file and change file property to read-only
    And I open the document in read-only mode
    Then I check I can edit input fields
    And I verify the field shadings for Input Fields are visible in read-only mode

  Scenario Outline: Apply Outline to paragraphs
    Given I create a new text document
    When I input some paragraphs
    And I move the cursor in one paragraph and select Format->Bullets and Numbering in Outline tab
    Then I verify the Outline style is applied to the paragraph
    When I move the cursor to the end of the paragraph, enter, and press the Tab key
    Then I verify Level 2 is created
    When I input some text, enter, and press the Tab key
    Then I verify Level 3 is created
    And I repeat the previous step several times
    Then I verify sub-levels are created
    When I select all levels and apply another Outline
    Then I verify the Outline style is applied to the paragraphs

  Scenario: Verify Float In Float Down Direction Effect Animation
    Given I need an apache.org account to get the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx from svn in MS PowerPoint 2007
    And I play it via the main menu or press F5
    Then I verify the animation effect is displayed
    When I open it in AOO
    Then I verify it can be opened successfully
    When I play it via the main menu or press F5
    Then I verify it displays the same between MS PowerPoint and AOO Impress

  Scenario: Edit and save existing text CSV database
    Given I launch AOO and click Database
    When I in Database Wizard, check option "Connect to an existing database file" and select "Text" in dropdown listbox, then click "Next"
    And I click "Browse" and select the folder where csv file(s) are and click OK
    Then I verify one csv corresponds to one table
    When I check option "Comma separated value files (*.csv)" and click Finish
    Then I verify it can be saved successfully as an odb file
    When I check the Tasks zone
    Then I verify "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    When I check the Description
    Then I verify there is nothing in it
    When I check the Tables zone
    Then I verify all csv tables are listed
    When I check the Preview zone
    Then I verify a snapshot of the table is listed for each table
    When I check the Status bar
    Then I verify the Database type is Text; Database name/database file path: C:\\text(for example); User: none; IP: none
