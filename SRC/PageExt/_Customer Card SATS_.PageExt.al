pageextension 50010 "Customer Card SATS" extends "Customer Card"
{
    layout
    {
        addafter("No.")
        {
            field("Agent Code"; Rec."Agent Code")
            {
                ApplicationArea = All;
                Caption = 'Agent Code';
                ToolTip = 'Specifies the value of the agent';
            }
            field("Walk-In Customer"; Rec."Walk-In Customer")
            {
                ApplicationArea = All;
                Caption = 'Walk-In Customer';
                ToolTip = 'Specifies the value of either this customer is walk in or credit customer ';
            }
            //GITL_PG_12122024++
            field("Customer Type"; Rec."Customer Type")
            {
                ApplicationArea = All;
                Caption = 'Customer Type';
                ShowMandatory = true;
            }
        //GITL_PG_12122024--
        }
    }
    trigger OnOpenPage()
    begin
        RecCustMapp.Setrange(RecCustMapp."User Id", UserId);
        If RecCustMapp.FindFirst()then Error('You dont have permission to open this page');
    end;
    var RecCustMapp: Record "Customer Code Mapping Master";
}
