# Csoport: 77
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html

Feature: Text Selection in Input Fields

  Background:
    Given the application is opened
    And I start AOO Writer
    
  Scenario: Selection of text in Input Fields
    When I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When I select the input field text selection
    Then the complete Input Field can be added to the text selection

  Scenario: Selection of text in User Variable Input Field
    When I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When I select the input field text selection
    Then the complete Input Field can be added to the text selection
