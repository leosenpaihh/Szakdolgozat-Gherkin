# Cluster: 109
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 109

# Source: AOOTest-383_Data_-_Validity_-_Criteria_-check_input_field_format_type_Decimal_00055.html
    Scenario: AOOTest-383 Data - Validity - Criteria -check input field format type Decimal 00055
        Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
        When select 'Decimal' from 'Allow'
        When Input 1.55555 into 'Value',click ok
        When Open Validity dialog again,input -2.7846153
        When Open Validity dialog again,input time into 'Value',click ok
        When Input date into 'Value',click ok
        When Input some letters into 'Value',click ok
        When select 'between' from 'Data'
        When repeat step 3 to step 8 ,check 'Maximum' * 'Minimum'
        Then the step should succeed
