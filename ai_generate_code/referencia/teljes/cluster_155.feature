# Cluster: 155
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 155

# Source: AOOTest-693_Create_table_by__-_Tab.html
    Scenario: AOOTest-693 Create table by  - Tab
        Given New a Text Document
        When Input +----+----+ ,then Enter
        Then A one row, two column table is created
        When Input + Tab Tab +Tab Tab +
        Then A one row, two column table is created
        When Input +----+Tab Tab +
        Then A one row, two column table is created
        When You can try different columns and width
