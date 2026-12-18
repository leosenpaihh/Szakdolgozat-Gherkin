# Csoport: 115
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-1960_Animation-Extrance-Compress_Effect.html

Feature: Data Subtotals Function Min
  Scenario: Calculate subtotals using Min function
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for subtotals
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select the cell range that I want to calculate subtotals for
    And I click Data - Subtotals
    Then the Subtotal dialog appears
    And the current tab page is 1st Group
    And the Group by combo box uses the first column label as its default value
    When I select the label of a column containing numbers or characters to group the data in the Group by combo box
    And I select the check box of the column labels that I want to subtotal in the Calculate subtotals for box
    And I select the function Min in the Use function box
    And I click the OK button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(5,...) shown in formula bar

Feature: Animation Entrance Compress Effect
  Scenario: Check OOXML MS PowerPoint support with feature Compress Effect Entrance Animation Effect in AOO
    Given I have the sample document FFCMS2007FFCSD_Animation_Compress0010.pptx
    When I open the sample document in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
