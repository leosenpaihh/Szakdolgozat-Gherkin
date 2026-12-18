# Cluster: 77
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 77

# Source: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
    Scenario: AOOTest-2045 Text Input Field-Selection of Input Fields
        Given Start AOO Writer
        Then Start Successfully.
        When Create a new field by "Create->Field->Others...",
        Then The reference was inserted in Frame successfully
        When When select the input field text selection
        Then The complete Input Field can be added to the text selection.

# Source: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html
    Scenario: AOOTest-2025 User Variable Input Field-Selection of Input Fields
        Given Start AOO Writer
        Then Start Successfully.
        When Create a new field by "Create->Field->Others...",
        Then The reference was inserted in Frame successfully
        When When select the input field text selection
        Then The complete Input Field can be added to the text selection.
