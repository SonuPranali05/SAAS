report 50109 "Trail Balance Report"
{
    RDLCLayout = 'src\layouts\TrailBalance.rdl';
    Caption = 'Trial Balance Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    //   DataAccessIntent = ReadOnly;
    dataset
    {
        dataitem(GLAccount; "G/L Account")
        {
            RequestFilterFields = "No.", "Account Type", "Global Dimension 1 Filter", "Global Dimension 2 Filter";

            column(AccountType; AccountType)
            {
            }
            column(Account_Type; "Account Type")
            {
            }
            column(AccountNo; "No.")
            {
            }
            column(AccountCode; Name)
            {
            }
            column(ArabicName; "Search Name")
            {
            }
            column(OpeningBalanceCredit; OpeningBalanceCredit)
            {
            }
            column(OpeningBalanceDebit; OpeningBalanceDebit)
            {
            }
            column(OpenBalCredit; OpenBalCredit)
            {
            }
            column(OpenBalDebit; OpenBalDebit)
            {
            }
            column(PYOpeningBalanceCredit; PYOpeningBalanceCredit)
            {
            }
            column(PYOpeningBalanceDebit; PYOpeningBalanceDebit)
            {
            }
            column(NetChargeCredit; NetChargeCredit)
            {
            }
            column(NetChargeDebit; NetChargeDebit)
            {
            }
            column(PYNetChargeCredit; PYNetChargeCredit)
            {
            }
            column(PYNetChargeDebit; PYNetChargeDebit)
            {
            }
            column(CloseBalanceCredit; CloseBalanceCredit)
            {
            }
            column(CloseBalanceDebit; CloseBalanceDebit)
            {
            }
            column(PYCloseBalanceCredit; PYCloseBalanceCredit)
            {
            }
            column(PYCloseBalanceDebit; PYCloseBalanceDebit)
            {
            }
            column(StartDate; StartDate)
            {
            }
            column(EndDate; EndDate)
            {
            }
            column(CompanyLogo; RecCompanyInformation.Picture)
            {
            }
            column(GLFilter; GLFilter)
            {
            }
            column(DatefilterText; DatefilterText)
            {
            }
            trigger OnAfterGetRecord()
            var
                RecGLEntry: Record "G/L Entry";
                RecGLAccoun: Record "G/L Account";
            begin
                Clear(OpeningBalanceCredit);
                Clear(OpeningBalanceDebit);
                Clear(NetChargeCredit);
                Clear(NetChargeDebit);
                Clear(CloseBalanceCredit);
                Clear(CloseBalanceDebit);
                Clear(PYOpeningBalanceCredit);
                Clear(PYOpeningBalanceDebit);
                Clear(PYNetChargeCredit);
                Clear(PYNetChargeDebit);
                Clear(PYCloseBalanceCredit);
                Clear(PYCloseBalanceDebit);
                clear(TotalBalance);
                Clear(OpenBalDebit);
                Clear(OpenBalCredit);
                If EndDate = 0D then EndDate:=StartDate;
                AccountType:=Format(GLAccount."Account Type");
                RecGLEntry.Reset();
                RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                //RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                //  RecGLEntry.SetRange("Prior-Year Entry", false);
                RecGLEntry.SetFilter("Posting Date", '<%1', StartDate);
                If RecGLEntry.FindSet()then begin
                    repeat OpeningBalanceCredit:=OpeningBalanceCredit + RecGLEntry."Credit Amount";
                        OpeningBalanceDebit:=OpeningBalanceDebit + RecGLEntry."Debit Amount";
                    until RecGLEntry.Next() = 0;
                    TotalBalance:=OpeningBalanceDebit - OpeningBalanceCredit;
                    If TotalBalance >= 0 then OpenBalDebit:=TotalBalance
                    else
                        OpenBalCredit:=ABS(TotalBalance);
                //////////////////////////////////////////////////////////////////////////////////////
                end;
                /*
                Clear(TotalBalance);
                RecGLEntry.Reset();
                RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                //RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                //  RecGLEntry.SetRange("Prior-Year Entry", false);
                RecGLEntry.SetFilter("Posting Date", '%1..%2', StartDate, EndDate);
                If RecGLEntry.FindSet() then begin
                    repeat
                        TotalBalance := TotalBalance + RecGLEntry.Amount;
                    // NetChargeCredit := NetChargeCredit + RecGLEntry."Credit Amount";
                    // NetChargeDebit := NetChargeDebit + RecGLEntry."Debit Amount";
                    until RecGLEntry.Next() = 0;
                    If (TotalBalance >= 0) then
                        NetChargeDebit := TotalBalance
                    else
                        NetChargeCredit := ABS(TotalBalance);

                end;

                
                */
                Clear(TotalBalance);
                RecGLEntry.Reset();
                RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                //RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                //  RecGLEntry.SetRange("Prior-Year Entry", false);
                RecGLEntry.SetFilter("Posting Date", '%1..%2', StartDate, EndDate);
                If RecGLEntry.FindSet()then begin
                    repeat // TotalBalance := TotalBalance + RecGLEntry.Amount;
                        NetChargeCredit:=NetChargeCredit + RecGLEntry."Credit Amount";
                        NetChargeDebit:=NetChargeDebit + RecGLEntry."Debit Amount";
                    until RecGLEntry.Next() = 0;
                    NetChargeCredit:=ABS(NetChargeCredit);
                // If (TotalBalance >= 0) then
                //     NetChargeDebit := TotalBalance
                // else
                //     NetChargeCredit := ABS(TotalBalance);
                end;
                /////////////////////////////////////
                Clear(TotalBalance);
                RecGLEntry.Reset();
                RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                //RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                // RecGLEntry.SetRange("Prior-Year Entry", false);
                RecGLEntry.SetFilter("Posting Date", '<=%1', EndDate);
                If RecGLEntry.FindSet()then begin
                    repeat TotalBalance:=TotalBalance + RecGLEntry.Amount;
                    // CloseBalanceCredit := CloseBalanceCredit + RecGLEntry."Credit Amount";
                    // CloseBalanceDebit := CloseBalanceDebit + RecGLEntry."Debit Amount";
                    until RecGLEntry.Next() = 0;
                    If(TotalBalance >= 0)then CloseBalanceDebit:=TotalBalance
                    else
                        CloseBalanceCredit:=ABS(TotalBalance);
                end;
                //////////////////////////////////////////
                // If not ((StartDate = 0D) and (EndDate = 0D)) then begin
                SD:=DATE2DMY(StartDate, 1);
                SM:=DATE2DMY(StartDate, 2);
                SY:=DATE2DMY(StartDate, 3);
                PreviousStartYear:=SY - 1;
                TestDate:=DMY2Date(01, 01, PreviousStartYear);
                //  
                if not(TypeHelper.IsLeapYear(TestDate))then begin
                    if(SM = 02) and (SD = 29)then PreviousYearStartDate:=DMY2Date(28, SM, PreviousStartYear)
                    else
                        PreviousYearStartDate:=DMY2Date(SD, SM, PreviousStartYear);
                end
                else
                    PreviousYearStartDate:=DMY2Date(SD, SM, PreviousStartYear);
                ED:=DATE2DMY(EndDate, 1);
                EM:=DATE2DMY(EndDate, 2);
                EY:=DATE2DMY(EndDate, 3);
                PreviousEndYear:=EY - 1;
                TestDate2:=DMY2Date(01, 01, PreviousEndYear);
                if not(TypeHelper.IsLeapYear(TestDate2))then begin
                    if(EM = 02) and (ED = 29)then PreviousYearEndDate:=DMY2Date(28, EM, PreviousEndYear)
                    else
                        PreviousYearEndDate:=DMY2Date(ED, EM, PreviousEndYear);
                end
                else
                    PreviousYearEndDate:=DMY2Date(ED, EM, PreviousEndYear);
                //end;
                Clear(TotalBalance);
                RecGLEntry.Reset();
                RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                //RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                // RecGLEntry.SetRange("Prior-Year Entry", false);
                RecGLEntry.SetFilter("Posting Date", '<%1', PreviousYearStartDate);
                If RecGLEntry.FindSet()then begin
                    repeat TotalBalance:=TotalBalance + RecGLEntry.Amount;
                    until RecGLEntry.Next() = 0;
                    If(TotalBalance >= 0)then PYOpeningBalanceDebit:=TotalBalance
                    else
                        PYOpeningBalanceCredit:=ABS(TotalBalance);
                end;
                //////////////////////////////////////////////
                /*
                 Clear(TotalBalance);
                 RecGLEntry.Reset();
                 RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                 //  RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                 //   RecGLEntry.SetRange("Prior-Year Entry", false);
                 RecGLEntry.SetFilter("Posting Date", '%1..%2', PreviousYearStartDate, PreviousYearEndDate);
                 If RecGLEntry.FindSet() then begin
                     repeat
                         TotalBalance := TotalBalance + RecGLEntry.Amount;

                     until RecGLEntry.Next() = 0;
                     If (TotalBalance >= 0) then
                         PYNetChargeDebit := TotalBalance
                     else
                         PYNetChargeCredit := ABS(TotalBalance);

                 end;
                 */
                Clear(TotalBalance);
                RecGLEntry.Reset();
                RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                //  RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                //   RecGLEntry.SetRange("Prior-Year Entry", false);
                RecGLEntry.SetFilter("Posting Date", '%1..%2', PreviousYearStartDate, PreviousYearEndDate);
                If RecGLEntry.FindSet()then begin
                    repeat // TotalBalance := TotalBalance + RecGLEntry.Amount;
                        PYNetChargeDebit:=PYNetChargeDebit + RecGLEntry."Debit Amount";
                        PYNetChargeCredit:=PYNetChargeCredit + RecGLEntry."Credit Amount";
                    until RecGLEntry.Next() = 0;
                    PYNetChargeCredit:=ABS(PYNetChargeCredit);
                // If (TotalBalance >= 0) then
                //     PYNetChargeDebit := TotalBalance
                // else
                //     PYNetChargeCredit := ABS(TotalBalance);
                end;
                ///////////////////////////////////////////////////////////////////
                Clear(TotalBalance);
                RecGLEntry.Reset();
                RecGLEntry.SetRange(RecGLEntry."G/L Account No.", GLAccount."No.");
                // RecGLEntry.SetFilter(Description, '<>%1', 'Close Income Statement');
                //  RecGLEntry.SetRange("Prior-Year Entry", false);
                RecGLEntry.SetFilter("Posting Date", '<=%1', PreviousYearEndDate);
                If RecGLEntry.FindSet()then begin
                    repeat TotalBalance:=TotalBalance + RecGLEntry.Amount;
                    until RecGLEntry.Next() = 0;
                    If(TotalBalance >= 0)then PYCloseBalanceDebit:=TotalBalance
                    else
                        PYCloseBalanceCredit:=ABS(TotalBalance);
                end;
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
                    // field(Filterdate; Filterdate)
                    // {
                    //     ApplicationArea = All;
                    //     Caption = 'Request Filter';
                    //     ShowMandatory = true;
                    // }
                    field(StartDate; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date';
                        ShowMandatory = true;
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';
                    // ShowMandatory = true;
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
    trigger OnPreReport()
    begin
        GLFilter:=GLAccount.GetFilters();
        If EndDate = 0D then DatefilterText:=Format(StartDate)
        else
            DatefilterText:=Format(StartDate) + '..' + Format(EndDate);
    end;
    var TestDate: Date;
    TestDate2: Date;
    TypeHelper: Codeunit "Type Helper";
    TypeHelper1: Codeunit "Type Helper";
    AccountType: Text;
    DatefilterText: Text;
    TotalBalance: Decimal;
    OpenBalCredit: Decimal;
    OpenBalDebit: Decimal;
    StartDate: Date;
    EndDate: Date;
    SD: Integer;
    SM: Integer;
    SY: Integer;
    PreviousStartYear: Integer;
    PreviousYearStartDate: Date;
    PreviousYearEndDate: Date;
    ED: Integer;
    EM: Integer;
    EY: Integer;
    FilterofDate: Text;
    PreviousEndYear: Integer;
    OpeningBalanceCredit: Decimal;
    OpeningBalanceDebit: Decimal;
    PYOpeningBalanceCredit: Decimal;
    PYOpeningBalanceDebit: Decimal;
    NetChargeCredit: Decimal;
    NetChargeDebit: Decimal;
    PYNetChargeCredit: Decimal;
    PYNetChargeDebit: Decimal;
    CloseBalanceCredit: Decimal;
    CloseBalanceDebit: Decimal;
    PYCloseBalanceCredit: Decimal;
    PYCloseBalanceDebit: Decimal;
    RecCompanyInformation: record "Company Information";
    GLFilter: Text;
}
