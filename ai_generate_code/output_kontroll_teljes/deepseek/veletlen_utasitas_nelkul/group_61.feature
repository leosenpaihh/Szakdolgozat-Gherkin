# Csoport: 61
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html

Feature: List Style and Animation Emphasis Test Cases

Scenario: Add paragraph style with list style can be imported and exported successfully
  Given launch Apache OpenOffice and new a writer document
  Then new successfully
  When input some text and enable "Styles and Formatting" dialog by "F11" and select "List style" from the tool bar at the top of the dialog
  Then many styles will be shown in the style box
  When select "Numbering list 1" style
  And click "modify..." from context menu and the "Numbering style" dialog pop up
  And select a different numbering style from default one from 'Numbering' list box and click "OK" button to close the dialog
  And select some text and from 'Styles and Formatting' dialog double click style 'Numbering 1' to apply the style
  Then the modified numbering is applied to the text successfully
  When save to odt file and reopen it with AOO and check the numbering
  Then the text in the document shown same effect

Scenario: Check OOXML MS PowerPoint support with feature Change Font Style Basic Emphasis Animation Effect in AOO
  Given need apache.org account to get sample document
  When open the sample document FFCMS2007FFCSD_Animation_ 25.pptx from svn in MS PowerPoint 2007 and play it by main menu or press F5 and see animation effect
  And open it in AOO
  Then it can be opened successfully
  When play it by main menu or press F5
  Then it displays same between MS PowerPoint and AOO Impress
  And manual importance
