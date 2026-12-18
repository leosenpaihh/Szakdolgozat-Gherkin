# Csoport: 3
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
# Teszt: AOOTest-97_Table-Shadow.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: Text Selection in Input Fields
  Scenario: Select text inside an input field
    Given AOO Writer is started successfully
    And a new field is created via "Create->Field->Others..."
    When the user selects the text of the input field
    Then the complete input field can be added to the text selection

Feature: Chart Context Menu High Contrast Schema Inheritance
  Scenario Outline: Chart context menu inherits high contrast schema
    Given a new spreadsheet document is created with some data
    And a chart is created using the data
    And the chart is in edit mode
    When a chart element is randomly selected and right-clicked
    Then the context menu inherits the high contrast scheme "<Scheme>"
    And the sensitive toolbar inherits the current high contrast scheme
    Examples:
      | Scheme                              |
      | High Contrast White                 |
      | High Contrast Black(Extra Large)    |
      | System color scheme with Extra Large Font size |

Feature: OOXML Bold Reveal Basic Emphasis Animation Effect
  Scenario: Bold Reveal Basic Emphasis Animation Effect is supported
    Given the sample document FFCMS2007FFCSD_Animation_65.pptx is opened in AOO
    When the document is played by main menu or pressing F5
    Then it displays the same animation effect as in MS PowerPoint

Feature: Create a Form Letter with the Current Document
  Scenario: Create a form letter using Mail Merge Wizard
    Given a new Writer document is created
    When the Mail Merge Wizard is opened via Tools - Mail Merge Wizard
    And a new document is selected as the base for the mail merge document
    And Letter is selected
    And the address list is checked and an address block type is selected
    And the Insert personalized salutation box is deselected and a general salutation is selected
    And Next and Finish are clicked
    Then the form letter is created successfully

Feature: Table Shadow
  Scenario: Set table shadow and verify after save and reopen
    Given AOO is open
    When a new Writer document is created
    And a table is inserted with shadow width, shadow color, and shadow location bottom right
    And the shadow location is set to bottom left, top right, top left, and none for four repetitions
    And the document is saved to odt, closed, and reopened
    Then the table shadow settings are the same as before saving
    And AOO is closed successfully

Feature: Data Subtotals Function StDevP(population)
  Scenario: Calculate subtotals using StDevP(population)
    Given a new spreadsheet document is created with data for subtotals
    When the cell range to calculate subtotals for is selected
    And 'Data->Subtotals' is clicked
    And the 'Group by' combo box is set to a column label containing numbers or characters
    And a check box of the column labels to subtotal is selected in 'Calculate subtotals for'
    And the function 'StDevP(population)' is selected in 'Use function'
    And 'OK' is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    And the cell containing the subtotal result shows the formula =SUBTOTAL(8,...) in the formula bar
