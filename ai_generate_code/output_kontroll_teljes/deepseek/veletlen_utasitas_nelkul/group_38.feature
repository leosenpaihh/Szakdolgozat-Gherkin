# Csoport: 38
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html

Feature: AOOTest-1914 Animation Emphasis Basic Vertical Highlight Effect
  Scenario: Check OOXML MS PowerPoint support with feature Vertical Highlight Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: AOOTest-1835 Column width and space
  Scenario: Check OOXML MS Word support with feature Underline style in AOO
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: AOOTest-2016 Text Input Field Edit content input Fields
  Scenario: To modify or provide the content of an Input Field it is possible to directly perform the corresponding edit operations inside the document's text area
    Given Start AOO Writer
    Then Start Successfully
    When Open the Fields dialog by Menu Insert Fields Others on pane Functions Switch to Function Tab
    Then Open Successfully
    When Type the text that you want to display as a help tip when you rest the mouse pointer over the field and click Insert button
    Then The reference was inserted in Frame successfully
    When While the cursor is inside an Input Field inside the document's text area edit operation such as insert texts delete texts
    Then Only text content shall be inserted into Input Fields
    When Apply a formatting while the cursor is inside an Input Field
    Then Applying formatting to text content
    When The insertion of a New Paragraph character or the key input of the ENTER-Key inside an Input Field
    Then Shall result into an insertion of a line break
    When Undo/Redo several times inside input field
    Then Undo/Redo successfully
    When Save and Load of documents containing Input Fields
    Then Save and Load of documents containing Input Fields successfully

Feature: AOOTest-647 Writer Chart Title Format DLG Area
  Scenario: Writer Chart Title Format DLG Area
    Given New a Text Document
    When Create a chart with any type in the new created document
    Then
    When Chose item via Main Menu Insert Titles
    Then The dialog Titles show up correctly
    When Input This case in the input field SubTitle
    Then
    When Press push button OK
    Then The dialog closed correctly
    When Pick up the new created title and right click on it
    Then The context menu show up correctly
    When Chose item Format Title
    Then The dialog Subtitle show up correctly
    When switch to tab page Area
    Then
    When Chose Color in the list box in group Fill
    Then A color picker of area show up correctly
    When Chose Yellow Green 3 in color picker
    Then
    When Press push button Reset
    Then The list box restore to none
    When Chose Hatching in the list box in group Fill
    Then The hatching list box show up correctly
    When Select item Blue crossed 45 degrees
    Then
    When Check the check box Background color
    Then the color picker below the check box was enabled
    When select Turquoise 2 in the color picker
    Then
    When Press push button OK
    Then The dialog Subtitle closed correctly
    When Chose item via Main Menu Format Format Selection
    Then The Dialog Subtitle should be show up correctly
    When Press push button Cancel
    Then The dialog Subtitle closed correctly
    When Manual
    Then Importance

Feature: AOOTest-655 Default jumping TOC default Character style
  Scenario: Default jumping TOC default Character style
    Given New Text Document
    When Input two paragraphs
    Then
    When Assign the first paragraph to Heading 1 style and the second Heading 2 style
    Then Assign correctly
    When Click Insert Indexes and Tables Indexes and Tables
    Then Insert Index/Table dialog pop up
    When Check the LS and LE tokes in the Structure of TOC
    Then Character Style's default value should be
    When Check Level 2-10
    Then It should same as step 5

Feature: AOOTest-1871 Comments WordArt
  Scenario: Check OOXML MS Word support with feature Comments WordArt in AOO
    Given Open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check WordArt text in comment in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: AOOTest-2047 Text Input Field Microsoft Word binary filter 2
  Scenario: To enable the user to enter respectively leave an Input Field special hidden characters are inserted for the cursor traveling
    Given Start AOO Writer
    Then Start Successfully
    When Create a new field by Create Field Others
    Then The reference was inserted in Frame successfully
    When Save as .doc file open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields
    When When imported Microsoft Word FILLIN fields save as .doc file open and check input field in MS Office
    Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled
