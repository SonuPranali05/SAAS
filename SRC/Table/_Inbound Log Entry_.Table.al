table 50005 "Inbound Log Entry"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "Invoice No."; code[20])
        {
        }
        field(3; "Description"; text[500])
        {
        }
        field(4; Status;Enum "Inbound Log Entry Status")
        {
        }
        field(5; Processed; Boolean)
        {
        }
        field(6; "Field Name"; code[30])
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
