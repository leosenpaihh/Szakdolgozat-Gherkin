# Csoport: 115
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-1960_Animation-Extrance-Compress_Effect.html

Feature: Data Subtotals Function Min
  Scenario: Calculate subtotals using Min function
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for subtotals
      | Level Code No. | Team Name |
      | BS 20 4        | B Elle    |
      | BS 20 6        | C Sweet   |
      | BS 20 2        | A Chcomic |
      | CS 30 5        | A Ally    |
      | MS 10 1        | A Joker   |
      | MS 10 3        | B Kevin   |
    When the cell range to calculate subtotals for is selected
    And "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears
    And the current tab page is "1st Group"
    And the "Group by" combo box uses the first column label as its default value
    When a column label containing numbers or characters is selected in the "Group by" combo box
    And a check box for the column labels to subtotal is selected in the "Calculate subtotals for" box
    And the function "Min" is selected in the "Use function" box
    And the "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the cell containing the subtotal result is clicked
    Then a formula =SUBTOTAL(5,...) is shown in the formula bar

Feature: Animation Entrance Compress Effect
  Scenario: Check OOXML MS PowerPoint support with Compress Effect Entrance Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Compress0010.pptx is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
