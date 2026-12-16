# Cluster: 23
# AI: GEMINI
# Tesztesetek száma: 6

Feature: Writer Chart Title Formatting

  Background:
    Given a new text document
    And a chart is created in the document
    And the user opens the Titles dialog via Main Menu Insert Titles
    And the user inputs 'This case' in the field
    And the user clicks OK
    And the user right clicks the title and selects Format Title

  Scenario Outline: Verify Title Formatting Tabs with Reset and Cancel functionality
    When the user switches to tab <TabName>
    And the user performs configurations <ConfigSteps>
    And the user clicks Reset
    And the user performs configurations <ConfigSteps>
    And the user clicks OK
    And the user opens Format Selection via Main Menu Format
    And the user clicks Cancel
    Then the title dialog closes correctly

    Examples:
      | TabName | ConfigSteps |
      | Borders | Set Style '2 dots 1 dash', Color 'Yellow Green 3', Width '0.3', Transparency '50%' |
      | Font | Set Font 'Candara', Style 'Bold Italic', Size '15' |
      | Font Effects | Set Color 'Yellow Green 3', Overline 'Dash' with color 'Pink 3', Strike 'Bold', Underline 'Long Dash' with color 'Purple' |
      | Alignment | Set Degrees '135' and check 'Vertically stacked' |
      | Area | Set Fill 'Color' to 'Yellow Green 3' or 'Hatching' to 'Blue crossed 45 degrees' with 'Background color' 'Turquoise 2' |

  Scenario: Verify Title Transparency Tab
    When the user switches to tab Area
    And the user chooses Fill 'Color'
    And the user switches to tab Transparency
    And the user selects Transparency type 'Radial'
    And the user chooses 'Transparency' combo box
    And the user inputs '75%' in the spin box
    And the user clicks Reset
    Then the combo box selection restores to 'No transparency'
    When the user sets Transparency 'Radial', Center X '15%', Center Y '30%', Border '10%', Start '50%', End '0%'
    And the user clicks OK
    And the user opens Format Selection via Main Menu Format
    And the user clicks Cancel
    Then the dialog closes correctly