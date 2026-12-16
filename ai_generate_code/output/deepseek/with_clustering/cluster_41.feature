# Cluster: 41
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 41
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-321_Verify_function_and_Check_menu_Auto_Fill_-_Advance_Filter.html
Feature: Verify function and Check menu Auto Fill - Advance Filter

Scenario: Verify Auto Fill - Advance Filter functionality
  Given Create a empty spreadsheet document
  And The spreadsheet can be successfully created
  When Input below data into range A1:C24
  And Enter "Month" in the first column
  And Enter "Sales" in the second column
  And Enter "Jan" in the first column
  And Enter "1200" in the second column
  And Enter "Jan" in the first column
  And Enter "1500" in the second column
  And Enter "Jan" in the first column
  And Enter "1800" in the second column
  And Enter "Jan" in the first column
  And Enter "1600" in the second column
  And Enter "Jan" in the first column
  And Enter "1200" in the second column
  And Enter "Jan" in the first column
  And Enter "1500" in the second column
  And Enter "Feb" in the first column
  And Enter "1800" in the second column
  And Enter "Feb" in the first column
  And Enter "1300" in the second column
  Then Verify function and check menu Auto Fill - Advance Filter

