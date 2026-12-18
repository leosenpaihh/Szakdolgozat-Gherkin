# Csoport: 24
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html

Feature: Animation and Formatting Functionality in AOO

  Background:
    Given I have an apache.org account to get sample documents

  Scenario Outline: Check OOXML support for animation effects
    Given I open the sample document <document> in MS PowerPoint 2007
    When I play the document
    Then I see the animation effect as displayed in <screenshot>
    When I open it in AOO
    Then it can be opened successfully
    When I play it in AOO
    Then it displays the same animation effect as in MS PowerPoint

    Examples:
      | document                                              | screenshot                                 |
      | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx | FFCMS2007FFCSD_Animation_ContrastingColor0010.png |

  Scenario: Create and verify subtotals without sorting
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for subtotals:
      | Level | Code | No | Team Name |
      | 20    | BS   | 4  | B Elle    |
      | 20    | BS   | 6  | C Sweet   |
      | 20    | BS   | 2  | A Chcomic |
      | 30    | CS   | 5  | A Ally    |
      | 10    | MS   | 1  | A Joker   |
      | 10    | CS   | 3  | B Kevin   |
    When I select the cell range for subtotals
    And I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    When I select a column label to group the data
    And I select the column labels for subtotals
    And I select 'Sum' as the function
    And I shift to the 'Options' tab
    And I uncheck 'pre-sort area according to groups'
    And I click 'OK'
    Then the subtotal result is displayed correctly without sorting

  Scenario: Insert multiple indexes of tables
    Given I create a new document
    And I insert a table named tb1 with caption c_tb1
    And I insert another table named tb2 with caption c_tb2
    When I select 'Insert -> Indexes and Tables -> Indexes and Tables...'
    Then the Indexes and Tables dialog appears
    When I input a title and select 'Index of Tables' from the Type combo box
    And I select 'References' from Display and click 'OK'
    Then the Index of Tables is inserted
    When I repeat the process to insert additional indexes
    Then each subsequent Index of Tables is successfully inserted

  Scenario: Copy rows between tables
    Given I create a new Text Document
    And I create a table and input data
    When I select row(s) to copy
    And I insert another table with fewer columns
    And I paste the data into the new table
    Then the data is pasted correctly, losing data beyond the second column
    And the table does not adjust to add columns for lost data

  Scenario: Apply numbering styles to paragraphs
    Given I create a new Text Document
    And I input some paragraphs
    When I move the cursor within a paragraph
    And I select 'Format -> Bullets and Numbering' in the Numbering type tab
    Then the Numbering style is applied to the paragraph
    When I reopen the Bullets and Numbering dialog to select a different style
    And I apply it
    Then the new Numbering style is applied to the paragraph
    When I apply Numbering to multiple paragraphs
    Then the Numbering style is applied to all selected paragraphs

  Scenario: Validate time criteria in data
    Given I create a new spreadsheet
    And I select a cell range and access 'Data -> Validity'
    When I select 'Time' from 'Allow'
    And I input error messages in the 'Error Alert' tab
    And I click 'OK'
    Then the validity dialog is closed
    When I input invalid times and press 'Enter'
    Then respective stop message dialogs appear
    When I input valid times and press 'Enter'
    Then no message dialog appears
    When I input letters and press 'Enter'
    Then a stop message dialog appears for invalid inputs
