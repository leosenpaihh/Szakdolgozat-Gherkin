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
    When the user performs the following actions:
      | Action                                                                       |
      | New a <DocumentType>                                                         |
      | Insert a <ItemType>, change its name <ItemName>, and add caption, <Caption> |
      | Do step 2 to insert other <ItemType>s, using different name and caption content, say <ItemName2>, <Caption2> |
      | Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab |
      | Input a title, select <TableType> from Type combo box                        |
      | Select References from Display, OK                                            |
      | Do step 4,5 to insert another <TableType>                                     |

    Examples:
      | DocumentType           | ItemType          | ItemName | Caption        | ItemName2 | Caption2        | TableType             |
      | Text Document          | graphic           | pic1     | c_pic1        | pic2      | c_pic2          | Illustration Index     |
      | SW                     | table             | tb1      | c_tb1         | tb2       | c_tb2           | Index of Tables        |
      | Text Document          | paragraphs, graphic, tables, objects, shapes |     |               |            |                   | User-Defined           |
      | SW                     | object            | ob1      | c_ob1         | ob2       | c_ob2           | Table of Objects       |
