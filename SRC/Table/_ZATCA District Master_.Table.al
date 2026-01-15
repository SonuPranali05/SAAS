table 99902 "ZATCA District Master"
{
    Caption = 'ZATCA District Master';
    DataClassification = ToBeClassified;
    DrillDownPageId = "ZATCA District Master";
    LookupPageId = "ZATCA District Master";

    fields
    {
        field(1; District; Text[100])
        {
            Caption = 'District';
        }
        field(2; "District Arabic"; Text[100])
        {
            Caption = 'District Arabic';
        }
    }
    keys
    {
        key(PK; District)
        {
            Clustered = true;
        }
    }
}
