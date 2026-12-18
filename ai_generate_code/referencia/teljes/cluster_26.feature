# Cluster: 26
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 26

# Source: AOOTest-660_TOC_-_Background_-_Color.html
    Scenario: AOOTest-660 TOC - Background - Color
        Given New a Text Document and input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Background tab
        Then Indexes and Tables dialog pops up
        When Select a color, OK
        Then TOC is inserted
        When Edit the TOC, select Background tab, select other color ,OK
        Then Successfully

# Source: AOOTest-665_TOC_-_Entries_Structures.html
    Scenario: AOOTest-665 TOC - Entries Structures
        Given New a Text Document
        When Input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables in Entries tab,select Level 1
        Then Indexes and Tables dialog pops up
        When Click T button in Structure, change Fill character to _,OK
        Then TOC is inserted, tab stop becomes _
        When Edit the TOC, select Entries tab, apply other style to the buttons of structures ,OK
        Then Successfully

# Source: AOOTest-661_TOC_-_Background_-_Graphic.html
    Scenario: AOOTest-661 TOC - Background - Graphic
        Given New a Text Document, input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Background tab
        Then Indexes and Tables dialog pops up
        When Select Graphic from Background type,
        Then TOC is inserted
        When Edit the TOC, select Background tab, select Area option ,OK
        Then The background is covered by the stretched graphic
        When Edit the TOC, select Background tab, select Position option ,click a position, such as Left ,OK
        Then Successfully
