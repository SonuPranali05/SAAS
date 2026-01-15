table 52007 LicenceUserTest
{
    Caption = 'LicenceUserTest';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; ID; Integer)
        {
            Caption = 'ID';
        }
        field(2; User; Text[100])
        {
            Caption = 'User';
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
