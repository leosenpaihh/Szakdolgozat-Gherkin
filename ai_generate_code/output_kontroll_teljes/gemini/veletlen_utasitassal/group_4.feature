# Csoport: 4
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1761_Existing_Text_DB_CSV_Table.html

Feature: Apache OpenOffice Functionality Testing

Scenario: AOOTest-378 Cell is not locked after switch from validity cell to source cells
Given I open the sample file
When I select a value for Cell F19 on sheet1
And I select a cell from the range F14 to F17
Then the cells in sheet1 should be editable

Scenario Outline: AOOTest-180 Insert and save text in table
Given I open AOO and create a new writer document
When I insert a table and input text "<input_text>" in a table cell
And I save the document to "<format>"
And I close and reopen the document
Then the text in the table should match the original input
And I close AOO

Examples:
| input_text | format |
| test insert text in table | odt |
| test insert text in table | doc |

Scenario: AOOTest-2046 Edit of input fields in read-only mode
Given I start AOO Writer
When I create a new field via Insert Field Others
And I save as .odt file and change file property to read-only
And I open the document in read-only mode
And I edit the input fields
Then I should be able to edit the input fields
And the field shadings should be visible

Scenario: AOOTest-678 Apply Outline to paragraph
Given I create a new Text Document
When I input some paragraphs
And I move the cursor in a paragraph and select Format Bullets and Numbering Outline tab
Then the Outline style should be applied to the paragraph
When I press Enter and then Tab at the end of the paragraph
Then Level 2 should be created
When I input text and press Enter and Tab
Then Level 3 should be created
When I select all levels and apply another Outline
Then the new Outline style should be applied to all paragraphs

Scenario: AOOTest-1980 Animation Float In Float Down effect support
Given I have the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx
When I open it in AOO
And I play the presentation
Then it should display the same animation effect as in MS PowerPoint

Scenario: AOOTest-1761 Connect to existing Text DB CSV Table
Given I launch AOO and click Database
When I select Connect to an existing database file and select Text
And I browse to the folder containing csv files
And I select Comma separated value files and click Finish
And I save the project as an odb file
Then the Task items Create Table in Design View and Use Wizard to Create Table should be disabled
And the tables from the csv files should be listed in the Tables zone
And a snapshot of the table should be visible in the Preview zone
