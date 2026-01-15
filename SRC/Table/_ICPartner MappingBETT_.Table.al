table 65015 "ICPartner MappingBETT"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "BC IC Partner Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "FSCM IC Partner Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "BC IC Partner Code")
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
