# Csoport: 38
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html

Feature: AOOTest-1914 Animation Emphasis Basic Vertical Highlight Effect
Scenario: Check OOXML(MS PowerPoint) support with feature Vertical Highlight Basic Emphasis Animation Effect in AOO
Given I have an apache.org account
When I open the sample document FFCMS2007FFCSW_Animation_VerticalGrow0010.pptx in MS PowerPoint 2007
And I play the animation effect
And I open the document in AOO
Then it opens successfully
And the animation displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-1835 Column width and space
Scenario: Check OOXML(MS Word) support with feature Underline style, in AOO
Given I have an apache.org account
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
And I open it in AOO
Then it opens successfully
And the character styles display the same between MS Word and AOO Writer

Feature: AOOTest-2016 Text Input Field-Edit content input Fields
Background:
Given I open AOO
Scenario: Modify or provide the content of an Input Field
Given I start AOO Writer
And I open the Fields dialog via Menu Insert Fields Others on the Function tab
When I type help tip text and click the Insert button
Then the reference is inserted in the Frame successfully
When I edit the Input Field by inserting or deleting text
Then only text content shall be inserted into Input Fields
When I apply formatting to the Input Field
Then formatting is applied to the text content
When I press the ENTER-Key inside an Input Field
Then it results in the insertion of a line break
When I perform Undo/Redo several times
Then Undo/Redo is successful
When I save and load the document
Then the document is saved and loaded successfully

Feature: AOOTest-647 Writer Chart Title Format DLG Area
Scenario: Format Chart Title Area
Given I create a new Text Document
And I create a chart in the document
When I choose Insert Titles
Then the Titles dialog shows up correctly
When I input This case in the SubTitle field
And I press OK
Then the dialog closes correctly
When I right click on the new title and choose Format Title
Then the Subtitle dialog shows up correctly
And I switch to the Area tab
And I choose Color in the Fill list box
Then a color picker appears
When I choose Yellow Green 3 and press Reset
Then the list box restores to none
When I choose Hatching and select Blue crossed 45 degrees
And I check Background color and select Turquoise 2
And I press OK
Then the dialog closes correctly
When I choose Format Format Selection
Then the Subtitle dialog appears
And I press Cancel
Then the dialog closes correctly

Feature: AOOTest-655 Default jumping TOC--default Character style
Scenario: Check default character style in TOC
Given I have a new Text Document
When I input two paragraphs
And I assign the first to Heading 1 and the second to Heading 2
And I click Insert Indexes and Tables Indexes and Tables
Then the Insert Index/Table dialog pops up
And the LS and LE tokens in the Structure of TOC show the default character style
And Level 2-10 are the same as the previous step

Feature: AOOTest-1871 Comments WordArt
Scenario: Check OOXML(MS Word) support with feature Comments WordArt in AOO
Given I have an apache.org account
When I open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx in MS Word 2007
And I open it in AOO
Then it opens successfully
And the WordArt text in the comment displays the same between MS Word and AOO Writer

Feature: AOOTest-2047 Text Input Field-Microsoft Word binary filter 2
Background:
Given I open AOO
Scenario: Validate Input Field behavior with MS Word binary filter
Given I start AOO Writer
When I create a new field via Create Field Others
Then the reference is inserted in the Frame successfully
When I save as a .doc file and check the input field in MS Office
Then the Input Fields are exported as Microsoft Word FORMTEXT fields
When I import Microsoft Word FILLIN fields and save as .doc
Then they are exported as Microsoft Word FILLIN fields
