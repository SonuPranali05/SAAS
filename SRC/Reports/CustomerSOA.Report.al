report 50108 CustomerSOA
{
    DefaultLayout = RDLC;
    RDLCLayout = 'src\layouts\CustomerSOA.rdl';
    ApplicationArea = All;
    Caption = 'Customer SOA';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(CLEP; "Cust. Ledger Entry")
        {
            column(CompanyLogo; RecCompanyInformation.Picture)
            {
            }
            column(AccountNo; CustomerNo)
            {
            }
            column(CommercialRegNo; RecCustomerInformation."Registration Number")
            {
            }
            column(VATRegNo; RecCustomerInformation."VAT Registration No.")
            {
            }
            column(ContactName; RecCustomerInformation.Contact)
            {
            }
            column(ContactNo; RecCustomerInformation."Phone No.")
            {
            }
            column(CurrentDate; Today)
            {
            }
            column(AccountCode; CustomerNo)
            {
            }
            column(AccountName; "Customer Name")
            {
            }
            column(Date; "Posting Date")
            {
            }
            column(InvoiceHash; "Document No.")
            {
            }
            column(Description; Description)
            {
            }
            column(Debit; "Debit Amount")
            {
            }
            column(Credit; "Credit Amount")
            {
            }
            column(Remaining_Amount; "Remaining Amount")
            {
            }
            column(StartDate; StartDate)
            {
            }
            column(EndDate; EndDate)
            {
            }
            column(BalanceRecord1; BalanceRecord1)
            {
            }
            column(BalanceRecordCLE2; BalanceRecordCLE2)
            {
            }
            column(BalanceAmount; BalanceAmount)
            {
            }
            column(Texttype; Texttype)
            {
            }
            column(TextTypeBA; TextTypeBA)
            {
            }
            trigger OnAfterGetRecord()
            var
            begin
                RecCustomerInformation.SetRange("No.", CustomerNo);
                If RecCustomerInformation.FindFirst()then;
                Count1:=Count1 + 1;
                If Count1 = 1 then begin
                    // DocDate := CLEP."Posting Date";
                    // BalanceRecord := 0;
                    RecCLE.Reset();
                    RecCLE.SetFilter(RecCLE."Posting Date", '<%1', startDate);
                    RecCLE.SetRange(RecCLE."Customer No.", CustomerNo);
                    If RecCLE.Findset then begin
                        repeat RecCLE.CalcFields(RecCLE.Amount);
                            BalanceRecord:=BalanceRecord + RecCLE.Amount;
                            BalanceRecordCLE1:=BalanceRecordCLE1 + RecCLE.Amount;
                            BalanceRecordCLE2:=BalanceRecordCLE2 + RecCLE.Amount;
                        until RecCLE.Next() = 0;
                    end;
                    If BalanceRecordCLE2 >= 0 then TextType:='DR'
                    else
                        TextType:='CR';
                    BalanceRecordCLE2:=ABS(BalanceRecordCLE2);
                end;
                /// To store Opening Balance--Pranali  
                 // RecCLE1.Reset();
                // RecCLE1.SetRange(RecCLE1."Customer No.", "Customer No.");
                // RecCLE1.Setrange(RecCLE1."Posting Date", startDate, EndDate);
                CLEP.CalcFields("Debit Amount");
                CLEP.CalcFields("Credit Amount");
                // Da := CLEP."Debit Amount";
                //Ca := CLEP."Credit Amount";
                //BalanceRecord1 := BalanceRecordCLE1 + Da - Ca;  ///BalanceRecord1 to Store the Final Total --Pranali
                // InitTextVariable;
                // FormatNoText(NumberText, BalanceRecord1, '');
                // CalcFields(CLEP.Amount);
                // CalcFields(CLEP."Remaining Amount");
                // Referance := Format("Document Type") + ' ' + "Document No." + ' ' + Format(Amount);
                // If (CLEP."Due Date") > (EndDate)
                // then
                //     DueAmount := CLEP."Remaining Amount" + DueAmount;
                BalanceAmount:=BalanceRecord + CLEP."Debit Amount" - CLEP."Credit Amount"; //Balance Amount --Pranali to store record wise value
                BalanceRecord:=BalanceAmount;
                If BalanceAmount >= 0 then TextTypeBA:='DR'
                else
                    TextTypeBA:='CR';
                BalanceAmount:=ABS(BalanceAmount);
            end;
            trigger OnPreDataItem()
            begin
                CLEP.SetRange("Posting Date", StartDate, EndDate);
                CLEP.SetRange("Customer No.", CustomerNo);
                CLEP.SetCurrentKey("Posting Date");
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Option)
                {
                    field(StartDate; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Date';
                        ShowMandatory = true;
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';
                        ShowMandatory = true;
                    }
                    field(CustomerNo; CustomerNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer No.';
                        TableRelation = Customer;
                        ShowMandatory = true;
                    }
                }
            }
        }
    }
    trigger OnInitReport()
    var
    begin
        RecCompanyInformation.SetAutoCalcFields(Picture);
        RecCompanyInformation.Get();
    end;
    var RecCompanyInformation: Record "Company Information";
    RecCustomerInformation: Record Customer;
    EndDate: Date;
    StartDate: Date;
    DocDate: Date;
    RecCLE1: Record "Cust. Ledger Entry";
    BalanceRecord: Decimal;
    RecCLE: Record "Cust. Ledger Entry";
    BalanceRecordCLE1: Decimal;
    BalanceRecordCLE2: Decimal;
    Da: Decimal;
    Ca: Decimal;
    BalanceRecord1: Decimal;
    CustomerNo: Code[20];
    BalanceAmount: Decimal;
    Count1: Integer;
    Texttype: Text;
    TextTypeBA: Text;
}
