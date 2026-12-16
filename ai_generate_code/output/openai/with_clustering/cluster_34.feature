# Cluster: 34
# AI: OPENAI
# Tesztesetek száma: 4

Feature: Index and Tables Insertion

  Background: 
    Given a new document is opened

  Scenario Outline: Inserting different types of indexes and tables
    When <action>
    Then <result>

    Examples:
      | action                                                                                               | result                                        |
      | Insert a table, change its name tb1, and add caption, c_tb1                                        | Several tables are inserted                  |
      | Do step 2 to insert other tables, using different name and caption content, say tb2, c_tb2        | Indexes and Tables dialog pops up           |
      | Input a title, select Index of Tables from Type combo box                                          | Create from section is changed               |
      | Select References from Display, OK                                                                   | Index of Tables is inserted, just like:     |
      | Do step 4,5 to insert another Index of Tables                                                       | Index of Tables is inserted, just like:     |
      
  Scenario Outline: Inserting Illustration Index
    When <illustration_action>
    Then <illustration_result>

    Examples:
      | illustration_action                                                                                  | illustration_result                          |
      | Insert a graphic, change its name pic1, and add caption, c_pic1                                     | Several graphics are inserted                |
      | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab                   | Indexes and Tables dialog pops up           |
      | Input a title, select Illustration Index from Type combo box                                         | Create from section is changed               |
      | Select References from Display, OK                                                                    | Illustration Index table is inserted, just like: |
      | Do step 4,5 to insert another Illustration Index table                                                | Illustration Index table is inserted, just like: |
      
  Scenario Outline: Inserting User-Defined table
    When <user_defined_action>
    Then <user_defined_result>

    Examples:
      | user_defined_action                                                                                  | user_defined_result                          |
      | Insert some paragraphs, graphic, tables, objects, shapes                                             | Indexes and Tables dialog pops up           |
      | Input a title, select User-Defined from Type combo box                                              | Create from section is changed               |
      | Check on some options from Create from section, OK                                                  | User-Defined table is inserted, just like:  |
      
  Scenario Outline: Inserting Table of Objects
    When <object_action>
    Then <object_result>

    Examples:
      | object_action                                                                                       | object_result                               |
      | Insert an object, change its name ob1, and add caption, c_ob1                                      | Several objects are inserted                |
      | Input a title, select Table of Objects from Type combo box                                          | Create from section is changed               |
      | Check on some object types, OK                                                                      | Table of Objects is inserted, just like:   |