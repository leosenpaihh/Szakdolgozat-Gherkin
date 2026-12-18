# Cluster: 61
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Database Functionality in AOO

  Background:
    Given Launch AOO

  Scenario Outline: Importing existing files into database
    When <action>
    Then <result>

    Examples:
      | action                                                                                                                                                  | result                                                                                                     |
      | click Database                                                                                                                                        |                                                                                                         |
      | In Database Wizard, check option "Connect to an existing database file" and select "<file_type>" in dropdown listbox, then click "Next"               |                                                                                                         |
      | Click "Browse" and select folder where <file_type> file(s) are located and click OK                                                                   | One <file_type> will create one table; if more <file_type> in this folder, then will get all <file_type> tables |
      | Check option "<file_type> files" and click Finish                                                                                                    |                                                                                                         |
      | Save it as an odb file                                                                                                                                 | It can be saved successfully                                                                             |
      | Check Tasks zone                                                                                                                                      | Task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled                   |
      | Check Description                                                                                                                                     | Nothing in it                                                                                            |
      | Check Tables zone                                                                                                                                     | All <file_type> tables are listed                                                                         |
      | Check Preview zone                                                                                                                                     | Select Document, a snapshot of table is listed for each table                                            |
      | Check Status bar                                                                                                                                      | Database type: <file_type>; Database name/database file path: C:\\text(for example); User: none; IP: none  |

    Examples:
      | file_type |
      | Text      |
      | Spreadsheet|

  Scenario: Validate spreadsheet opening in AOO
    When Open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    Then Open it in AOO
    And It can be opened successfully
    And Check the following alignment attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays the same between MS Excel and AOO Calc