# Cluster: 34
# Referencia: szabalyalapu
# Tesztesetek száma: 4

Feature: Cluster 34

# Source: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
    Scenario: AOOTest-668 TOC - Type - Index of Tables
        Given New a SW,
        When Insert a table, change its name tb1, and add caption, c_tb1
        When Do step 2 to insert other tables, using different name and caption content, say tb2, c_tb2 ;.....
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
        When Input a title, select Index of Tables from Type combo box
        When Select References from Display, OK
        When Do step 4,5 to insert another Index of Tables
        When Do step 4,5 to insert another Index of Tables table
        When Do step 4,5 to insert another Index of Tables
        Then Index of Tables is inserted, just like:

# Source: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
    Scenario: AOOTest-667 TOC - Type - Illustration Index
        Given New a Text Document
        When Insert a graphic, change its name pic1, and add caption, c_pic1
        When Do step 2 to insert other graphics ,using different name and caption content, say, pic2, c_pic2 ;.....
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
        When Input a title, select Illustration Index from Type combo box
        When Select References from Display, OK
        When Do step 4,5 to insert another Illustration Index table
        When Do step 4,5 to insert another Illustration Index table
        When Do step 4,5 to insert another Illustration Index
        Then Illustration Index table is inserted, just like:

# Source: AOOTest-671_TOC_-_Type_-_User-Defined.html
    Scenario: AOOTest-671 TOC - Type - User-Defined
        Given New a Text Document
        When Insert some paragraphs, graphic, tables, objects, shapes
        When Select menu Create-)Reference-)Indexes and Tables... in Index/Table tab
        When Input a title, select User-Defined from Type combo box
        When Check on some options from Create from section, OK
        When Do step 4,5 to insert another User-Defined Tables
        Then the step should succeed

# Source: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
    Scenario: AOOTest-670 TOC - Type - Table of Objects
        Given New a SW,
        When Insert an object, change its name ob1, and add caption, c_ob1
        When Do step 2 to insert other objects, using different name and caption content, say ob2, c_ob2 ;.....
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
        When Input a title, select Table of Objects from Type combo box
        When Check on some object types, OK
        When Do step 4,5 to insert another Index of Tables
        Then the step should succeed
