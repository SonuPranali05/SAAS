table 50006 "Sales Invoiec Header Staging"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Sales Invoice No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Customer No."; code[20])
        {
        }
        field(3; "Transaction Date"; Date)
        {
        }
        field(4; "MAWB (Master Airway Bill)"; code[20])
        {
        }
        field(5; "VAT Number"; Code[20])
        {
        }
        field(6; "Customer VAT Number"; code[20])
        {
        }
        field(7; "Payment Reference No."; code[250]) //Changed from 50 to 250 //PG_02012025
        {
        }
        field(8; "Payment Mode"; Code[20])
        {
        }
        field(9; "Cost Center (Station Code)"; Code[20])
        {
        }
        field(10; "Department"; Code[20])
        {
        }
        field(11; "Cashier Code(Cargo Agent Code)"; Code[20])
        {
        }
        field(12; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(13; Processed; Boolean)
        {
        }
        field(14; "Creation Date time"; DateTime)
        {
        }
        field(15; "Retry Count"; Integer)
        {
        }
        field(16; "Process Date time"; DateTime)
        {
        }
        field(17; "Cash Customer"; Boolean)
        {
        }
        field(18; "Customer Contact No."; Code[20])
        {
        }
        field(19; "SADAD Payment Reference No."; code[250]) //Changed from 50 to 250 //PG_02012025
        {
        }
        //GITL_RT_22112024++
        field(20; "Customer Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        //GITL_RT_22112024--
        //GITL_PG_09122024++
        field(21; "Total Pieces"; Integer)
        {
        }
        field(22; "Consignee Name"; code[256])
        {
        }
        field(23; "Agent Name"; code[256])
        {
        }
        field(24; "Delivered Pieces"; Integer)
        {
        }
        field(26; "Customs Doc Ref Number"; Integer)
        {
        }
        //GITL_PG_09122024--
        //GITL_PG_12122024++
        field(25; "Tax Invoice"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }
    var myInt: Integer;
    trigger OnInsert()
    begin
    //GITL_PG_12122024++
    // 
    //GITL_PG_12122024--
    end;
    trigger OnModify()
    begin
    end;
    trigger OnDelete()
    begin
    end;
    trigger OnRename()
    begin
    end;
}
