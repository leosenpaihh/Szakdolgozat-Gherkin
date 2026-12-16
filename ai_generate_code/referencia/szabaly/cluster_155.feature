# Cluster: 155
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 155

# Source: AOOTest-693_Create_table_by__-_Tab.html
    Scenario: AOOTest-693 Create table by  - Tab
        Given New a Text Document
        When Input +----+----+ ,then Enter
        When Input + Tab Tab +Tab Tab +
        When Input +----+Tab Tab +
        When You can try different columns and width
        Then the step should succeed
