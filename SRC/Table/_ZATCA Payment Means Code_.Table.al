Table 99910 "ZATCA Payment Means Code"
{
    LookupPageID = "ZATCA Code";
    DrillDownPageID = "ZATCA Code";

    fields
    {
        field(1; BCPaymentMode; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "ZATCA Code"; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "ZATCA Code Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; DefaultWhenBlank; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    KEYS
    {
        key(PK1; BCPaymentMode)
        {
            Clustered = true;
        }
    }
    FIELDGROUPS
    {
    }
}
