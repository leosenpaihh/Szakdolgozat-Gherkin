# Csoport: 191
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation in Impress and Writer

  Background: 
    Given I am using the chart creation feature in Impress or Writer

  Scenario: Create chart in Impress with stack series and smooth lines
    When I create all type chart in Impress
    Then stack series and smooth lines variable are covered

  Scenario: Create all 3D type chart in Writer
    When I start a Writer document
    And I create all 3D type chart in Writer using default settings
    And I save the document and open it again
    Then charts should show up with no change

  Scenario: Create all type chart in Writer using default settings
    When I create all type chart in Writer using default settings
    Then the chart should be created successfully
