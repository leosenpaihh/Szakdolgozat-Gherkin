# Csoport: 38
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html

Feature: OOXML Support in AOO

  Background:
    Given the user has an Apache.org account to access sample documents

  Scenario Outline: Check OOXML support in AOO
    Given the user opens the sample document <document> in <software>
    When the user plays the presentation
    Then the animation effect displays the same as in <software>
    
    Examples:
      | document                                                  | software               |
      | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx          | MS PowerPoint 2007    |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx   | MS Word 2007          |
      | FFCMS2007FFCSW_Comment_forartword0000.docx               | MS Word 2007          |

  Scenario: Modify Input Field content in AOO
    Given the user starts AOO Writer
    When the user opens the Fields dialog and switches to the Function Tab
    And the user inserts a help tip
    And the user enters text inside an Input Field
    Then only text content should be inserted into Input Fields
    And the user applies formatting inside the Input Field
    And the user inserts a 'New Paragraph' character in the Input Field
    And the user performs Undo/Redo inside the input field
    And the user saves and loads the document
    Then all actions should be successful

  Scenario: Chart Title Formatting in AOO
    Given the user creates a new text document
    And the user creates a chart
    When the user selects to insert titles
    And the user enters a subtitle
    And the user confirms the input
    Then the title should be updated
    When the user formats the title
    Then the formatting dialog should show correctly

  Scenario: Check default TOC structure in AOO
    Given the user creates a new text document
    And the user inputs two paragraphs with different heading styles
    When the user opens the Index/Table dialog
    Then the character style’s default values should be validated

  Scenario: Input Field behavior with Microsoft Word export
    Given the user starts AOO Writer
    When the user creates a new field
    And the user saves the document as a .doc file
    And the user opens it in MS Office
    Then the Input Fields should be exported correctly
    When the user imports Microsoft Word FILLIN fields
    Then they are exported as expected unless help text is filled
