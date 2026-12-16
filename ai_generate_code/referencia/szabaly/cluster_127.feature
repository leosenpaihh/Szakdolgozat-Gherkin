# Cluster: 127
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 127

# Source: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
    Scenario: AOOTest-2041 Text Input Field-Edit of input fields in read-only mode
        Given Start AOO Writer
        When Create a new field by "Create->Field->Others...",Switch to Functions Tab,Select "Input field" in the Type list area,type the text that you want to display as a help tip when you rest the mouse pointer over the field.Click Insert button.Click OK button.
        When Save as .odt file and change file property to read-only
        When Open the document is in read-only mode, Edit input fields
        When Check the field shadings for Input Fields
        Then Also the field shadings for Input Fields are visible in read-only mode.

# Source: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
    Scenario: AOOTest-2046 User Variable Input Field-Edit of input fields in read-only mode
        Given Start AOO Writer
        When Create a new field by "Create->Field->Others...",
        When Save as .odt file and change file property to read-only
        When Open the document is in read-only mode, Edit input fields
        When Check the field shadings for Input Fields
        Then Also the field shadings for Input Fields are visible in read-only mode.
