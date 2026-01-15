table 65008 "Vendor MappingBETT"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "BC Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "FSCM_Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "BC Vendor No.")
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
