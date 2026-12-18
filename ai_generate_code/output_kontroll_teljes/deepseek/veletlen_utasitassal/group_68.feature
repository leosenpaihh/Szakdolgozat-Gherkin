# Csoport: 68
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-176_PureText-Spacing.html

Feature: List style level 9 paragraph style import and export
  Scenario: Export and import a modified list style applied at level 9
    Given Apache OpenOffice is launched and a new Writer document is created
    And some text is input
    And the Styles and Formatting dialog is enabled by F11
    When the List style category is selected from the toolbar of the dialog
    Then many styles are shown in the style list box
    When the List 5 style is selected
    And modify is clicked from the context menu
    Then the Numbering style dialog pops up
    When a different numbering style is selected from the Numbering list box and OK is clicked
    Then the dialog closes
    When some paragraphs are selected and List 5 is double-clicked in the Styles and Formatting dialog
    Then the selected paragraphs are set to default numbering
    When the promote button is clicked 8 times for the selected paragraphs
    Then the modified numbering is applied to the text successfully
    When the document is saved to an odt file and reopened with AOO
    Then the numbering shown in the document matches the previous effect

Feature: Adjust chart chart type to Area
  Background:
    Given Apache OpenOffice is launched and a spreadsheet document is created
    And data is input with columns Item, Units, Counts, Total including Binders, Desk, PEN, Pen Sets, and Pencils
    And a range from the data is selected and Insert Chart is clicked
    And Finish is clicked and a chart is created on the selected range
    And the chart is double-clicked to enter chart edit mode

  Scenario: Change chart type to Area and preserve setting after reopening
    When Layout Chart Type is clicked
    Then the Chart Type dialog pops up
    When Area is checked in the left panel
    Then Area type is displayed in the right panel
    When one type is selected in the type list in the right panel
    Then the chart changes to the selected Area type
    When the 3D Look option is checked
    Then the chart changes to the setting
    When OK is clicked
    Then the dialog closes
    When the document is saved, closed, and reopened
    Then the chart setting is not lost

Feature: Pure text spacing settings
  Scenario: Set condensed, expanded, and normal spacing and verify after saving
    Given Apache OpenOffice is opened
    And a new Writer document is created
    When some text is input and spacing is set as condensed between text
    Then the spacing setting succeeds
    When the condensed spacing is applied 2 more times
    And spacing is set with expanded and normal
    Then the spacing setting succeeds
    When the document is saved to odt, closed, and reopened
    Then the spacing setting matches steps 2 and 3
    When the document is saved to doc, closed, and reopened
    Then the spacing setting matches steps 2 and 3
    When AOO is closed
    Then AOO closes successfully
