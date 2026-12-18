# Csoport: 134
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html

Feature: Convert Text to Table and Text Input Field Navigation

  Background:
    Given Open AOO

  Scenario Outline: Convert text to table
    When <action>
    Then <result>

    Examples:
      | action                                                                        | result                                       |
      | New a Text Document, input some data and separate them by blank or tab     |                                          |
      | Select menu Table-)Convert -)Text to Table                                   | Convert Text to Table dialog pops up      |
      | Choose an option for separate text according to your input, OK                | Convert Text to Table Successfully         |
      | Undo/Redo                                                                     | Successfully                               |
      | Manual                                                                        | Importance:                                |

  Scenario Outline: Traveling between Input Fields
    When <action>
    Then <result>

    Examples:
      | action                                                                  | result                                                    |
      | Traveling from one Input Field to the next using TAB-Key              | Start Successfully                                        |
      | Open the Fields dialog by (Menu - Insert - Fields - Others)           | The reference was inserted in Frame successfully         |
      | Insert two input fields                                                | When traveling the complete content of the Input Field is selected |
      | Using the keyboard the CTRL-TAB-Key to insert a TAB character         | Insert a TAB character inside an Input Field             |
