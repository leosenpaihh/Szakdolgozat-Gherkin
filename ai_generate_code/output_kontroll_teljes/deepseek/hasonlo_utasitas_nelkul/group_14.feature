# Csoport: 14
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html

Feature: Data Subtotals Functionality

  Scenario: AOOTest-362 Data Subtotals Function StDevP(population)
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function StDevP(population) is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(8,...) is shown in the formula bar

  Scenario: AOOTest-367 Data Subtotals No column selected for Group by
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When -none- is selected in the Group by combo box on each tab page
    And no check box is checked in the Calculate subtotals for box on 1st Group, 2nd Group, and 3rd Group tab pages
    And OK is clicked
    Then no subtotal result is displayed

  Scenario: AOOTest-363 Data Subtotals Function Sum
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function Sum is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(9,...) is shown in the formula bar

  Scenario: AOOTest-361 Data Subtotals Function Product
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function Product is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(6,...) is shown in the formula bar

  Scenario: AOOTest-360 Data Subtotals Function Min
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function Min is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(5,...) is shown in the formula bar

  Scenario: AOOTest-364 Data Subtotals Function Var(sample)
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function Var(sample) is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(10,...) is shown in the formula bar

  Scenario: AOOTest-359 Data Subtotals Function Max
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function Max is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(4,...) is shown in the formula bar

  Scenario: AOOTest-358 Data Subtotals Function Count(numbers only)
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function Count(numbers only) is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(2,...) is shown in the formula bar

  Scenario: AOOTest-357 Data Subtotals Function Average
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted
    When the cell range for subtotals is selected
    And Data->Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box is selected in the Calculate subtotals for box
    And the function Average is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula =SUBTOTAL(1,...) is shown in the formula bar
