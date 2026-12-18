# Csoport: 34
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Inserting Indexes and Tables

  Background:
    Given a New Text Document

  Scenario Outline: Insert different types of indexes and tables
    When <action1>
    And <action2>
    And <action3>
    And <action4>
    And <action5>
    And <action6>
    Then <expected_result>

    Examples:
      | action1                                                              | action2                                                                                                           | action3                                                                 | action4                                                                               | action5                                                            | expected_result                                |
      | Insert a table, change its name tb1, and add caption, c_tb1        | Do step 2 to insert other tables, using different name and caption content, say tb2, c_tb2 ;.....              | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab | Input a title, select Index of Tables from Type combo box                              | Select References from Display, OK                                    | Index of Tables is inserted, just like:   |
      | Insert a graphic, change its name pic1, and add caption, c_pic1      | Do step 2 to insert other graphics, using different name and caption content, say, pic2, c_pic2 ;.....        | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab | Input a title, select Illustration Index from Type combo box                        | Select References from Display, OK                                    | Illustration Index table is inserted, just like: |
      | Insert some paragraphs, graphic, tables, objects, shapes              |                                                                                                               | Select menu Create-)Reference-)Indexes and Tables... in Index/Table tab   | Input a title, select User-Defined from Type combo box                              | Check on some options from Create from section, OK                    | User-Defined table is inserted, just like: |
      | Insert an object, change its name ob1, and add caption, c_ob1        | Do step 2 to insert other objects, using different name and caption content, say ob2, c_ob2 ;.....            | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab | Input a title, select Table of Objects from Type combo box                          | Check on some object types, OK                                        | Table of Objects is inserted, just like:   |
