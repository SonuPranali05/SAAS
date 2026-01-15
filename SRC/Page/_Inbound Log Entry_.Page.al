page 50005 "Inbound Log Entry"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Inbound Log Entry";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater("Inbound Log Entry")
            {
                //field(Payload; Payload)
                //{
                //    ApplicationArea = all;
                // }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Field Name"; Rec."Field Name")
                {
                    ApplicationArea = All;
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            //}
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
                Caption = 'Test Payload';

                trigger OnAction()
                var
                    CreateInvStg: Codeunit "Create Invoice Staging";
                begin
                    CreateInvStg.UpdateStaging(Payload);
                end;
            }
        }
    }
    var InvoiceHeaderStaging: Integer;
    Payload: Text;
}
