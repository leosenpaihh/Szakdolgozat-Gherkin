# Cluster: 61
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 61

# Source: AOOTest-1761_Existing_Text_DB_CSV_Table.html
    Scenario: AOOTest-1761 Existing Text DB CSV Table
        Given Launch AOO and click Database
        When In Database Wizard, check option "Connect to an existing database file" and select "Text" in dropdown listbox, then click "Next"
        When Click "Browse" and select folder where csv file(s) in and click OK
        Then One csv one table, if more csv in this folder, then will get all csv tables
        When Check option " 'Comma separated value' files (*.csv) " and click Finish
        When Save it as an odb file
        Then It canbe saved successfully
        When Check Tasks zone
        Then Task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled
        When Check Description
        Then Nothing in it
        When Check Tables zone
        Then All csv tables are listed
        When Check Preview zone
        Then Select Document, a snapshot of table is listed for each table
        When Check Status bar
        Then Database type: Text; Database name/database file path: C:\text(for example); User: none; IP: none

# Source: AOOTest-1762_Existing_SpreadSheet_Table.html
    Scenario: AOOTest-1762 Existing SpreadSheet Table
        Given Open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Alignment.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following alignment attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc
