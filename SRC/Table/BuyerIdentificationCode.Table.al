table 99912 BuyerIdentificationCode
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; SchemeID; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'BuyerID Type Code/Scheme ID';
        }
        field(2; SchemeDescription; text[60])
        {
            DataClassification = ToBeClassified;
            Caption = 'BuyerID Type Description/Scheme Description';
        }
    }
    keys
    {
        key(Key1; SchemeID)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    // Add changes to field groups here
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
