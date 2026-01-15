table 52003 StagingResponseOrange
{
    Caption = 'StagingResponseOrange';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; Name; Code[20])
        {
            Caption = 'Name';
        }
        field(2; Email; Text[100])
        {
            Caption = 'Email';
        }
        field(3; Message; Text[100])
        {
            Caption = 'Message';
        }
        field(4; Status; Boolean)
        {
            Caption = 'Status';
        }
    }
    keys
    {
        key(PK; Name)
        {
            Clustered = true;
        }
    }
}
