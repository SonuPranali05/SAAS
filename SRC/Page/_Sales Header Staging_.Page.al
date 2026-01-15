page 50006 "Sales Header Staging"
{
    PageType = Card;
    ApplicationArea = All;
    //UsageCategory = Administration;
    //Editable = false;
    Caption = 'Staging Sales';
    SourceTable = "Sales Invoiec Header Staging";

    layout
    {
        area(Content)
        {
            group("Sales Invoice")
            {
                //Editable = EditOption;
                field("Sales Invoice No."; Rec."Sales Invoice No.")
                {
                    ApplicationArea = All;
                    //Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    //Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                //Added_GITL_PG_22112024++
                // field("Customer Name"; Rec."Customer Name")
                // {
                //     ApplicationArea = all;
                //     // Editable = false;
                // }
                //Added_GITL_PG_22112024--
                // field("New Customer Name"; Rec."New Customer Name")
                // {
                //     ApplicationArea = All;
                // }
                // field("New Customer Name Arabic"; Rec."New Customer Name Arabic")
                // {
                //     ApplicationArea = All;
                // }
                field("VAT Number"; Rec."VAT Number")
                {
                    ApplicationArea = All;
                    //Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                field("Customer VAT Number"; Rec."Customer VAT Number")
                {
                    ApplicationArea = All;
                    //Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                    ApplicationArea = All;
                    //Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                group(PRN)
                {
                    Visible = OnCondition1;
                    ShowCaption = false;
                    Editable = EditOption;

                    field("Payment Reference No."; Rec."Payment Reference No.")
                    {
                        ApplicationArea = All;
                    //Editable = false;
                    }
                }
                group(SRN)
                {
                    Visible = OnCondition;
                    ShowCaption = false;
                    Editable = EditOptionforB2CUser;

                    field("SADA Reference No."; Rec."SADAD Payment Reference No.")
                    {
                        ApplicationArea = All;
                    //Editable = true;
                    }
                }
                field("Cost Center (Station Code)"; Rec."Cost Center (Station Code)")
                {
                    //Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                field(Department; Rec.Department)
                {
                    //Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                field(Processed; Rec.Processed)
                {
                    // Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                field("Process Date time"; Rec."Process Date time")
                {
                    // Editable = false;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                }
                // field("Cash Customer"; Rec."Cash Customer")
                // {
                //     ApplicationArea = All;
                //     //Editable = EditOption;
                //     // Editable = false;
                // }//Commented_PG26122024_2024
                field("Customer Contact No."; Rec."Customer Contact No.")
                {
                    //ApplicationArea = All;
                    Editable = EditOption or EditOption2; //Added_ByPG_30122024_PG
                }
                field("MAWB (Master Airway Bill)"; Rec."MAWB (Master Airway Bill)")
                {
                    ApplicationArea = All;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                //  Editable = false;
                }
                field("Cashier Code(Cargo Agent Code)"; Rec."Cashier Code(Cargo Agent Code)")
                {
                    ApplicationArea = All;
                    Editable = EditOption; //Added_ByPG_30122024_PG
                //  Editable = false;
                }
                //GITL_PG_09122024++
                field("Total Pieces"; Rec."Total Pieces")
                {
                    ApplicationArea = All;
                    Editable = EditOptionforB2CUser; //Added_ByPG_30122024_PG
                }
                field("Consignee Name"; Rec."Consignee Name")
                {
                    ApplicationArea = All;
                    Editable = EditOptionforB2CUser; //Added_ByPG_30122024_PG
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Editable = EditOptionforB2CUser; //Added_ByPG_30122024_PG
                }
                field("Delivered Pieces"; Rec."Delivered Pieces")
                {
                    ApplicationArea = All;
                    Editable = EditOptionforB2CUser; //Added_ByPG_30122024_PG
                }
                //GITL_PG_09122024--
                //GITL_PG_12122024++
                field("Tax Invoice"; Rec."Tax Invoice")
                {
                    ApplicationArea = All;
                    Editable = EditOptionforB2CUser; //Added_ByPG_30122024_PG

                    trigger OnValidate()
                    begin
                        If Rec.Processed = true then Error('Transaction already processed you cannot make any changes');
                        CurrPage.Update;
                    end;
                }
                field("Customs Doc Ref Number"; Rec."Customs Doc Ref Number")
                {
                    Editable = EditOptionforB2CUser; //Added_ByPG_30122024_PG
                }
            //GITL_PG_12122024--
            }
            part(SalesInvoiceLine; "Sales Invoice Line Staging")
            {
                ApplicationArea = All;
                SubPageLink = "Sales Invoice No."=field("Sales Invoice No.");
            //  Editable = false;
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Create Sale Invoice")
            {
                ApplicationArea = All;
                Image = Process;

                trigger OnAction()
                var
                    SalesInvoiceProcess: Codeunit "Process Sales Invoices";
                begin
                    if SalesInvoiceProcess.SaleInvoiceProcess(Rec)then Message('Invoice %1 has been Created', Rec."Sales Invoice No.");
                end;
            }
            action("Process All Sale Invoice")
            {
                ApplicationArea = All;
                Image = Process;
                Visible = false;

                trigger OnAction()
                var
                    SalesInvoiceProcess: Codeunit "Process Sales Invoices";
                begin
                    SalesInvoiceProcess.Run();
                end;
            }
            action("Reset Document")
            {
                ApplicationArea = All;
                Image = Process;
                Visible = false;

                trigger OnAction()
                var
                    StagingHeader: Record "Sales Invoiec Header Staging";
                    StagingLine: Record "Sales Invoiec Line Staging";
                begin
                    if StagingHeader.Get(Rec."Entry No.")then begin
                        if StagingHeader.Processed then begin
                            StagingHeader.Processed:=false;
                            StagingHeader.Modify();
                            StagingLine.Reset();
                            StagingLine.SetRange("Sales Invoice No.", StagingHeader."Sales Invoice No.");
                            if StagingLine.FindSet()then repeat StagingLine.Processed:=false;
                                    StagingLine.Modify();
                                until StagingLine.Next() = 0;
                        end;
                    end;
                end;
            }
        }
        area(Reporting)
        {
            action("Inbound Log Entry")
            {
                ApplicationArea = All;
                Image = ListPage;
                RunObject = page "Inbound Log Entry";
                RunPageLink = "Invoice No."=field("Sales Invoice No.");
            }
            action("Posted Sales Invoice")
            {
                ApplicationArea = All;
                Image = History;
                RunObject = page "Posted Sales Invoice";
                RunPageLink = "Invoice No. (Cosys)"=field("Sales Invoice No.");
            }
        }
    }
    //GITL_PG_25102024++
    trigger OnOpenPage()
    begin
        EditOptionforB2CUser:=true;
        RecUserSetup.SetRange(RecUserSetup."User ID", UserId);
        If RecUserSetup.FindFirst()then If RecUserSetup."Allow Staging Modification" = true then EditOption:=true
            else
                EditOption:=false;
        // CurrPage.Editable := true else//Commented_PG_30122024
        // CurrPage.Editable := false;//Commented_PG_30122024
        If Rec."Payment Mode" = 'SADAD' then begin
            //EditOptionforB2CUser := true;//Addedby_PG_30122024
            OnCondition:=true;
            OnCondition1:=false;
        end
        else
        begin
            OnCondition:=false;
            OnCondition1:=true;
        end;
    // CustomerCodeMapping.RESET;
    // CustomerCodeMapping.SETRANGE("User Id", UserId);
    // IF CustomerCodeMapping.FindSet() then
    //     Rec.SETFILTER(Rec."Cost Center (Station Code)", CustomerCodeMapping."Cosys Plus Customer Code");
    end;
    trigger OnAfterGetCurrRecord()
    begin
        If Rec."Tax Invoice" = false then BEGIN
            //   EditOption := True;
            EditOption2:=TRUE;
        // CurrPage.Update();
        // If Rec."Consignee Name" = '' then
        //     MESSAGE('Kindly provide input in Consignee Name');
        END;
        If Rec."Tax Invoice" = true then BEGIN
            //   EditOption := True;
            EditOption2:=FALSE;
        //CurrPage.Update();
        end;
    end;
    //GITL_PG_25102024--
    var myInt: Integer;
    OnCondition: Boolean;
    OnCondition1: Boolean;
    User: Record User;
    CustomerCodeMapping: record "Customer Code Mapping Master";
    RecUserSetup: Record "User Setup";
    EditOption: Boolean;
    EditOptionforB2CUser: Boolean; //PG_30122024_PG
    EditOption2: Boolean; //PG_30122024_PG
}
