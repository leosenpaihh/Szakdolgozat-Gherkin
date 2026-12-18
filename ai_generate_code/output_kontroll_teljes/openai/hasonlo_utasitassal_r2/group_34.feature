# Csoport: 34
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Inserting Tables of Various Types

  Background:
    Given a new document is created

  Scenario Outline: Insert a table of type <type>
    When <action>
    And <action2>
    And <action3>
    And <action4>
    And <action5>
    And <action6>
    Then <expected_result>

    Examples:
      | type                  | action                                                   | action2                                                                                                                                                   | action3                                                                                              | action4                                                                                                                               | action5                                                                                  | expected_result                               |
      | Index of Tables      | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab | Input a title, select Index of Tables from Type combo box                                                                                             | Select References from Display, OK                                                                 | Do step 4,5 to insert another Index of Tables                                                                                     | Do step 4,5 to insert another Index of Tables                                           | Index of Tables is inserted, just like:            |
      | Illustration Index    | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab | Input a title, select Illustration Index from Type combo box                                                                                           | Select References from Display, OK                                                                 | Do step 4,5 to insert another Illustration Index table                                                                              | Do step 4,5 to insert another Illustration Index table                                   | Illustration Index table is inserted, just like:  |
      | User-Defined          | Select menu Create-)Reference-)Indexes and Tables... in Index/Table tab             | Input a title, select User-Defined from Type combo box                                                                                                 | Check on some options from Create from section, OK                                                                 |                                                                                                                                       | Do step 4,5 to insert another User-Defined Tables                                       | User-Defined table is inserted, just like:        |
      | Table of Objects      | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab | Input a title, select Table of Objects from Type combo box                                                                                             | Check on some object types, OK                                                                        | Do step 4,5 to insert another Index of Tables                                                                                     |                                                                                        | Table of Objects is inserted, just like:            |
