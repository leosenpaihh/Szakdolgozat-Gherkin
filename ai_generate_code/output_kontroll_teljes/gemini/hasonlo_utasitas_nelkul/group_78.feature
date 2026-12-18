# Csoport: 78
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between Input Fields

Background:
Given I open AOO Writer successfully

Scenario: Traveling between Input Fields in AOO Writer
Given I open the Fields dialog via Menu - Insert - Fields - Others on pane Functions
When I insert two input fields
Then the reference is inserted in Frame successfully
And traveling to the next field selects the complete content
And pressing CTRL-TAB-Key inserts a TAB character inside an Input Field

Scenario: Traveling between User Variable Input Fields
Given I create a new field by Create - Field - Others
When I insert two variable input fields
Then the reference is inserted in Frame successfully
And traveling to the next field selects the complete content
And pressing CTRL-TAB-Key inserts a TAB character inside an Input Field
