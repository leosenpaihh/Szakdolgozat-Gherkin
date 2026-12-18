# Csoport: 68
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-176_PureText-Spacing.html

Feature: List style and paragraph style export import

Scenario: The list style of added paragraph style can be exported and imported in AOO
Given launch Apache OpenOffice and new a writer document
When input some text,and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog
And Select 'List 5' style
And click "modify..." from context menu, and the "Numbering style" dialog pop up,
And Selelct a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
And Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 5' to apply the style
And Promote paragraphs selected in step 6 to level 9 by clicking promote button from tool bar 8 times
And Save to odt file and reopen it with AOO, and check the numbering
Then the text in the document shown same effect with previous step

Feature: Adjust chart type to Area

Scenario: Adjust chart type to Area
Given Launch Application and create a sc document and input data
When Select a range from the data then click Insert-)Chart
And Click Finish button and a chart is created on the selected range
And Double-click the chart to chart edit mode
And Click Layout-)Chart Type
And Check 'Area' in left panel
And Select one type in type list in right panel
And Check the option '3D Look'
And Click OK
Then Save and close document then re-open, the chart setting is not lost

Feature: Set spacing between text

Background:
Given open AOO

Scenario: Test set spacing between text
Given new a writer document
When input some text,and set spacing as condensed between text
And repeat step 2 for 2 times,and set spacing with expanded,normal
And save to odt,close and reopen to check the spacing setting
And save to doc,close and reopen to check the spacing setting
And close AOO
Then the spacing between text is preserved correctly
