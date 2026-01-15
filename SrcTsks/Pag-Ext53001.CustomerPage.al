
pageextension 53001 Customer_Page extends "Customer Card"
{
    layout
    {
        addafter("Balance (LCY)")
        {
            field("Strict Credit Block"; Rec."Strict Credit Block")
            {
                ApplicationArea = All;
            }
        }
    }
}
