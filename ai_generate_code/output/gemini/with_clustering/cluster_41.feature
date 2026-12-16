# Cluster: 41
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 41
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-321_Verify_function_and_Check_menu_Auto_Fill_-_Advance_Filter.html
Feature: Verify function and Check menu Auto Fill - Advance Filter

Scenario: Verify Auto Fill functionality with Advance Filter data
Given a new empty spreadsheet document is created
When I input the following data into range A1:C24
| Data |
| Month |
| Sales |
| Jan |
| 1200 |
| Jan |
| 1500 |
| Jan |
| 1800 |
| Jan |
| 1600 |
| Jan |
| 1200 |
| Jan |
| 1500 |
| Jan |
| 1800 |
| Feb |
| 1300 |
| Feb |
Then the spreadsheet should successfully contain the input data

