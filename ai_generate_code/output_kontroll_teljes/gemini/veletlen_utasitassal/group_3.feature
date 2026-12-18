# Csoport: 3
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
# Teszt: AOOTest-97_Table-Shadow.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: Input Field Selection
  Scenario: Selection of input fields
    Given AOO Writer is started
    When a new field is created via Create-Field-Others
    Then the complete Input Field can be added to the text selection

Feature: Chart Context High Contrast
  Scenario Outline: Context menu chart inherits high contrast schema
    Given the system high contrast scheme is set to <scheme>
    And a new spreadsheet document with data is created
    And a bubble chart is created
    When the chart is in edit mode
    And a chart element is right clicked
    Then the context menu inherits <scheme>
    And the sensitive toolbar inherits <scheme>

    Examples:
      | scheme |
      | High Contrast White |
      | High Contrast Black(Extra Large) |
      | System color scheme with Extra Large Font |

Feature: Animation Emphasis Bold Reveal
  Scenario: Check OOXML support for Bold Reveal Effect
    Given the sample document FFCMS2007FFCSD_Animation_65.pptx is opened in AOO
    When the animation is played
    Then the display matches MS PowerPoint

Feature: Mail Merge Wizard
  Scenario: Create a form letter with the current document
    Given a new writer document is opened
    When the Mail Merge Wizard is accessed
    And a new document is selected as the base
    And the Letter option is chosen
    And the address list is selected and matched
    And the salutation settings are configured
    Then the form letter is created successfully

Feature: Table Shadow
  Scenario: Set and persist table shadow
    Given a new writer document is opened
    When a table is inserted with shadow properties set
    And shadow location is set to bottom right
    And shadow settings are updated for bottom left, top right, top left, and none
    And the document is saved, closed, and reopened
    Then the table shadow settings remain unchanged

Feature: Data Subtotals
  Scenario: Calculate Subtotals using StDevP function
    Given a spreadsheet document with data is opened
    When the cell range for subtotals is selected
    And the Subtotals dialog is opened
    And a column is selected in the Group by box
    And columns are selected in Calculate subtotals for
    And the function StDevP(population) is selected
    And the OK button is clicked
    Then the subtotal result is displayed in hierarchy
    And the formula =SUBTOTAL(8,...) is shown in the formula bar
