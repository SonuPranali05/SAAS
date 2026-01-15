table 55000 "Test Job Queue"
{
    Caption = 'Test Job Queue';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Entry; Integer)
        {
            Caption = 'Entry';
            AutoIncrement = true;
        }
        field(2; Id; Integer)
        {
            Caption = 'Id';
        }
        field(3; Staus; Text[100])
        {
            Caption = 'Staus';
        }
    }
    keys
    {
        key(PK; Entry)
        {
            Clustered = true;
        }
    }
}
