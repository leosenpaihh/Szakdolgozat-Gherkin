# Csoport: 61
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html

Feature: List Style and Animation Effects in AOO

Background:
  Given the user has Apache OpenOffice installed

Scenario: Import and export list style of paragraph
  Given the user launches Apache OpenOffice and creates a new writer document
  When the user inputs some text and enables the "Styles and Formatting" dialog by pressing "F11"
  And the user selects "List style" from the toolbar at the top of the dialog
  Then many styles will be shown in the style box
  When the user selects "Numbering list 1" style
  And the user clicks "modify..." from the context menu
  Then the "Numbering style" dialog pops up
  When the user selects a different numbering style from the default one in the 'Numbering' list box and clicks the "OK" button to close the dialog
  And the user selects some text and double clicks style 'Numbering 1' from the 'Styles and Formatting' dialog
  Then the modified numbering is applied to the text successfully
  When the user saves to an ODT file and reopens it with AOO
  Then the text in the document shows the same effect as in the previous step

Scenario: Change Font Style Basic Emphasis Animation Effect in AOO
  Given the user has an Apache.org account to get the sample document
  When the user opens the sample document FFCMS2007FFCSD_Animation_25.pptx from the specified SVN link in MS PowerPoint 2007
  And the user plays it by the main menu or presses F5
  Then the animation effect is displayed (see attached screenshot: FFCMS2007FFCSD_Animation_25.jpg)
  When the user opens the same document in AOO
  Then it can be opened successfully
  When the user plays it by the main menu or presses F5
  Then it displays the same animation between MS PowerPoint and AOO Impress
