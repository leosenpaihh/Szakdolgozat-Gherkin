# Csoport: 115
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-1960_Animation-Extrance-Compress_Effect.html

Feature: Spreadsheet Subtotals Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Calculate Subtotals using Min function
    Given the cell range for subtotals is selected
    When I click on 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the 'Group by' combo box uses the first column label as its default value
    When I select a label of a column containing numbers or characters in the 'Group by' combo box
    And I select the check box of the column labels I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Min' in the 'Use function' box
    And I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And the formula =SUBTOTAL(5,...) is shown in the formula bar when the cell containing the result of subtotal is clicked

Feature: AOO Support for Compress Effect Entrance Animation

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML (MS PowerPoint) support with Compress Effect Entrance Animation Effect in AOO
    When I open the sample document FFCMS2007FFCSD_Animation_Compress0010.pptx in MS PowerPoint 2007
    And I play the document using the main menu or press F5
    Then I see the animation effect
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it using the main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
