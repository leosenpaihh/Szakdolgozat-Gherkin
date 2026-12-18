# Csoport: 25
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html

Feature: Numbering and Subtotals Functionality

Background: 
  Given the application is launched

Scenario: Apply numbering to paragraphs
  Given a text document is created
  When input some paragraphs
  And move cursor in one paragraph and select menu Format-)Bullets and Numbering in Numbering type tab
  Then the Numbering style is applied to the paragraph
  When reopen Bullets and Numbering dialog and select another style and click OK
  Then the new Numbering style is applied to the paragraph
  When select multiple paragraphs and apply Numbering
  Then the Numbering style is applied to the paragraphs
  When apply different Numbering to other paragraphs
  Then the Numbering styles are applied to the paragraphs

Scenario: Calculate subtotals for no column selected
  Given a new spreadsheet document is created
  And some data for Subtotals is inserted
  When select the cell range that you want to calculate subtotals for
  Then the first row is regarded as column labels
  When click 'Data-) Subtotals'
  Then the 'Subtotal' dialog appears and the current tab page is '1st Group'
  And the combo box 'Group by' uses the first column label as its default value
  And make sure there is no check box checked in box 'Calculate subtotals for' in any tab page
  When click 'OK' button
  Then there are no subtotal results but the data is sorted according to the values in the column of which label is selected in combo box Group by
  When press Ctrl_Z to undo it
  Then it works successfully
  When repeat the previous steps
  And uncheck the 'Pre-sort area according to groups' on 'Options' tab page
  When click 'OK' button
  Then there are no subtotal results and the data are not sorted
