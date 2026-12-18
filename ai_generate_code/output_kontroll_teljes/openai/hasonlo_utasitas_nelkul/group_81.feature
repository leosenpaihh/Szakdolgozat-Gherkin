# Csoport: 81
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Edit content in Input Fields

  Background:
    Given I have AOO open

  Scenario: Modify content in User Variable Input Field
    When I start AOO Writer
    Then it should start successfully
    When I open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
    Then it should open successfully
    When I switch to Variables Tab and select User Field Variables in the Type list area
    Then the reference should be inserted successfully
    When I edit the content while the cursor is inside an Input Field
    Then only text content shall be inserted into Input Fields
    When I apply a formatting while the cursor is inside an Input Field
    Then it should apply formatting to text content
    When I insert a 'New Paragraph' character or press the ENTER-Key inside an Input Field
    Then it should result in an insertion of a line break
    When I undo/redo several times inside the input field
    Then it should perform undo/redo successfully
    When I save and load documents containing Input Fields
    Then it should save and load documents containing Input Fields successfully

  Scenario: Modify content in Text Input Field
    When I start AOO Writer
    Then it should start successfully
    When I open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions and switch to Function Tab
    Then it should open successfully
    When I type the text that I want to display as a help tip and click "Insert" button
    Then the reference should be inserted in Frame successfully
    When I edit the content while the cursor is inside an Input Field
    Then only text content shall be inserted into Input Fields
    When I apply a formatting while the cursor is inside an Input Field
    Then it should apply formatting to text content
    When I insert a 'New Paragraph' character or press the ENTER-Key inside an Input Field
    Then it should result in an insertion of a line break
    When I undo/redo several times inside the input field
    Then it should perform undo/redo successfully
    When I save and load documents containing Input Fields
    Then it should save and load documents containing Input Fields successfully
