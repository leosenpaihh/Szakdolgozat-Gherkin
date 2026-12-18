# Csoport: 38
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html

Feature: OOXML Support Tests

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check OOXML(MS PowerPoint) support with feature Vertical Highlight Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx from svn in MS PowerPoint 2007
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS Word) support with feature Underline style, in AOO
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Scenario: Modify content of an Input Field in AOO
    When Start AOO Writer
    Then Start Successfully
    When Open the Fields dialog by (Menu - Insert - Fields - Others)
    Then Open Successfully
    When Type the text that you want to display as a help tip and click "Insert" button
    Then The reference was inserted in Frame successfully
    When While the cursor is inside an Input Field, edit operation
    Then Only text content shall be inserted into Input Fields
    When Apply a formatting while the cursor is inside an Input Field
    Then Applying formatting to text content
    When The insertion of a 'New Paragraph' character inside an Input Field
    Then Shall result into an insertion of a line break
    When Undo/Redo several times inside input field
    Then Undo/Redo successfully
    When Save and Load of documents containing Input Fields
    Then Save and Load of documents containing Input Fields successfully

  Scenario: Create and format chart title in AOO
    When New a Text Document
    When Create a chart with any type in the new created document
    When Chose item via Main Menu-Insert-Titles
    Then The dialog 'Titles' show up correctly
    When Input 'This case' in the input field 'SubTitle'
    When Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'Subtitle' show up correctly
    When Switch to tab page 'Area'
    When Chose 'Color' in the list box in group 'Fill'
    Then A color picker of area show up correctly
    When Chose 'Yellow Green 3' in color picker
    When Press push button 'Reset'
    Then The list box restore to 'none'
    When Chose 'Hatching' in the list box in group 'Fill'
    Then The hatching list box show up correctly
    When Select item 'Blue crossed 45 degrees'
    When Check the check box 'Background color'
    Then the color picker below the check box was enabled
    When Select 'Turquoise 2' in the color picker
    When Press push button 'OK'
    Then The dialog 'Subtitle' closed correctly
    When Chose item via Main Menu-Format-Format Selection
    Then The Dialog 'Subtitle' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Subtitle' closed correctly

  Scenario: Check default character styles in TOC in AOO
    When New Text Document
    When Input two paragraphs
    When Assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then Assign correctly
    When Click 'Insert-Indexes and Tables-Indexes and Tables...'
    Then Insert Index/Table dialog pop up
    When Check the 'LS' and 'LE' tokens in the Structure of TOC
    Then Character Style's default value should be correct

  Scenario: Check OOXML(MS Word) support with feature Comments (WordArt), in AOO
    When Open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Check WordArt text in comment in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Scenario: Handle Input Fields in Microsoft Word binary filter
    When Start AOO Writer
    Then Start Successfully
    When Create a new field by "Create->Field->Others"
    Then The reference was inserted in Frame successfully
    When Save as .doc file ,open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields
    When When imported Microsoft Word FILLIN fields, save as .doc file, open and check input field in MS Office
    Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled
