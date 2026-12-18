# Cluster: 35
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 35

# Source: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
    Scenario: AOOTest-629 AOO4.0 Using existing data in table to create Column Chart in Writer
        Given Launch AOO and create a text document.
        When Create table, e.g.
        When Select the table, click menu 'Insert-)Object-)Chart'
        Then 'Chart Wizard' dilaog popup.
        When Modify the data in table
        Then Chart refresh correctly

# Source: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
    Scenario: AOOTest-799 Using existing data in table to create Column Chart in SW
        Given Launch AOO and create a SW document.
        When Create table, e.g.
        When Select the table, click menu 'Insert-)Object-)Chart'
        Then 'Chart Wizard' dilaog popup.
        When Modify the data in table
        Then Chart refresh correctly
