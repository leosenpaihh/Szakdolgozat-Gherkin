# Csoport: 70
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html

Feature: Chart creation and formatting in spreadsheet documents
  Scenario: Create and modify a column chart
    Given the application is launched and a spreadsheet document is created
    When the user inputs data in several columns and rows
    And selects the data and chooses Insert Chart from the menu, then clicks Finish
    Then a default normal column chart is created
    When the user double-clicks the chart to enter edit mode
    And changes the chart type from Column Stacked to Percent Stacked
    Then the chart type is changed

  Scenario Outline: Apply 3D look to a chart with different shapes
    Given the user is in the Chart Type dialog
    When the user checks 3D Look and selects Simple with shape "<shape>" and clicks OK
    Then the chart displays a simple <shape> 3D shape

    Examples:
      | shape    |
      | Box      |
      | Cylinder |
      | Cone     |
      | Pyramid  |

Feature: OOXML animation emphasis change font effect support
  Scenario: Open and play a PowerPoint animation sample in AOO
    Given the sample document FFCMS2007FFCSD_Animation_10.pptx is opened in MS PowerPoint 2007 and the animation effect is played
    When the same document is opened in AOO
    Then it can be opened successfully
    When the user plays the presentation by main menu or presses F5
    Then it displays the same between MS PowerPoint and AOO Impress
    And manual verification confirms importance
