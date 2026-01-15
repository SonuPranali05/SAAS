table 50009 "PurchaseOrder Tracking Staging"
{
    Caption = 'PurchaseOrder Tracking Staging';
    DataClassification = ToBeClassified;
    TableType = Temporary;

    fields
    {
        field(1; "No"; Code[20])
        {
            Caption = '';
        }
        field(2; "Pay-to Vendor No."; Code[20])
        {
            Caption = 'Pay-to Vendor No.';
        }
        field(3; "Pay-to Name"; Text[100])
        {
            Caption = 'Pay-to Name';
        }
        field(4; "Posting Description"; Text[100])
        {
            Caption = 'Posting Description';
        }
        field(5; Amount; Decimal)
        {
        }
        field(6; VAT; Decimal)
        {
        }
        field(7; "Amount Including VAT"; Decimal)
        {
        }
        field(8; "Order Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(9; "Delivery Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(10; Station; Code[20])
        {
            Caption = 'Document Date';
        }
        field(11; "Vendor Invoice No."; Code[35])
        {
            Caption = 'Vendor Invoice No.';
        }
        field(12; Requested; Code[20])
        {
            Caption = 'Document Date';
        }
        field(13; Remark; Code[20])
        {
            Caption = 'Document Date';
        }
        field(14; SrNo; Integer)
        {
            Caption = 'SRNo';
        }
        field(15; CurrecyCode; Code[10])
        {
            Caption = 'Currency Code';
        }
    }
    keys
    {
        key(PK; "No")
        {
            Clustered = true;
        }
    }
}
