page 50007 "Sales Invoice Line Staging"
{
    PageType = ListPart;
    ApplicationArea = All;
    //UsageCategory = Administration;
    Caption = 'Stging Sales Line';
    Editable = false;
    SourceTable = "Sales Invoiec Line Staging";

    layout
    {
        area(Content)
        {
            repeater("Sales Invoiec Line")
            {
                field("Sales Invoice No."; Rec."Sales Invoice No.")
                {
                    ApplicationArea = All;
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("G/L No."; Rec."G/L No.")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Weight (Pcs/Gross WT)"; Rec."Weight (Pcs/Gross WT)")
                {
                }
                field(Processed; Rec.Processed)
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                end;
            }
        }
    }
}
