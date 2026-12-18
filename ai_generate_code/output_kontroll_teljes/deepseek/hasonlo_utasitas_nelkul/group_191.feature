# Csoport: 191
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation Tests

  Scenario: AOOTest-633 Create chart in Impress with stack series and smooth lines
    Given a presentation document is open in Impress
    When I create all Type charts in Impress with stack series and smooth lines variables covered
    Then the charts are created successfully

  Scenario: AOOTest-631 Create all 3D type charts in Writer
    Given a Writer document is open
    When I create all 3D Type charts in Writer using default variables
    And I save the document and open it again
    Then charts should show up with no change

  Scenario: AOOTest-632 Create all type charts in Writer with default variables
    Given a Writer document is open
    When I create all Type charts in Writer using default variables
    Then the charts are created successfully
