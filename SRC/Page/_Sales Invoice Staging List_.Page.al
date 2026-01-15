page 50008 "Sales Invoice Staging List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    Editable = false;
    Caption = 'Staging Sales List';
    SourceTable = "Sales Invoiec header Staging";
    CardPageId = "Sales Header Staging";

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
                //GITL_PG_22052024++
                //GITL_PG_22112024++
                field("Cost Center (Station Code)"; Rec."Cost Center (Station Code)")
                {
                    ApplicationArea = ALL;
                }
                //GITL_PG_22112024--
                field("Process Date"; Rec."Process Date time")
                {
                    ApplicationArea = All;
                    Caption = 'Process Date';
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                }
                field(TotalAmount; TotalAmount)
                {
                    ApplicationArea = All;
                    Caption = 'Total Amount';
                }
                //GITL_PG_22052024--
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Payment Reference No."; Rec."Payment Reference No.")
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                }
                field("Customer No."; Rec."Customer No.")
                {
                }
                field("MAWB (Master Airway Bill)"; Rec."MAWB (Master Airway Bill)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cashier Code(Cargo Agent Code)"; Rec."Cashier Code(Cargo Agent Code)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                //GITL_PG_09122024++
                field("Total Pieces"; Rec."Total Pieces")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Consignee Name"; Rec."Consignee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Delivered Pieces"; Rec."Delivered Pieces")
                {
                    ApplicationArea = All;
                }
                //GITL_PG_12122024++
                field("Tax Invoice"; Rec."Tax Invoice")
                {
                    ApplicationArea = All;
                }
                field("Customs Doc Ref Number"; Rec."Customs Doc Ref Number")
                {
                }
                //GITL_PG_12122024--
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
    //GITL_PG_23052024++   //GITL_PG_23052024//GITL_PG_22052024
    //GITL_PG_311-2024++
    //GITL_PG_311-2024--
    trigger OnAfterGetRecord()
    var
        RecSalesInvocieLineStag: Record "Sales Invoiec Line Staging";
    begin
        Clear(TotalAmount);
        RecSalesInvocieLineStag.Reset();
        RecSalesInvocieLineStag.SetRange("Sales Invoice No.", Rec."Sales Invoice No.");
        If RecSalesInvocieLineStag.FindSet() then
            repeat
                TotalAmount := TotalAmount + RecSalesInvocieLineStag.Amount;
            until RecSalesInvocieLineStag.Next() = 0;
    end;
    //GITL_PG_23052024--GITL_PG_22052024
    // trigger OnOpenPage()
    // var
    //     myInt: Integer;
    // begin
    //     CustomerCodeMapping.RESET;
    //     CustomerCodeMapping.SETRANGE("User Id", UserId);
    //     IF CustomerCodeMapping.FindSet() then begin
    //         Rec.SETFILTER(Rec."Cost Center (Station Code)", CustomerCodeMapping."Cosys Plus Customer Code");
    //         CurrPage.Update();
    //     end;
    // end;
    //GITL_PG_22112024++
    trigger OnOpenPage()
    var
        UserTesting: Record "Customer Code Mapping Master";
        counting: Integer;
        Filtering: Text;
    begin
        Clear(counting);
        Clear(Filtering);
        UserTesting.Reset();
        UserTesting.SetRange(UserTesting."User Id", UserId);
        If UserTesting.FindFirst() then begin
            repeat
                counting := counting + 1;
                if counting = 1 then
                    Filtering := UserTesting."Cosys Plus Customer Code"
                else
                    Filtering := Filtering + '|' + UserTesting."Cosys Plus Customer Code";
            until UserTesting.Next() = 0;
            Rec.FilterGroup(100);
            //Rec.SetRange(Rec."Location Code", UserTesting."Code Centre");
            Rec.SetFilter(Rec."Cost Center (Station Code)", Filtering);
            Rec.FilterGroup(0);
        end;
    end;
    //GITL_PG_22112024--
    var
        myInt: Integer;
        TotalAmount: Decimal; //GITL_PG_23052024//GITL_PG_22052024
        abc: Code[20];
        User: Record User;
        CustomerCodeMapping: record "Customer Code Mapping Master";
}
