# Cluster: 155
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 155
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-693_Create_table_by__-_Tab.html
Feature: Create table by Tab

  Scenario: Create a table using Tab key combinations
    Given a new Text Document is open
    When I input "+----+----+" and then press Enter
    Then a one row, two column table is created
    When I input "+" followed by Tab Tab "+" followed by Tab Tab "+"
    Then a one row, two column table is created
    When I input "+----+" followed by Tab Tab "+"
    Then a one row, two column table is created
    And I can try different columns and width

