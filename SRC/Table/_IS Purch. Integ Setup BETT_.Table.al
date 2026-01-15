table 65005 "IS Purch. Integ Setup BETT"
{
    Caption = 'IS Purch. Integ Setup BETT';
    DataClassification = AccountData;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Key';
        }
        field(2; "Web Service URL"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(3; "UserName"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(4; Password; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Client ID"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Client Secret"; Text[2048])
        {
            DataClassification = CustomerContent;
            ExtendedDatatype = Masked;
        }
        field(7; "Resouce URL"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Grant Type"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(9; Scope; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(10; "OAuth Token URL"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
