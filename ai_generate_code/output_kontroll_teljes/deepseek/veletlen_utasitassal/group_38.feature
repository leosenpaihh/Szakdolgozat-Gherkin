# Csoport: 38
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html

Feature: OOXML and Writer Feature Support

  Scenario: AOOTest-1914 Animation Emphasis Basic Vertical Highlight Effect
    Given the sample document FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx is opened in MS PowerPoint 2007
    When the document is played by main menu or pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed
    When the same document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1835 Column Width and Space - Underline Style
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When the same document is opened in AOO
    Then it can be opened successfully
    When the character styles are checked in both MS Word 2007 and AOO Writer
    Then it displays the same between MS Word and AOO Writer

  Scenario: AOOTest-2016 Text Input Field Edit Content Input Fields
    Given AOO Writer is started successfully
    When the Fields dialog is opened by Menu Insert Fields Others on pane Functions and switched to Function Tab
    Then the dialog opens successfully
    When the text for the help tip is typed and the Insert button is clicked
    Then the reference is inserted in the frame successfully
    When the cursor is inside an Input Field inside the document text area and edit operations such as insert or delete texts are performed
    Then only text content is inserted into Input Fields
    When formatting is applied while the cursor is inside an Input Field
    Then formatting is applied to text content
    When a New Paragraph character or the ENTER key is input inside an Input Field
    Then it results in an insertion of a line break
    When Undo and Redo are performed several times inside the input field
    Then Undo and Redo succeed
    When documents containing Input Fields are saved and loaded
    Then saving and loading of documents containing Input Fields succeeds

  Scenario: AOOTest-647 Writer Chart Title Format Dialog Area
    Given a new Text Document is created
    And a chart of any type is created in the new document
    When Insert Titles is chosen via Main Menu
    Then the Titles dialog shows up correctly
    When This case is input in the SubTitle input field
    And the OK button is pressed
    Then the dialog closes correctly
    When the new created title is picked up and right clicked
    Then the context menu shows up correctly
    When Format Title is chosen
    Then the Subtitle dialog shows up correctly
    When the Area tab page is switched to
    And Color is chosen in the list box in group Fill
    Then a color picker of area shows up correctly
    When Yellow Green 3 is chosen in the color picker
    And the Reset button is pressed
    Then the list box restores to none
    When Hatching is chosen in the list box in group Fill
    Then the hatching list box shows up correctly
    When Blue crossed 45 degrees is selected
    And the Background color check box is checked
    Then the color picker below the check box is enabled
    When Turquoise 2 is selected in the color picker
    And the OK button is pressed
    Then the Subtitle dialog closes correctly
    When Format Selection is chosen via Main Menu
    Then the Subtitle dialog shows up correctly
    When the Cancel button is pressed
    Then the Subtitle dialog closes correctly

  Scenario: AOOTest-655 Default Jumping TOC - Default Character Style
    Given a new Text Document is created
    When two paragraphs are input
    And the first paragraph is assigned to Heading 1 style and the second to Heading 2 style
    Then the styles are assigned correctly
    When Insert Indexes and Tables Indexes and Tables is clicked
    Then the Insert Index/Table dialog pops up
    When the LS and LE tokens are checked in the Structure of TOC
    Then the Character Style default value is correct
    When Level 2 to 10 are checked
    Then it is the same as the previous check

  Scenario: AOOTest-1871 Comments WordArt
    Given the sample document FFCMS2007FFCSW_Comment_forartword0000.docx is opened in MS Word 2007
    When the same document is opened in AOO
    Then it can be opened successfully
    When the WordArt text in comment is checked in both MS Word 2007 and AOO Writer
    Then it displays the same between MS Word and AOO Writer

  Scenario: AOOTest-2047 Text Input Field Microsoft Word Binary Filter
    Given AOO Writer is started successfully
    When a new field is created by Create Field Others
    Then the reference is inserted in the frame successfully
    When the document is saved as a .doc file and the input field is checked in MS Office
    Then in general Input Fields are exported as Microsoft Word FORMTEXT fields
    When imported Microsoft Word FILLIN fields are saved as a .doc file and the input field is checked in MS Office
    Then these are exported as Microsoft Word FILLIN fields unless the Input Field help text or tooltip text is filled
