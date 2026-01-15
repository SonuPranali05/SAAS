pageextension 99906 SalesInvoice_Extn extends "Sales Invoice"
{
    layout
    {
        addafter(Status)
        {
            field(billingreferenceno; Rec.billingreferenceno)
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Invoice Note"; Rec."Invoice Note")
            {
                ApplicationArea = All;
            }
            field("Invoice Type"; Rec."Invoice Type")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            var
                Cust: Record Customer;
            begin
                If Rec."Sell-to Customer No." <> '' THEN BEGIN
                    Cust.RESET;
                    IF Cust.GET(Rec."Sell-to Customer No.")THEN IF Cust."Country/Region Code" = '' THEN Error('Country/Region Code is blank on customer card. Please update.');
                    Cust.Reset;
                    IF Cust.GET(rec."Sell-to Customer No.")THEN IF Cust."Customer Type" = Cust."Customer Type"::" " then Error('Customer type can not be blank on customer card.')
                        else
                        BEGIN
                            if Cust."Customer Type" = Cust."Customer Type"::B2B then Rec."Invoice Type":=Rec."Invoice Type"::B2B;
                            if Cust."Customer Type" = Cust."Customer Type"::B2C then Rec."Invoice Type":=Rec."Invoice Type"::B2C;
                            if Cust."Customer Type" = Cust."Customer Type"::" " then Rec."Invoice Type":=Rec."Invoice Type"::" ";
                            Rec.Modify;
                        end;
                END;
            end;
        }
    }
    actions
    {
        addafter("&Invoice")
        {
            group(ZATCA)
            {
                Action("Proforma Invoice")
                {
                    ApplicationArea = ALL;
                    Image = Report;

                    trigger OnAction()
                    var
                        ZATCASalesInvoice: Record "Sales Header";
                    begin
                        ZATCASalesInvoice.RESET;
                        ZATCASalesInvoice.SETRANGE("No.", Rec."No.");
                        REPORT.RUNMODAL(REPORT::"Sales Invoice_GITL", TRUE, TRUE, ZATCASalesInvoice);
                    end;
                }
            }
        }
        addafter(Category_New)
        {
            actionref(PI; "Proforma Invoice")
            {
            }
        }
    }
}
