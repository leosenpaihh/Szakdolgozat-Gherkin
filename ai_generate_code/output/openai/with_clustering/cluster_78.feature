# Cluster: 78
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Traveling between Input Fields

  Background:
    Given the user has opened AOO Writer

  Scenario Outline: Traveling between input fields
    When <action>
    Then <result>

    Examples:
      | action                                               | result                                              |
      | Start AOO Writer                                    | Start Successfully.                                |
      | Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions | The reference was inserted in Frame successfully   |
      | Insert two input fields                              | When traveling the complete content of the Input Field is selected |
      | Using the keyboard the CTRL-TAB-Key have to be used. | Insert a TAB character inside an Input Field       |

  Scenario Outline: Traveling between variable input fields
    When <action>
    Then <result>

    Examples:
      | action                                               | result                                              |
      | Start AOO Writer                                    | Start Successfully.                                |
      | Create a new field by "Create->Field->Others..."   | The reference was inserted in Frame successfully   |
      | Insert two variable input fields                     | When traveling the complete content of the Input Field is selected |
      | Using the keyboard the CTRL-TAB-Key have to be used. | Insert a TAB character inside an Input Field       |