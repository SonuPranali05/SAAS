table 52004 UserTest
{
    Caption = 'UserTest';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; ID; Integer)
        {
            Caption = 'ID';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(3; Organisation; Text[100])
        {
            Caption = 'Organisation';
        }
        field(4; Email; Text[100])
        {
            Caption = 'Email';
        }

    }
    keys
    {
        key(PK; ID)
        {
            Clustered = true;
        }
    }
}
