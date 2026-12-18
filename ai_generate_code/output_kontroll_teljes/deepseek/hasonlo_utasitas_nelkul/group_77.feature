# Csoport: 77
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html

Feature: Selection of Input Fields

Scenario: AOOTest-2045 Text Input Field - Selection of Input Fields
Given AOO is opened
And Start AOO Writer
Then Start Successfully
When Create a new field by "Create->Field->Others..."
Then The reference was inserted in Frame successfully
And When select the input field text selection
Then The complete Input Field can be added to the text selection

Scenario: AOOTest-2025 User Variable Input Field - Selection of Input Fields
Given AOO is opened
And Start AOO Writer
Then Start Successfully
When Create a new field by "Create->Field->Others..."
Then The reference was inserted in Frame successfully
And When select the input field text selection
Then The complete Input Field can be added to the text selection
