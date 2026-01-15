table 52002 "CAR INTEGRATION SETUP"
{
    Caption = 'CAR INTEGRATION SETUP';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Id; Code[10])
        {
            Caption = 'Id';
        }
        field(2; "Client ID"; Text[100])
        {
            Caption = 'Client ID';
        }
        field(3; "Client Secret Key"; Text[100])
        {
            Caption = 'Client Secret Key';
        }
        field(4; Scope; Text[100])
        {
            Caption = 'Scope';
        }
        field(5; "Grant Type"; Text[100])
        {
            Caption = 'Grant Type';
        }
        field(6; "Token Generation URL"; Text[100])
        {
            Caption = 'Token Generation URL';
        }
    }
    keys
    {
        key(PK; Id)
        {
            Clustered = true;
        }
    }
}
