# Csoport: 70
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html

Feature: Create Column Chart and Change Font Animation

  Background:
    Given the application is launched
    And a SC document is created

  Scenario Outline: Create and edit a column chart
    When I input some data in several columns and rows
    And I select the data and from the menu 'Insert-)Chart' click 'Finish'
    Then a default Normal Column chart is created
    And I double click the chart to ensure it is in edit mode
    Then the chart type is changed
    When I change the Chart Type from '<Chart Type>' to '<New Chart Type>'
    Then the chart type is changed
    When I open the Chart Type dialog, check '3D Look' and choose 'Simple' select '<Shape>' for 'Shape' option
    Then the chart is displayed as '<Expected Result>'

  Examples:
    | Chart Type     | New Chart Type   | Shape     | Expected Result  |
    | Column Stacked | Percent Stacked   | Box       | Simple Box:      |
    | Column Stacked | Percent Stacked   | Cylinder   | Simple Cylinder:  |
    | Column Stacked | Percent Stacked   | Cone      | Simple Cone:     |
    | Column Stacked | Percent Stacked   | Pyramid   | Simple Pyramid:   |

  Scenario: Check OOXML support for Change Font Basic Emphasis Animation Effect
    Given I have an apache.org account
    When I open the sample document "FFCMS2007FFCSD_Animation_ 10.pptx" in MS PowerPoint 2007
    And I play it by main menu
    Then I see the Animation Effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu
    Then it displays the same between MS PowerPoint and AOO Impress
