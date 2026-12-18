# Csoport: 191
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation in Writer and Impress

  Scenario: Create all type chart in Writer with default variables
    Given a Writer document is open
    When the user creates all type charts in Writer using default variables
    Then all type charts should be created successfully

  Scenario: Create all 3D type chart in Writer
    Given a Writer document is open
    When the user creates all 3D type charts in Writer using default variables
    And saves the document
    And reopens the document
    Then charts should show up with no change

  Scenario: Create chart in Impress with stack series and smooth lines
    Given an Impress document is open
    When the user creates all type charts in Impress
    And enables stack series and smooth lines variables
    Then all type charts with stack series and smooth lines should be created successfully
