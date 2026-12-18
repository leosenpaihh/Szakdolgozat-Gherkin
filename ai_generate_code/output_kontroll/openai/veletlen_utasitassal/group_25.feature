# Csoport: 25
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html

Feature: Apply Numbering and Calculate Subtotals

  Background:
    Given the application is launched
    And a new document is created

  Scenario Outline: Apply Numbering to paragraphs
    Given I have a paragraph with the text "<paragraph_text>"
    When I select the menu "Format" then "Bullets and Numbering" in the "Numbering type" tab
    Then the Numbering style is applied to the paragraph

    Examples:
      | paragraph_text                       |
      | New a Text Document                  |
      | Input some paragraphs                 |
      | Move cursor in one paragraph          |
      | Select multi paragraph                |
      | Apply different Numbering to other paragraphs |

  Scenario: Manual Numbering Importance
    Given I have a manual style
    Then the importance is noted as "Importance:"

  Scenario: Calculate subtotals with no column selected
    Given I have inserted data for subtotals 
    When I select the cell range for subtotal calculation
    And I click "Data" then "Subtotals"
    Then the 'Subtotal' dialog appears
    And no checkbox is checked in "Calculate subtotals for"
    When I click the "OK" button
    Then there are no subtotal results

  Scenario: Undo subtotal calculation
    When I press Ctrl_Z
    Then it works successfully

  Scenario: Calculate subtotals without pre-sorting
    When I uncheck "Pre-sort area according to groups"
    And I click the "OK" button
    Then there are no subtotal results and the data are not sorted
