codeunit 99904 XMLValidation
{
    [EventSubscriber(ObjectType::Page, Page::"Sales Invoice", 'OnBeforeActionEvent', 'Post', false, false)]
    local procedure PosttestField(var Rec: Record "Sales Header")
    VAR
        VATPostingSetup: Record "VAT Posting Setup";
        SalesInvoiceLine: Record "Sales Line";
        Country: Record "Country/Region";
    begin
        RecCompanyInformation.Get;
        Customer.Reset();
        Customer.SetRange("No.", Rec."Sell-to Customer No.");
        if Customer.FindFirst() then
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                RecCompanyInformation.TestField("Building No");
                RecCompanyInformation.TestField(Address);
                RecCompanyInformation.TestField(City);
                RecCompanyInformation.TestField("Post Code");
                RecCompanyInformation.TestField("District Name");
                RecCompanyInformation.TestField(Name);
                RecCompanyInformation.TestField("VAT Registration No.");
                RecCompanyInformation.TestField("Country/Region Code");
                rec.TestField(Rec."Invoice Type");
            end;
        If Rec."Invoice Type" = Rec."Invoice Type"::B2B THEN BEGIN
            // Rec.TestField("Bill-to Country/Region Code");
            // Rec.TestField("Bill-to Address");
            // Rec.TestField("Bill-to Address 2");
            // Rec.TestField("Bill-to City");
            // Rec.TestField("Bill-to Post Code");
        END;
        Customer.Reset();
        Customer.SetRange("No.", Rec."Sell-to Customer No.");
        if Customer.FindFirst() then begin
            Customer.TestField("Customer Type");
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                IF Country.GET(Customer."Country/Region Code") THEN;
                Customer.TestField(District);
                if (Country."ISO Code" = 'SA') AND (Customer."Buyer ID" = '') AND (Rec."Invoice Type" = Rec."Invoice Type"::B2B) then Customer.TestField("VAT Registration No.");
                // if Country."ISO Code" <> 'SA' THEN
                //     Customer.TestField(Customer."Buyer ID");//25_12_2024
                Customer.TestField(City);
                if strlen(Customer."Post Code") <> 5 then error('Post Code %1 defined in the Customer No %2 must have 5 digit', Customer."Post Code", Customer."No.");
                Customer.TestField(Address);
                ////Customer.TestField("Address 2");
                Customer.TestField("House/Apartment No.");
            end
            else
                Country.GET(Customer."Country/Region Code");
        end;
        SalesInvoiceLine.RESET;
        SalesInvoiceLine.SETRANGE(SalesInvoiceLine."Document Type", Rec."Document Type"::Invoice);
        SalesInvoiceLine.SETRANGE("Document No.", Rec."No.");
        SalesInvoiceLine.SETFILTER(Type, '<>%1', SalesInvoiceLine.Type::" ");
        IF SalesInvoiceLine.FINDFIRST THEN BEGIN
            VATPostingSetup.RESET;
            VATPostingSetup.SETRANGE("VAT Bus. Posting Group", SalesInvoiceLine."VAT Bus. Posting Group");
            VATPostingSetup.SETRANGE("VAT Prod. Posting Group", SalesInvoiceLine."VAT Prod. Posting Group");
            IF VATPostingSetup.FINDFIRST THEN begin
                if VATPostingSetup."Tax Category" = 'E' then BEGIN
                    VATpostingSetup.TESTFIELD("VAT Clause Code");
                END;
            end;
        END;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Credit Memo", 'OnBeforeActionEvent', 'Post', false, false)]
    local procedure PosttestField1(var Rec: Record "Sales Header")
    var
        Country: Record "Country/Region";
    begin
        RecCompanyInformation.Get;
        RecCompanyInformation.TestField("Building No");
        RecCompanyInformation.TestField(Address);
        RecCompanyInformation.TestField(City);
        RecCompanyInformation.TestField("Post Code");
        RecCompanyInformation.TestField("District Name");
        RecCompanyInformation.TestField(Name);
        //RecCompanyInformation.TestField("VAT Registration No.");
        //RecCompanyInformation.TestField("Country/Region Code");
        //Rec.TestField("Reason Code");
        // Rec.TestField("Applies-to Doc. No.");
        //Rec.TestField("Bill-to Country/Region Code");
        //Rec.TestField("Bill-to Address");
        //Rec.TestField("Bill-to Address 2");
        //Rec.TestField("Bill-to City");
        //Rec.TestField("Bill-to Post Code");
        //Rec.TestField("Invoice Type");
        Customer.Reset();
        Customer.SetRange("No.", Rec."Sell-to Customer No.");
        if Customer.FindFirst() then begin
            IF Rec."Invoice Type" = Rec."Invoice Type"::B2B THEN BEGIN
                if Customer."Buyer ID" = '' then Customer.TestField("VAT Registration No.");
                Customer.TestField(District);
                IF Country.GET(Customer."Country/Region Code") THEN;
                // // if Country."ISO Code" <> 'SA' THEN
                // //     Customer.TestField(Customer."Buyer ID");
                Customer.TestField(City);
                Customer.TestField(Address);
                /// Customer.TestField("Address 2");
                Customer.TestField("House/Apartment No.");
            END;
        end;
    end;

    [EventSubscriber(ObjectType::codeunit, 442, 'OnBeforeSalesInvHeaderInsert', '', false, false)]
    local procedure SalesPostPrepayments_OnBeforeSalesInvHeaderInsert(var SalesInvHeader: Record "Sales Invoice Header")
    begin
        //        SalesInvHeader."Unique Invoice ID" := CreateGuid();
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnAfterValidateEvent', 'Amount', false, false)]
    local procedure SalesLine_OnAfterValidateEvent_Amount(var Rec: Record "Sales Line"; var xRec: Record "Sales Line")
    var
        Err: Label 'Modification not allowed.';
    begin
        IF rec."Document Type" = rec."Document Type"::"Credit Memo" then begin
            IF xRec.Amount <> 0 then if rec.Amount > xRec.Amount Then Error(Err);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnAfterValidateEvent', 'Unit Price', false, false)]
    local procedure SalesLine_OnAfterValidateEvent_UnitPrice(var Rec: Record "Sales Line"; var xRec: Record "Sales Line")
    var
        Err: Label 'Modification not allowed.';
        Err1: Label 'Select Applies-to Doc. No.';
        SalesHead: Record "Sales Header";
    begin
        IF rec."Document Type" = rec."Document Type"::"Credit Memo" then begin
            IF xRec."Unit Price" <> 0 then if rec."Unit Price" > xRec."Unit Price" Then Error(Err);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure SalesLine_OnAfterValidateEvent_Quantity(var Rec: Record "Sales Line"; var xRec: Record "Sales Line")
    var
        Err: Label 'Modification not allowed.';
        Err1: Label 'Select Applies-to Doc. No.';
        SalesHead: Record "Sales Header";
    begin
        IF rec."Document Type" = rec."Document Type"::"Credit Memo" then begin
            IF xRec.Quantity <> 0 then if rec.Quantity > xRec.Quantity Then Error(Err);
        end;
    end;

    var
        RecCompanyInformation: Record "Company Information";
        Customer: Record Customer;
        RecCustLedgEntry: Record "Cust. Ledger Entry";
        salesLine: Record "Sales Line";
}
