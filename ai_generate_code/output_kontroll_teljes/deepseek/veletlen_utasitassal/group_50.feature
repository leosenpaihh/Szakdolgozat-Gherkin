# Csoport: 50
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html

Feature: Data Validity, List Style, and Animation Tests

Scenario: AOOTest-385 Data Validity Criteria Decimal equal
  Given a new spreadsheet is created
  And a cell range is selected
  When the user opens the menu "Data -> Validity"
  And selects the "Criteria" tab
  And selects "Decimal" from the "Allow" list
  And selects the "Error Alert" tab
  And checks "Show error message when invalid values are entered"
  And enters error messages and clicks OK
  Then the Validity dialog is closed
  When the value 0.33333333 is entered in the range and Enter is pressed
  Then no message dialog appears
  When the formula =1/3 is entered in the range and Enter is pressed
  Then no message dialog appears
  When the value 0.3 is entered in the range and Enter is pressed
  Then a stop message dialog appears
  When Enter is pressed
  Then the number 0.3 is not accepted
  When the value 0.333333333 is entered in the range and Enter is pressed
  Then a stop message dialog appears
  When Enter is pressed
  Then the number 0.333333333 is not accepted
  When letters are entered in the range and Enter is pressed
  Then a stop message dialog appears
  When Enter is pressed
  Then the letters are not accepted

Scenario: AOOTest-206 List Style Level 7 with added Paragraph style
  Given Apache OpenOffice is launched and a new Writer document is created
  When some text is entered
  And the "Styles and Formatting" dialog is enabled by pressing F11
  And the "List style" category is selected
  Then many styles are shown in the style list box
  When the "List 4" style is selected
  And "modify..." is clicked from the context menu
  Then the "Numbering style" dialog appears
  When a different numbering style is selected from the "Numbering" list box and OK is clicked
  And some paragraphs are selected and the "List 4" style is double-clicked in the "Styles and Formatting" dialog
  Then the selected paragraphs are set to default numbering
  When the promote button is clicked 6 times to promote the paragraphs to level 7
  Then the modified numbering is applied to the text successfully
  When the document is saved to an odt file and reopened with AOO
  Then the numbering shown matches the previous step

Scenario: AOOTest-1785 Animation Emphasis Basic Brush Color Effect
  Given the sample document FFCMS2007FFCSD_Animation_35.pptx is opened in MS PowerPoint 2007 and played with F5
  When the same document is opened in AOO
  Then it can be opened successfully
  When it is played with F5
  Then it displays the same animation effect between MS PowerPoint and AOO Impress
