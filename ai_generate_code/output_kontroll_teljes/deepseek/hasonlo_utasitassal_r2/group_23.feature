# Csoport: 23
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Writer Chart Title Format Dialog

  Scenario Outline: Verify formatting options for chart titles
    Given a new text document is created
    And a chart with any type is created in the document
    When the user chooses Insert - Titles from the main menu
    Then the Titles dialog is displayed
    And the user enters "<title_text>" in the "<input_field>" input field
    And the user presses OK
    Then the dialog closes
    When the user right-clicks the newly created title
    Then the context menu is displayed
    And the user chooses Format Title
    Then the "<format_dialog>" dialog is displayed
    When the user switches to the "<tab_page>" tab
    And the user applies "<format_setting>"
    And the user presses OK
    Then the "<format_dialog>" dialog closes
    When the user chooses Format - Format Selection from the main menu
    Then the "<format_dialog>" dialog is displayed
    When the user presses Cancel
    Then the "<format_dialog>" dialog closes

    Examples:
      | title_text | input_field | format_dialog        | tab_page     | format_setting                          |
      | This case  | Title       | Main Title           | Borders      | Style '2 dots 1 dash', color 'Yellow Green 3', Width '0.3', Transparency '50%', Reset |
      | This case  | X axis      | X Axis Title         | Font         | Font 'Candara', Style 'Bold Italic', Size '15', Reset |
      | This case  | Y axis      | Y Axis Title         | Transparency | Fill non-none, Transparency 75%, Reset, Type 'Radial', Center X '15%', Center Y '30%', Border '10%', Start value '50%', End value '0%' |
      | This case  | Y axis      | Y Axis Title         | Font Effects | Font Color 'Yellow Green 3', Overlining 'Dash', Overline Color 'Pink 3', Strike through 'Bold', Underlining 'Long Dash', Underline color 'Purple', Reset |
      | This case  | Secondary X axis | Secondary X Axis Title | Alignment | Degrees '135', Reset, Vertically stacked checked |
      | This case  | SubTitle    | Subtitle             | Area         | Fill 'Color' with 'Yellow Green 3', Reset, Fill 'Hatching' with 'Blue crossed 45 degrees', Background color checked with 'Turquoise 2' |
