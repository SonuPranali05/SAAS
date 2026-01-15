page 50009 "Customer Code Mapping Master"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    //Editable = false;
    Caption = 'Customer Code Mapping Master';
    SourceTable = "Customer Code Mapping Master";

    layout
    {
        area(Content)
        {
            repeater("Customer Code Mapping Details")
            {
                field("BC Customer Code"; Rec."BC Customer Code")
                {
                    ApplicationArea = All;
                    TableRelation = Customer."No.";
                }
                field("Cosys Plus Customer Code"; Rec."Cosys Plus Customer Code")
                {
                }
                field("Cosys Plus Station Code"; Rec."Cosys Plus Station Code")
                {
                }
                // field("Cash Customer"; Rec."Cash Customer")
                // {
                // }//Commented_PG26122024_2024
                //RT_22112024++
                field("User Id"; Rec."User Id")
                {
                }
            //RT_22112024--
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
    var myInt: Integer;
}
