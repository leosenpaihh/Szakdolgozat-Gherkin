# Csoport: 43
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Subtotals functionality

Background:
  Given Create a spreadsheet document

Scenario: Subtotals with page break between groups for 1M rows data
  Given Input data into a range of cells from row 1048560 to 1048570. The first row of the range is column labels. Select the area in the sheet that you want to calculate subtotals for
  When Click 'Data-> Subtotals'
  Then The 'Subtotals' dialog appears
  When In the 'Group By' box, select the column that you want to add the subtotals to
  And In the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
  And In the 'Use function' box, select the function that you want to use to calculate the subtotals
  And Click 'Option' tab page, and select 'Page break between groups' check box
  And Click 'OK' button
  Then The subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data. (However there is no page break between each last subtotaled data of current level and its upper level)

Scenario: Subtotals for 1M rows data
  Given Input data into a range of cells from row 1048560 to 1048570. The first row of the range is column labels. Select the area in the sheet that you want to calculate subtotals for
  When Click 'Data -> Subtotals'
  Then The 'Subtotals' dialog appears
  When In the 'Group By' box, select the column that you want to add the subtotals to
  And In the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
  And In the 'Use function' box, select the function that you want to use to calculate the subtotals
  And Click 'OK' button
  Then The subtotal result is displayed in hierarchy according to the group options

Scenario: Data subtotals with page break between groups
  Given Select the area in the sheet that you want to calculate subtotals for
  When Click 'Data-> Subtotals'
  Then The 'Subtotals' dialog appears
  When In the 'Group By' box, select the column that you want to add the subtotals to
  And In the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
  And In the 'Use function' box, select the function that you want to use to calculate the subtotals
  And Click 'Option' tab page, and select 'Page break between groups' check box
  And Click 'OK' button
  Then The subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data. (However there is no page break between each last subtotaled data of current level and its upper level)

Scenario: Subtotals with page break between groups for 1024 columns data
  Given Input data into a range of cells between Column 1000 and Column 1024(Column ALM and Column AMJ). The first row of the range is column labels. Select the area in the sheet that you want to calculate subtotals for
  When Click 'Data-> Subtotals'
  Then The 'Subtotals' dialog appears
  When In the 'Group By' box, select the column that you want to add the subtotals to
  And In the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
  And In the 'Use function' box, select the function that you want to use to calculate the subtotals
  And Click 'Option' tab page, and select 'Page break between groups' check box
  And Click 'OK' button
  Then The subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data. (However there is no page break between each last subtotaled data of current level and its upper level)
