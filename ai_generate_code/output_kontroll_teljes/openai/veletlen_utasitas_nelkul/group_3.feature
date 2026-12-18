# Csoport: 3
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
# Teszt: AOOTest-97_Table-Shadow.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: Text Input Field and Context Menu Interaction

  Background:
    Given the user has opened AOO Writer

  Scenario: Any text selection inside an Input Fields is possible
    When the user starts AOO Writer
    Then the application should start successfully
    When the user creates a new field by selecting "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When the user selects the input field text selection
    Then the complete Input Field can be added to the text selection

  Scenario: Context menu chart inherits high contrast schema
    When the user goes to Control Panel and selects Accessibility Options
    And the user checks the option 'Use High Contrast' on the Display tab
    And the user selects the high contrast scheme 'High Contrast White' and clicks OK and Apply
    When the user creates a new document and adds some data
    Then the data should be added without issues
    When the user uses the data to create a chart
    Then the Bubble chart icon should inherit high contrast scheme 'High Contrast White'
    When the user double clicks the chart to enter edit mode
    And the user randomly selects a chart element and right-clicks
    Then the context menu should inherit high contrast scheme 'High Contrast White'
    When the user checks the sensitive toolbar
    Then it should inherit the current high contrast scheme
    When the user repeats the previous steps to check the high contrast scheme 'High Contrast Black (Extra Large)'
    Then it should also be inherited
    When the user checks the system color scheme with Extra Large Font size
    Then it should also be inherited

  Scenario: Check OOXML support with Bold Reveal Basic Emphasis Animation Effect
    Given the user needs an apache.org account to get the sample document
    When the user opens the sample document FFCMS2007FFCSD_Animation_65.pptx in MS PowerPoint 2007
    And the user plays it by main menu or presses F5
    Then the animation effect should be visible
    When the user opens it in AOO
    Then it should be opened successfully
    When the user plays it by main menu or presses F5
    Then it should display the same between MS PowerPoint and AOO Impress

  Scenario: Create a form letter with the current document
    Given the user has a text document that contains fields for address data
    And an address database is available
    When the user opens a writer document and chooses Tools - Mail Merge Wizard
    Then the Mail Merge Wizard dialog should be visible
    When the user selects create a new document as the base for the mail merge document and clicks Next
    When the user selects Letter and clicks Next
    Then the address list should be verified correctly
    When the user selects an address block type and matches the data fields if necessary
    When the user deselects the Insert personalized salutation box 
    And selects the desired general salutation and clicks Next
    When the user clicks Finish
    Then a form letter should be created successfully

  Scenario: Test set table shadow
    Given the user has opened AOO
    When the user creates a new writer document
    Then the document should be created successfully
    When the user inserts a table and sets the table shadow, including shadow width, color, and location as bottom right
    Then the settings should be applied successfully
    When the user repeats the previous step for four times, setting shadow locations as bottom left, top right, top left, and none
    Then the settings should be applied successfully
    When the user saves the document as odt and closes and reopens it
    Then the table shadow settings should remain the same as previous steps
    When the user closes AOO
    Then AOO should close successfully

  Scenario: Data subtotals function StDevP(population)
    Given the application is launched 
    When the user creates a new spreadsheet document
    And the user inserts some data for subtotals
    When the user selects the cell range that will be calculated for subtotals
    Then the first row should be regarded as column labels
    When the user clicks 'Data -> Subtotals'
    Then the 'Subtotal' dialog should appear
    And the current tab page should be '1st Group'
    When the user selects the first column label in the 'Group by' combo box
    When the user selects check boxes for column labels in the 'Calculate subtotals for' box
    When the user selects the function 'StDevP(population)' in the 'Use function' box
    When the user clicks 'OK'
    Then the subtotal result should be displayed in hierarchy according to the 1st group option
    When the user clicks the cell that contains the result of subtotal
    Then there should be a formula =SUBTOTAL(8,...) shown in the formula bar
