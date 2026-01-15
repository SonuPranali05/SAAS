table 50008 "Customer Code Mapping Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "BC Customer Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Cosys Plus Customer Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Cosys Plus Station Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Cash Customer"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //RT_22112024++
        field(5; "User Id"; Code[50])
        {
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
    }
    keys
    {
        key(Key1; "BC Customer Code", "Cosys Plus Customer Code")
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
