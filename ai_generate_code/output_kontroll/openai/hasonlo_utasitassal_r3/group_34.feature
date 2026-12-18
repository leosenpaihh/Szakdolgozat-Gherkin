# Csoport: 34
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Inserting Indexes and Tables

  Background:
    Given a new document is created

  Scenario Outline: Inserting different types of Indexes and Tables
    When <action>
    Then <result>

    Examples:
      | action                                                                                                         | result                                      |
      | Insert a table, change its name tb1, and add caption, c_tb1                                                  | Several tables are inserted                 |
      | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab                              | Indexes and Tables dialog pops up          |
      | Input a title, select Index of Tables from Type combo box                                                      | Create from section is changed             |
      | Select References from Display, OK                                                                             | Index of Tables is inserted, just like:    |
      | Do step 4,5 to insert another Index of Tables                                                                  | Index of Tables is inserted, just like:    |
      | Insert a graphic, change its name pic1, and add caption, c_pic1                                               | Several graphics are inserted               |
      | Input a title, select Illustration Index from Type combo box                                                   | Create from section is changed             |
      | Select References from Display, OK                                                                             | Illustration Index table is inserted, just like: |
      | Do step 4,5 to insert another Illustration Index table                                                          | Illustration Index table is inserted, just like: |
      | Insert some paragraphs, graphic, tables, objects, shapes                                                       |                                              |
      | Input a title, select User-Defined from Type combo box                                                         | Create from section is changed             |
      | Check on some options from Create from section, OK                                                               | User-Defined table is inserted, just like: |
      | Insert an object, change its name ob1, and add caption, c_ob1                                                  | Several objects are inserted                |
      | Input a title, select Table of Objects from Type combo box                                                     | Create from section is changed             |
      | Check on some object types, OK                                                                                 | Table of Objects is inserted, just like:   |
