# Cluster: 33
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 33

# Source: AOOTest-89_Manual_Breaks_-_Page_break.html
    Scenario: AOOTest-89 Manual Breaks - Page break
        Given Start AOO Writer
        Then Start Successfully.
        When Input some text with page break followed, such as "Page1" + [page break]
        Then Input successfully, the document will has many pages, every page has content "Page[N]".
        When Move cursor on the end page content, press Delete to delete the page break
        Then Page break was deleted, string in next page come to the end of the page ahead of it.
        When Save it as ODT file.
        Then page break can be inserted and deleted successfully.
        When Save it as DOC file
        Then page break can be inserted and deleted successfully.

# Source: AOOTest-51_Manual_Breaks_-_Line_break.html
    Scenario: AOOTest-51 Manual Breaks - Line break
        Given Start AOO Writer
        Then Start Successfully.
        When Input some text with line break followed, such as "Line1" + [line break]
        Then Input successfully, the document will look like:
        When Move cursor on the end of a line, press Delete to delete the line break
        Then Line break was deleted, string in next line come to the end of the line ahead of it.
        When Save it as ODT file.
        Then line break can be inserted and deleted successfully.
        When Save it as DOC file
        Then line break can be inserted and deleted successfully.
