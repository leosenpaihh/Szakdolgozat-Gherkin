# Cluster: 78
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 78

# Source: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
    Scenario: AOOTest-2024 Text Input Field-Traveling between Input Fields
        Given Start AOO Writer
        Then Start Successfully.
        When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
        Then The reference was inserted in Frame successfully
        When Insert two input fields
        Then When traveling the complete content of the Input Field is selected
        When Using the keyboard the CTRL-TAB-Key have to be used.
        Then Insert a TAB character inside an Input Field

# Source: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html
    Scenario: AOOTest-2042 User Variable Input Field-Traveling between Input Fields
        Given Start AOO Writer
        Then Start Successfully.
        When Create a new field by "Create->Field->Others...",
        Then The reference was inserted in Frame successfully
        When Insert two variable input fields
        Then When traveling the complete content of the Input Field is selected
        When Using the keyboard the CTRL-TAB-Key have to be used.
        Then Insert a TAB character inside an Input Field
