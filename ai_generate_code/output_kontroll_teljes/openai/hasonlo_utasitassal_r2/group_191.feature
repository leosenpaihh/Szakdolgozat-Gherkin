# Csoport: 191
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation in Writer and Impress

  Background:
    Given a user has opened the application

  Scenario Outline: Create chart of a specific type
    When the user <action>
    Then <expected_result>

    Examples:
      | action                                               | expected_result                                             |
      | Create all Type chart in Impress. stack series and smooth lines variable are covered | Create all Type chart in Impress. stack series and smooth lines variable are covered |
      | Start Writer document                                 | Start Writer document                                       |
      | Create all 3D Type chart in Writer. Variable using default. | Create all 3D Type chart in Writer. Variable using default. |
      | Save the document and open it again                  | Charts should show up with no change                       |
      | Create all Type chart in Writer. Variable using default. | Create all Type chart in Writer. Variable using default.   |
