table 50007 "Sales Invoiec Line Staging"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Sales Invoice No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "G/L No."; code[20])
        {
        }
        field(3; "Line No."; Integer)
        {
        }
        field(4; Amount; Decimal)
        {
        }
        field(6; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(5; "Weight (Pcs/Gross WT)"; Decimal)
        {
        }
        field(7; Processed; Boolean)
        {
        }
        field(8; "Creation Date time"; DateTime)
        {
        }
        field(9; "Retry Count"; Integer)
        {
        }
        field(10; "Process Date time"; DateTime)
        {
        }
        field(11; "Cost Center (Station Code)"; Code[20])
        {
        }
        field(12; "Department"; Code[20])
        {
        }
        field(13; "Cashier Code(Cargo Agent Code)"; Code[20])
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
