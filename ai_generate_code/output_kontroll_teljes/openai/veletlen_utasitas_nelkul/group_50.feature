# Csoport: 50
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html

Feature: Data Validity Criteria and Paragraph Style Import/Export

Background:
  Given a user has Apache OpenOffice installed

Scenario: Test decimal validity criteria
  Given the user selects a cell range and clicks menu 'Data - Validity', selects Criteria tab
  When the user selects 'Decimal' from 'Allow'
  And the user selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message', clicks ok
  Then the validity dialog is closed
  When the user inputs 0.33333333 in the range, presses 'Enter'
  Then there is no message dialog
  When the user inputs '=1/3' in the range, presses 'Enter'
  Then there is no message dialog
  When the user inputs 0.3 in the range, presses 'Enter'
  Then a stop message dialog appears
  And the number input in the previous step is not accepted
  When the user inputs 0.333333333 in the range, presses 'Enter'
  Then a stop message dialog appears
  And the number input in the previous step is not accepted
  When the user inputs letters in the range, presses 'Enter'
  Then a stop message dialog appears
  And the letters input in the previous step are not accepted

Scenario: List Style Level 7 and Paragraph Style Import/Export
  Given the user launches Apache OpenOffice and creates a new writer document
  Then the document is created successfully
  When the user inputs some text and enables "Styles and Formatting" dialog by "F11"
  And the user selects the "List style" from the toolbar at the top of the dialog
  Then many styles are shown in the style list box
  When the user selects 'List 4' style
  And the user clicks "modify..." from context menu
  Then the "Numbering style" dialog pops up
  When the user selects a different numbering style from the default one from 'Numbering' list box and clicks "OK" button to close the dialog
  And the user selects some paragraphs and double clicks style 'List 4' to apply the style
  Then the selected paragraphs are set to default numbering
  When the user promotes the selected paragraphs to level 7 by clicking the promote button from toolbar 6 times
  Then the modified numbering is applied to the text successfully
  When the user saves to ODT file and reopens it with AOO
  Then the text in the document shows the same effect as the previous step

Scenario: Brush Color Basic Emphasis Animation Effect in AOO
  Given the user has an Apache.org account to get the sample document
  When the user opens the sample document FFCMS2007FFCSD_Animation_35.pptx in MS PowerPoint 2007
  And the user plays it by main menu (or presses F5)
  Then the user sees the animation effect
  When the user opens it in AOO
  Then it can be opened successfully
  When the user plays it by main menu (or presses F5)
  Then it displays the same between MS PowerPoint and AOO Impress
