# Cluster: 127
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 127

# Source: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
    Scenario: AOOTest-2041 Text Input Field-Edit of input fields in read-only mode
        Given Start AOO Writer
        Then Start Successfully.
        When Create a new field by "Create->Field->Others...",Switch to Functions Tab,Select "Input field" in the Type list area,type the text that you want to display as a help tip when you rest the mouse pointer over the field.Click Insert button.Click OK button.
        Then The reference was inserted in Frame successfully
        When Save as .odt file and change file property to read-only
        When Open the document is in read-only mode, Edit input fields
        Then Enable to edit of Input Fields in read-only mode
        When Check the field shadings for Input Fields
        Then Also the field shadings for Input Fields are visible in read-only mode.

# Source: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
    Scenario: AOOTest-2046 User Variable Input Field-Edit of input fields in read-only mode
        Given Start AOO Writer
        Then Start Successfully.
        When Create a new field by "Create->Field->Others...",
        Then The reference was inserted in Frame successfully
        When Save as .odt file and change file property to read-only
        When Open the document is in read-only mode, Edit input fields
        Then Enable to edit of Input Fields in read-only mode
        When Check the field shadings for Input Fields
        Then Also the field shadings for Input Fields are visible in read-only mode.
