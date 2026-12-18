# Cluster: 152
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 152

# Source: AOOTest-316_values_can_display_in_filter_if_set_Auto_filter_for_some_items_but_not_for_the_whole_line.html
    Scenario: AOOTest-316 values can display in filter if set Auto filter for some items but not for the whole line
        Given new a SC, enter some data into A1 to C4:
        When select cell A1 and B1(A*B), then click Data-)Filter-)Auto filter
        When click the small arrow at A1 or B1
        Then Verify instant filter displayed correctly:
