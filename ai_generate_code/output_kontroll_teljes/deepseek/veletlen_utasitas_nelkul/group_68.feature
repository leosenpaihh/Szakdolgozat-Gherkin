# Csoport: 68
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-176_PureText-Spacing.html

Feature: List Style Level 9 Add Paragraph Style

  Scenario: List style of added paragraph style can be exported and imported in AOO
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text, and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When select 'List 5' style
    And click "modify..." from context menu, and the "Numbering style" dialog pop up
    And select a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 5' to apply the style
    Then the selected paragraphs are set default numbering
    When promote paragraphs selected in step 6 to level 9 by clicking promote button from tool bar 8 times
    Then the modified numbering in step 5 is applied to the text successfully
    When save to odt file and reopen it with AOO, and check the numbering
    Then the text in the document shown same effect with previous step

Feature: Adjust Chart Chart Type Area

  Scenario: Adjust chart type to Area and verify settings persist
    Given launch Application and create a sc document and input data, such as Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    When select a range from the data then click Insert-Chart
    And click Finish button and a chart is created on the selected range
    And double-click the chart to chart edit mode
    And click Layout-Chart Type
    Then Chart Type dialog pops up
    When check 'Area' in left panel
    Then Area type is displayed in right panel
    When select one type in type list in right panel
    Then the chart changes to the selected Area type
    When check the option '3D Look'
    Then the chart changes to the setting
    When click OK
    And save and close document then re-open
    Then the chart setting is not lost

Feature: PureText Spacing

  Scenario: Test set spacing between text and verify persistence after save and reopen
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text, and set spacing as condensed between text
    Then setting successfully
    When repeat step 2 for 2 times, and set spacing with expanded, normal
    Then setting successfully
    When save to odt, close and reopen to check the spacing setting
    Then same with setting in step 2 and 3
    When save to doc, close and reopen to check the spacing setting
    Then same with setting in step 2 and 3
    When close AOO
    Then close successfully
