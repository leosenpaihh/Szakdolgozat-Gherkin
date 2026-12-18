# Csoport: 24
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html

Feature: Animation Emphasis Basic Contrasting Color Effect Support
  Scenario: Check OOXML MS PowerPoint support with feature Contrasting Color Basic Emphasis Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the document in AOO Impress
    Then the animation effect should be displayed the same between MS PowerPoint and AOO Impress

Feature: Spreadsheet Subtotals Options
  Background:
    Given I have launched the application and created a new spreadsheet
    And I have inserted test data for Subtotals
  Scenario: Do not sort data when calculating subtotals
    When I select the cell range for subtotals
    And I open Data Subtotals
    And I select Group by a column label
    And I select the columns to calculate subtotals for
    And I select the function Sum
    And I shift to the Options tab
    And I uncheck the pre-sort area according to groups check box
    And I click OK
    Then the subtotal result is displayed correctly
    And the data is grouped without being sorted

Feature: Table of Contents Index of Tables
  Scenario: Insert multiple Index of Tables
    Given I create a new Text Document
    And I insert multiple tables with unique names and captions
    When I navigate to Insert Indexes and Tables Indexes and Tables
    And I set a title and select Index of Tables from the Type combo box
    And I select References from Display
    And I click OK
    Then the Index of Tables should be inserted
    And I should be able to repeat the insertion process to add more Index of Tables

Feature: Copy row to another table
  Scenario: Paste row data into a table with fewer columns
    Given I create a new Text Document with a table containing data
    When I select a row and copy it
    And I insert another table with fewer columns than the original
    And I paste the row into the second table
    Then the data is truncated to fit the column count
    And the table does not add columns for the excess data

Feature: Apply Numbering from menu
  Scenario: Applying and changing numbering styles
    Given I create a new Text Document with some paragraphs
    When I apply a numbering style via Format Bullets and Numbering
    Then the numbering style should be applied to the paragraph
    When I change the numbering style in the dialog
    Then the new numbering style should be applied
    When I select multiple paragraphs and apply numbering
    Then the numbering style should be applied to all selected paragraphs

Feature: Data Validity Time Criteria
  Scenario: Validate time input in spreadsheet cells
    Given I have a spreadsheet with a selected range
    And I open Data Validity and set Criteria to Time
    And I enable error alerts with custom messages
    When I input various time values into the range
    Then invalid times should trigger a stop message dialog
    And valid times should be accepted without error messages
