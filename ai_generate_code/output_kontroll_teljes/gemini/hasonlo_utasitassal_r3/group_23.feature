# Csoport: 23
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Writer Chart Title Formatting

  Background:
    Given a new text document
    And a chart is created in the document

  Scenario Outline: Format chart title attributes and verify reset functionality
    Given the "Titles" dialog is opened via "Insert" menu
    And "<TitleField>" is set to "This case"
    And the "Titles" dialog is closed
    And the title is selected and "Format Title..." is chosen from the context menu
    And the dialog "<DialogTitle>" shows up correctly
    When the tab page "<Tab>" is selected
    And the specific attributes are configured for "<Tab>"
    And the "Reset" button is pressed
    Then the changes are discarded
    When the specific attributes are configured for "<Tab>"
    And the "OK" button is pressed
    Then the dialog "<DialogTitle>" closes
    And the dialog "<DialogTitle>" can be reopened via "Format Selection" and closed via "Cancel"

    Examples:
      | TitleField | DialogTitle          | Tab        |
      | Title      | Main Title           | Borders    |
      | X axis     | X Axis Title         | Font       |
      | Y axis     | Y Axis Title         | Transparency |
      | Y axis     | Y Axis Title         | Font Effects |
      | X axis     | Secondary X Axis Title | Alignment  |
      | SubTitle   | Subtitle             | Area       |
