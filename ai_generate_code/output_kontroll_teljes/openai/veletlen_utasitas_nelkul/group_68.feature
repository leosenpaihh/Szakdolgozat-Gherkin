# Csoport: 68
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-176_PureText-Spacing.html

Feature: AOO Test Cases

  Background:
    Given the Apache OpenOffice application is launched

  Scenario: List Style Level 9 - Add Paragraph Style
    When a new writer document is created
    Then the document is created successfully
    When some text is input and "Styles and Formatting" dialog is enabled by "F11", then "List style" is selected from the toolbar
    Then many styles are shown in the style list box
    When "List 5" style is selected
    When "modify..." is clicked from the context menu
    Then the "Numbering style" dialog pops up
    When a different numbering style is selected from the 'Numbering' list box and the "OK" button is clicked
    When some paragraphs are selected and "List 5" style is applied by double clicking
    Then the selected paragraphs are set to default numbering
    When the selected paragraphs are promoted to level 9 by clicking the promote button from the toolbar 8 times
    Then the modified numbering is applied to the text successfully
    When the document is saved as an odt file and reopened with AOO
    Then the text in the document shows the same effect as the previous step

  Scenario: Adjust Chart Type to Area
    When a new spreadsheet document is created and data is input
    When a range from the data is selected and Insert -> Chart is clicked
    Then a chart is created on the selected range
    When the chart is double-clicked to enter chart edit mode
    When Layout -> Chart Type is clicked
    Then the Chart Type dialog pops up
    When 'Area' is checked in the left panel
    Then the area type is displayed in the right panel
    When a type is selected from the type list in the right panel
    Then the chart changes to the selected Area type
    When the "3D Look" option is checked
    Then the chart changes to the setting
    When OK is clicked
    When the document is saved and closed and then reopened
    Then the chart setting is not lost

  Scenario: Pure Text - Spacing
    When a new writer document is created
    Then the document is created successfully
    When some text is input and spacing is set as condensed between text
    Then setting is successful
    When the previous step is repeated for 2 times with expanded and normal spacing
    Then setting is successful
    When the document is saved as an odt file, closed, and reopened to check the spacing
    Then spacing setting is the same as in the previous steps
    When the document is saved as a doc file, closed, and reopened to check the spacing
    Then spacing setting is the same as in the previous steps
    When AOO is closed
    Then AOO is closed successfully
