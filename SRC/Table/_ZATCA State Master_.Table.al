table 99901 "ZATCA State Master"
{
    Caption = 'ZATCA State Master';
    DataClassification = ToBeClassified;
    DrillDownPageId = "ZATCA State Master";
    LookupPageId = "ZATCA State Master";

    fields
    {
        field(1; State; Text[100])
        {
            Caption = 'State';
        }
        field(2; "State Arabic"; Text[100])
        {
            Caption = 'State Arabic';
        }
    }
    keys
    {
        key(PK; State)
        {
            Clustered = true;
        }
    }
}
