# Cluster: 33
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 33

# Source: AOOTest-89_Manual_Breaks_-_Page_break.html
    Scenario: AOOTest-89 Manual Breaks - Page break
        Given Start AOO Writer
        When Input some text with page break followed, such as "Page1" + [page break]
        When Move cursor on the end page content, press Delete to delete the page break
        When Save it as ODT file.
        When Save it as DOC file
        Then page break can be inserted and deleted successfully.

# Source: AOOTest-51_Manual_Breaks_-_Line_break.html
    Scenario: AOOTest-51 Manual Breaks - Line break
        Given Start AOO Writer
        When Input some text with line break followed, such as "Line1" + [line break]
        When Move cursor on the end of a line, press Delete to delete the line break
        When Save it as ODT file.
        When Save it as DOC file
        Then line break can be inserted and deleted successfully.
