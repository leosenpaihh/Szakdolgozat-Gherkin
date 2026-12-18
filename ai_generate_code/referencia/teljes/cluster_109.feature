# Cluster: 109
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 109

# Source: AOOTest-383_Data_-_Validity_-_Criteria_-check_input_field_format_type_Decimal_00055.html
    Scenario: AOOTest-383 Data - Validity - Criteria -check input field format type Decimal 00055
        Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
        When select 'Decimal' from 'Allow'
        Then Input field 'Value' appears
        When Input 1.55555 into 'Value',click ok
        Then Validity dialog is closed.
        When Open Validity dialog again,input -2.7846153
        Then Validity dialog is closed.
        When Open Validity dialog again,input time into 'Value',click ok
        Then An information about invalid format appears
        When Input date into 'Value',click ok
        Then An information about invalid format appears
        When Input some letters into 'Value',click ok
        Then An information about invalid format appears
        When select 'between' from 'Data'
        Then Input field 'Maximum' * 'Minimum' appears
        When repeat step 3 to step 8 ,check 'Maximum' * 'Minimum'
