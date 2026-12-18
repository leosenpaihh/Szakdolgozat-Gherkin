# Csoport: 3
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
# Teszt: AOOTest-97_Table-Shadow.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: Input Field Selection
  Scenario: Any text selection inside an Input Fields is possible
    Given I start AOO Writer
    When I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    And the complete Input Field can be added to the text selection

Feature: Chart Context Contrast
  Scenario Outline: Context menu chart is inherit high contrast schema
    Given I go to Control Panel Accessibility Options
    And I check Use High Contrast and set scheme to <scheme>
    When I create a new sc document and create some data
    And I create a chart using the data
    Then the chart icon should inherit <scheme>
    When I double click the chart to enter edit mode
    And I select a chart element and right click mouse
    Then the context menu should inherit <scheme>
    And the sensitive toolbar should inherit <scheme>
    Examples:
    | scheme |
    | High Contrast White |
    | High Contrast Black(Extra Large) |
    | System color scheme with Extra Large Font |

Feature: Animation Emphasis
  Scenario: Check OOXML support with feature Bold Reveal Basic Emphasis Animation Effect in AOO
    Given I have a sample document FFCMS2007FFCSD_Animation_ 65.pptx
    When I open it in AOO
    Then it can be opened successfully
    And playing it by main menu displays the same effect as MS PowerPoint

Feature: Create a Form Letter
  Scenario: To create a form letter using Mail Merge Wizard
    Given I create a new writer document
    When I choose Tools - Mail Merge Wizard
    Then I should see the Mail Merge Wizard dialog
    When I select create a new document as the base and click Next
    And I select Letter and click Next
    And I select the address list and match data fields
    And I deselect Insert personalized salutation and select a general salutation
    And I click Finish to create the mail merge
    Then I should create the form letter successfully

Feature: Table Shadow
  Scenario: Test set table shadow and persistence
    Given I create a new writer document
    When I insert a table and set table shadow including width, color, and location bottom right
    And I set shadow location to bottom left, top right, top left, and none
    And I save to odt, close, and reopen the document
    Then the table settings should remain the same as the original settings

Feature: Data Subtotals Function StDevPpopulation
  Scenario: Calculate Subtotals using StDevP function
    Given I launch the application and create a new spreadsheet
    And I insert data for subtotals
    When I select the cell range for calculation
    And I click Data -> Subtotals
    Then the Subtotal dialog appears
    When I select column to group by
    And I select columns to calculate subtotals for
    And I select the function StDevP(population)
    And I click OK
    Then the subtotal result is displayed in hierarchy
    And the formula bar should show =SUBTOTAL(8,...)
