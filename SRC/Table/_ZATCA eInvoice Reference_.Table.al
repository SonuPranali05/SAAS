table 99907 "ZATCA eInvoice Reference"
{
    fields
    {
        field(1; "Document Type";enum GlobalDocTypeCT)
        {
            DataClassification = ToBeClassified;
        //OptionCaption = 'Invoice,Credit Memo,Debit Note,Service Invoice,Service Credit Memo,Sale Receipt,Sale Return Receipt,Sales Debit Note Receipt';
        //OptionMembers = Invoice,"Credit Memo","Debit Note","Service Invoice","Service Credit Memo","Sale Receipt","Sale Return Receipt","Sales Debit Note Receipt";
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "ZATCA Reference No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Submission Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Submission Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Request XML File Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Request Signed XML File Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Response XML File Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Request XML File"; BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Request Signed XML File"; BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Response XML File"; BLOB)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No.")
        {
        }
    }
    fieldgroups
    {
    }
}
