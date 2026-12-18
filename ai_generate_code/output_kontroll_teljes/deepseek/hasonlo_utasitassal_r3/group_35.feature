# Csoport: 35
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Using existing data in table to create Column Chart

  Scenario Outline: Create Column Chart from existing table data in <app>
    Given Launch AOO and create a <app> document
    And Create table, e.g.
    When Select the table, click menu 'Insert->Object->Chart'
    Then 'Chart Wizard' dialog popup
    When Modify the data in table
    Then Chart refresh correctly

    Examples:
      | app    |
      | Writer |
      | SW     |
