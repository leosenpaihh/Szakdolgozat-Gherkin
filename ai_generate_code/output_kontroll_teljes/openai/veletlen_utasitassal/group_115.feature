# Csoport: 115
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-1960_Animation-Extrance-Compress_Effect.html

Feature: Data Subtotals Functionality and Animation Effect Support

  Background:
    Given the user has launched the application

  Scenario Outline: Verify data subtotal functionality
    When the user creates a new spreadsheet document
    And the user inserts the following data:
      | Level | Code | No | Team Name |
      | 20    | 4    | B  | Elle      |
      | 20    | 6    | C  | Sweet     |
      | 20    | 2    | A  | Chcomic   |
      | 30    | 5    | A  | Ally      |
      | 10    | 1    | A  | Joker     |
      | 10    | 3    | B  | Kevin     |
    And the user selects the cell range to calculate subtotals
    Then the user clicks 'Data -> Subtotals'
    And the 'Subtotal' dialog appears
    And the 'Group by' combo box defaults to the first column label
    When the user selects the label of a column to group the data
    And the user selects the check box of the column labels to subtotal
    And the user selects 'Min' in the 'Use function' box
    Then the user clicks 'OK'
    And the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the user clicks the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(5,...) shown in formula bar

  Scenario: Verify Compress Effect Entrance Animation in AOO
    Given the user has an apache.org account
    When the user opens the sample document FFCMS2007FFCSD_Animation_Compress0010.pptx in MS PowerPoint 2007
    And the user plays the document by the main menu
    Then the user sees the animation effect
    When the user opens the document in AOO
    Then it can be opened successfully
    When the user plays it by the main menu
    Then it displays the same between MS PowerPoint and AOO Impress
