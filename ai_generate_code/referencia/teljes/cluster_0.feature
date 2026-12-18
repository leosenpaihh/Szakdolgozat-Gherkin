# Cluster: 0
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 0

# Source: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
    Scenario: AOOTest-2044 User Variable Input Field-No Field Names for Input Fields
        Given Start AOO Writer
        Then Start Successfully.
        When Create a new field by "Create->Field->Others...",
        Then The reference was inserted in Frame successfully
        When Check Field name in text area
        Then Field Names are no longer shown for Input Field

# Source: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html
    Scenario: AOOTest-2026 Text Input Field-No Field Names for Input Fields
        Given Start AOO Writer
        Then Start Successfully.
        When Create a new field by "Create->Field->Others...",Switch to Functions Tab,Select "Input field" in the Type list area,type the text that you want to display as a help tip when you rest the mouse pointer over the field.Click Insert button.Click OK button.
        Then The reference was inserted in Frame successfully
        When Check Field name in text area
        Then Field Names are no longer shown for Input Field
