pageextension 99915 PostedSalesCrMemoList extends "Posted Sales Credit Memos"
{
    layout
    {
        addafter("No.")
        {
            field("ZATCA Processed"; Rec."ZATCA Processed")
            {
                ApplicationArea = All;
            }
            field("ZATCA QR Code"; Rec."ZATCA QR Code")
            {
                ApplicationArea = All;
            }
            field("QR Code Generation Date Time"; Rec."QR Code Generation Date Time")
            {
                ApplicationArea = All;
            }
            field("Posting Date_"; Rec."Posting Date")
            {
                ApplicationArea = All;
            }
        }
    }
    var myInt: Integer;
}
