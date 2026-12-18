# Csoport: 38
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html

Feature: Apache OpenOffice Document Compatibility and Functionality Testing

Scenario Outline: Verify OOXML document feature support between MS Office and AOO
  Given I have access to the sample document "<DocumentName>" from "<URL>"
  When I open the document in MS Office
  And I open the document in AOO
  Then the display should be the same between MS Office and AOO

  Examples:
    | DocumentName | URL |
    | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ |
    | FFCMS2007FFCSW_Comment_forartword0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comment/ |

Scenario: Verify Input Field edit operations in AOO Writer
  Given I start AOO Writer
  And I open the Fields dialog via Menu Insert Fields Others and switch to Function Tab
  When I insert a field with help text
  Then the reference should be inserted successfully
  And I can perform edit operations like inserting or deleting text inside the field
  And I can apply formatting to the text content
  And I can insert a new paragraph or line break inside the field
  And I can perform Undo and Redo operations successfully
  And the document can be saved and loaded with input fields preserved

Scenario: Format chart title area
  Given I create a new Text Document
  And I create a chart in the document
  And I open the Titles dialog via Menu Insert Titles
  When I set the SubTitle to "This case" and click OK
  And I right click the title and select Format Title
  And I switch to the Area tab
  And I set the Fill to Color "Yellow Green 3" and press Reset
  Then the list box should restore to none
  When I set the Fill to Hatching "Blue crossed 45 degrees"
  And I check Background color and select "Turquoise 2"
  And I press OK
  Then the dialog should close correctly
  And the Format Selection dialog should display correctly

Scenario: Check default TOC character styles
  Given I have a new Text Document
  And I input two paragraphs and assign them to Heading 1 and Heading 2 styles
  When I open the Index and Table dialog via Menu Insert Indexes and Tables
  Then the LS and LE tokens in the Structure of TOC should have default character style values for levels 1 through 10

Scenario: Verify Input Field MS Word binary filter behavior
  Given I start AOO Writer
  When I create a new field via Create Field Others
  And I save as a .doc file and open in MS Office
  Then the field should be exported as a FORMTEXT field
  When I import Microsoft Word FILLIN fields and save as .doc
  Then they should be exported as FILLIN fields unless help or tooltip text is provided
