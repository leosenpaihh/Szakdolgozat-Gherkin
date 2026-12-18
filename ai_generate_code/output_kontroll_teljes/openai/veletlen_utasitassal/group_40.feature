# Csoport: 40
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html
# Teszt: AOOTest-109_PureText-Emphasis.html

Feature: AOO Test Cases

  Background:
    Given the user has an apache.org account

  Scenario Outline: Verify animation effects and context menu functionality
    Given the user opens the sample document "<sample_document>" in MS PowerPoint 2007
    When the user plays the document using the main menu
    Then the animation effect is displayed
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it by main menu
    Then it displays the same animation effect between MS PowerPoint and AOO Impress
    And the user creates a new sc document, inputs data and creates a chart
    And the user adds chart elements
    And the user selects a data series and right clicks
    Then a context menu pops up
    When the user selects "Create Trend Line"
    Then the trend line is created successfully
    When the user selects the trend line and right clicks
    Then a context menu pops up
    When the user selects "Format Trend Line"
    Then the Trend Line dialog pops up
    When the user makes changes and clicks OK
    Then the changes are applied to the trend line successfully
    And the user creates a Trend Line Equation
    Then the equation is created correctly
    When the user selects "Format Trend Line Equation"
    Then the appropriate dialog pops up
    When the user applies changes
    Then the settings are applied correctly
    And the user deletes the Trend Line Equation
    Then it is deleted correctly
    And the user creates R2 and Trend Line Equation
    Then the trend line is created successfully
    When the user selects the Equation text box and right clicks
    Then a context menu pops up
    When the user selects "Delete R2"
    Then R2 is deleted correctly
    When the user selects "Position and Size"
    Then the Position and Size dialog pops up
    When the user makes changes and clicks OK
    Then the changes are applied correctly

  Examples:
    | sample_document                                               |
    | FFCMS2007FFCSD_Animation_Crawl0010.pptx                     |

  Scenario: Verify built-in TOC styles
    Given the user checks the TOC in the first page
    Then it should match the TOC in MS Word 2003
    And the jump function works correctly
    When the user updates the TOC
    Then the TOC remains the same after the update

  Scenario: AutoFit Column Width
    Given the user creates a new text document
    And the user creates a table and inserts another table in a cell
    And the user inputs data in the inner table
    When the user moves the cursor to the inner table and selects AutoFit
    Then the column width is adjusted to match the contents
    When the user performs undo/redo
    Then it is completed successfully

  Scenario: Verify pure text emphasis effects
    Given the user opens AOO
    When the user creates a new text document
    Then it is created successfully
    When the user inserts some text and sets emphasis effect as "ACCENT_ABOVE"
    Then it is set successfully
    When the user repeats for various emphasis effects
    Then it is set successfully
    When the user saves to odt and then checks the emphasis effect
    Then it should be the same as previous settings
    When the user saves to doc and then checks the emphasis effect
    Then it should be the same as previous settings
    When the user closes AOO
    Then it is closed successfully
