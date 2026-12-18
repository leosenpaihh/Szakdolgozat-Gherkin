# Cluster: 24
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 6

Feature: Cluster 24

# Source: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
    Scenario: AOOTest-386 Data - Validity - Criteria -Text length -greater than or equal 00065
        Given New a SC , select a cell range and click menu 'Data -) Validity', select Criteria tab
        When select 'Text length' from 'Allow'
        When select 'Error Alert' tab,check 'Show error message when invalid values are entered',input some messages in 'Error message' ,click ok
        Then Validity dialog is closed.
        When Input 15 letters in the range,press 'Enter'
        Then No message dialog
        When Input 10 letters in the range,press 'Enter'
        Then No message dialog
        When Input 9 letters in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The text you input in step 6 is not accepted
        When Input ' '(a blank) in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The text you input in step 8 is not accepted

# Source: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
    Scenario: AOOTest-387 Data - Validity - Criteria -Time
        Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
        When select 'Time' from 'Allow'
        When select 'Error Alert' tab,check 'Show error message when invalid values are entered',input some messages in 'Error message' ,click ok
        Then Validity dialog is closed.
        When Input '27:00' in the range,press 'Enter'
        Then No message dialog
        When Input '21:00' in the range,press 'Enter'
        Then No message dialog
        When Input 1.125 in the range,press 'Enter'
        Then No message dialog
        When Input 0.875 in the range,press 'Enter'
        Then No message dialog
        When Input '03:00:01' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The time you input in step 8 is not accepted
        When Input '20:59:59' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The time you input in step 10 is not accepted
        When Input 1.126 in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The number you input in step 12 is not accepted
        When Input 0.874 in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The number you input in step 14 is not accepted
        When Input letters in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The letters you input in step 16 is not accepted
        When Input 24:00 in the range,press 'Enter'
        Then No message dialog
        When Input 12:00 in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The time you input in step 19 is not accepted

# Source: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
    Scenario: AOOTest-399 Support 1024ColumnsData - Validity - Criteria -Date - greater than
        Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
        When select 'Date' from 'Allow'
        When select 'Error Alert' tab,check 'Show error message when invalid values are entered',input some messages in 'Error message' ,click ok
        Then Validity dialog is closed.
        When Input '02/01/08' in the range,press 'Enter'
        Then No message dialog
        When Input '01/02/08' in the range,press 'Enter'
        Then No message dialog
        When Input '01/01/08' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The date you input in step 6 is not accepted
        When Input '12/31/07' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The date you input in step 8 is not accepted

# Source: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
    Scenario: AOOTest-385 Data - Validity - Criteria -Decimal - equal 00061
        Given New a sc , select a cell range and click menu 'Data-) Validity', select Criteria tab
        When select 'Decimal' from 'Allow'
        When select 'Error Alert' tab,check 'Show error message when invalid values are entered',input some messages in 'Error message' ,click ok
        Then Validity dialog is closed.
        When Input 0.33333333 in the range,press 'Enter'
        Then No message dialog
        When Input '=1/3' in the range,press 'Enter'
        Then No message dialog
        When Input 0.3 in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The number you input in step 6 is not accepted
        When Input 0.333333333 in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The number you input in step 8 is not accepted
        When Input letters in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The letters you input in step 10 is not accepted

# Source: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
    Scenario: AOOTest-384 Data - Validity - Criteria -Date - not between 00059
        Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
        When select 'Date' from 'Allow'
        When select 'Error Alert' tab,check 'Show error message when invalid values are entered',input some messages in 'Error message' ,click ok
        Then Validity dialog is closed.
        When Input '12/31/07' in the range,press 'Enter'
        Then No message dialog
        When Input '03/02/08' in the range,press 'Enter'
        Then No message dialog
        When Input '01/01/08' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The date you input in step 6 is not accepted
        When Input '03/01/08' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The date you input in step 8 is not accepted
        When Input '01/02/08' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The date you input in step 10 is not accepted
        When Input '02/29/08' in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The date you input in step 12 is not accepted
        When Input some letters in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The text you input in step 14 is not accepted
        When Input number between 39448 and 39508 (included) in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The number you input in step 16 is not accepted

# Source: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html
    Scenario: AOOTest-388 Data - Validity - Criteria -Whole numbers -less than or equal 00069
        Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
        When select 'Whole Numbers' from 'Allow'
        When select 'Error Alert' tab,check 'Show error message when invalid values are entered',input some messages in 'Error message' ,click ok
        Then Validity dialog is closed.
        When Input 99 in the range,press 'Enter'
        Then No message dialog
        When Input 100 in the range,press 'Enter'
        Then No message dialog
        When Input 101 in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The number you input in step 6 is not accepted
        When Input 45.5 in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The number you input in step 8 is not accepted
        When Input letters in the range,press 'Enter'
        Then A stop message dialog appears
        When Press 'Enter'
        Then The letters you input in step 10 is not accepted
