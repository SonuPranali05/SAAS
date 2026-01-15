report 50001 "Trial Balance New"
{
    DefaultLayout = RDLC;
    RDLCLayout = './SRC/Report/RDL/TrialBalance.rdl';
    Caption = 'Trial Balance_SATS';
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;

    //PreviewMode = PrintLayout;
    dataset
    {
        dataitem(DataItem6710; "G/L Account")
        {
            CalcFields = "Credit Amount", "Debit Amount";
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Account Type", "Date Filter", "Global Dimension 1 Filter", "Global Dimension 2 Filter";

            column(ReportDateFrom; ReportDateFrom)
            {
            }
            column(ReportDateTo; ReportDateTo)
            {
            }
            column(STRSUBSTNO_Text000_PeriodText_; STRSUBSTNO(Text000, PeriodText))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO())
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CompInfo_Address_3;'')
            {
            }
            column(CompInfo_Picture; CompInfo.Picture)
            {
            }
            column(PeriodText; PeriodText)
            {
            }
            column(G_L_Account__TABLECAPTION__________GLFilter; TABLECAPTION + ': ' + GLFilter)
            {
            }
            column(GLFilter; GLFilter)
            {
            }
            column(G_L_Account_No_; "No.")
            {
            }
            column(Trial_BalanceCaption; Trial_BalanceCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Net_ChangeCaption; Net_ChangeCaptionLbl)
            {
            }
            column(BalanceCaption; BalanceCaptionLbl)
            {
            }
            column(G_L_Account___No__Caption; FIELDCAPTION("No."))
            {
            }
            column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaption; PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl)
            {
            }
            column(G_L_Account___Net_Change_Caption; G_L_Account___Net_Change_CaptionLbl)
            {
            }
            column(G_L_Account___Net_Change__Control22Caption; G_L_Account___Net_Change__Control22CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date_Caption; G_L_Account___Balance_at_Date_CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date__Control24Caption; G_L_Account___Balance_at_Date__Control24CaptionLbl)
            {
            }
            column(G_L_Account___Opening_Caption; G_L_Account___Opening_CaptionLbl)
            {
            }
            column(G_L_Account___Opening_Control7Caption; G_L_Account___Opening_Control7CaptionLbl)
            {
            }
            // added cols here from integer..
            column(GL_Account_Debit_Amount; "Debit Amount")
            {
            }
            column(GL_Account_Credit_Amount; "Credit Amount")
            {
            }
            column(GLAcc_Balance_at_Date; "Balance at Date")
            {
            }
            column(GLAcc_Balance_at_Date_Control7;-GLAcc."Balance at Date") //-GLAcc."Balance at Date"
            {
            }
            column(G_L_Account___Balance_at_Date_; "Balance at Date")
            {
            }
            column(G_L_Account___Balance_at_Date__Control24;-GLAcc."Balance at Date")
            {
            AutoFormatType = 1;
            } //till here
            column(BalATDate; BalATDate) //for Balance
            {
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = SORTING(Number)WHERE(Number=CONST(1));

                column(G_L_Account___No__; GLAcc."No.")
                {
                }
                column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__Name; PADSTR('', GLAcc.Indentation * 2) + GLAcc.Name)
                {
                }
                column(G_L_Account___Net_Change_; GLAcc."Net Change")
                {
                }
                column(G_L_Account___Net_Change__Control22;-GLAcc."Net Change")
                {
                AutoFormatType = 1;
                }
                /* column(G_L_Account___Balance_at_Date_; GLAcc."Balance at Date")
                 {
                 }
                 column(G_L_Account___Balance_at_Date__Control24; -GLAcc."Balance at Date")
                 {
                     AutoFormatType = 1;
                 }*/
                column(G_L_Account___Account_Type_; FORMAT(GLAcc."Account Type", 0, 2))
                {
                }
                column(No__of_Blank_Lines; GLAcc."No. of Blank Lines")
                {
                }
                /*column(GLAcc_Balance_at_Date; GLAcc."Balance at Date")
                {
                }
                column(GLAcc_Balance_at_Date_Control7; -GLAcc."Balance at Date")
                {
                }*/
                column(GTotalOpnDebit; GTotalOpnDebit)
                {
                }
                column(GTotalOpnCredit; GTotalOpnCredit)
                {
                }
                column(GTotalNetDebit; GTotalNetDebit)
                {
                }
                column(GTotalNetCredit; GTotalNetCredit)
                {
                }
                column(GTotalClosingDebit; GTotalClosingDebit)
                {
                }
                column(GTotalClosingCredit; GTotalClosingCredit)
                {
                }
                /*column(GL_Account_Debit_Amount; GLAcc."Debit Amount")
                {
                }
                column(GL_Account_Credit_Amount; GLAcc."Credit Amount")
                {
                } */
                column(TotalCredit; TotalCredit)
                {
                }
                column(TotalDebit; TotalDebit)
                {
                }
                column(TotalNetChange; TotalNetChange)
                {
                }
                /*column(BalATDate; BalATDate) //for Balance
                {
                }*/
                trigger OnAfterGetRecord()
                begin
                    IF ShowBal THEN BEGIN
                        IF(GLAcc."Balance at Date" = 0) AND (GLAcc."Net Change" = 0) AND (GLAcc."Balance at Date" = 0)THEN CurrReport.SKIP;
                    END;
                end;
            }
            trigger OnAfterGetRecord()
            begin
                CALCFIELDS("Net Change", "Balance at Date", "Credit Amount", "Debit Amount");
                Clear(BalATDate);
                GLAcc.RESET;
                GLAcc.SETRANGE("No.", "No.");
                GLAcc.SETFILTER("Date Filter", '%1..%2', 0D, GETRANGEMIN("Date Filter") - 1);
                IF GLAcc.FINDFIRST THEN begin
                    GLAcc.CALCFIELDS("Balance at Date");
                    BalATDate:=GLAcc."Balance at Date";
                end;
                IF "Account Type" = "Account Type"::Posting THEN BEGIN
                    //opn Total
                    IF "Balance at Date" > 0 THEN GTotalOpnDebit+=ABS("Balance at Date")
                    ELSE
                        GTotalOpnCredit+=ABS("Balance at Date");
                    //Net Change Total
                    IF "Net Change" > 0 THEN GTotalNetDebit+=ABS("Net Change")
                    ELSE
                        GTotalNetCredit+=ABS("Net Change");
                    TotalCredit+=ABS("Credit Amount");
                    TotalDebit+="Debit Amount";
                    TotalNetChange+="Net Change";
                    //Closing total
                    IF "Balance at Date" > 0 THEN GTotalClosingDebit+=ABS("Balance at Date")
                    ELSE
                        GTotalClosingCredit+=ABS("Balance at Date");
                END;
                IF PrintToExcel THEN MakeExcelDataBody;
                GLAcc.SETRANGE("No.", "No.");
                if GLAcc.FindFirst()then begin
                    ReportDateFrom:=GETRANGEMIN("Date Filter") - 1;
                    ReportDateTo:=GetRangeMax("Date Filter");
                end;
            end;
            trigger OnPostDataItem()
            begin
                //>> GITL_SKB 250218
                IF PrintToExcel THEN BEGIN
                    ExcelBuf.NewRow;
                    ExcelBuf.AddColumn('Total', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(GTotalOpnDebit, FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(GTotalOpnCredit, FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(TotalDebit, FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(TotalCredit, FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(TotalDebit - TotalCredit, FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    //>> GITL_SKB 260418: Commented old code & added new one.
                    //ExcelBuf.AddColumn(GTotalClosingDebit,FALSE,'',TRUE,FALSE,TRUE,'#,##0.00',ExcelBuf."Cell Type"::Number);
                    //ExcelBuf.AddColumn(GTotalClosingCredit,FALSE,'',TRUE,FALSE,TRUE,'#,##0.00',ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(GTotalOpnDebit + TotalDebit, FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(GTotalOpnCredit + TotalCredit, FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn((GTotalOpnDebit + TotalDebit) - (GTotalOpnCredit + TotalCredit), FALSE, '', TRUE, FALSE, TRUE, '#,##0.00', ExcelBuf."Cell Type"::Number);
                //<< GITL_SKB 260418: Commented old code & added new one.
                END;
            //<< GITL_SKB 250218
            end;
            trigger OnPreDataItem()
            begin
                CompInfo.GET;
                CompInfo.CALCFIELDS(Picture);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(PrintToExcel; PrintToExcel)
                    {
                        Caption = 'Print to Excel';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Show Only Having Balances"; ShowBal)
                    {
                        ApplicationArea = Basic, Suite;
                    }
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
    }
    trigger OnPostReport()
    begin
        IF PrintToExcel THEN CreateExcelbook;
    end;
    trigger OnPreReport()
    begin
        if GLAcc.Get()then;
        GLFilter:=GLAcc.GETFILTERS;
        PeriodText:=GLAcc.GETFILTER("Date Filter");
        IF PrintToExcel THEN MakeExcelInfo;
    end;
    var r: report "Trial Balance";
    Text000: Label 'Period: %1';
    ExcelBuf: Record "Excel Buffer" temporary;
    GLFilter: Text[250];
    PeriodText: Text[30];
    PrintToExcel: Boolean;
    Text001: Label 'Trial Balance';
    Text002: Label 'Data';
    Text003: Label 'Debit';
    Text004: Label 'Credit';
    Text005: Label 'Company Name';
    Text006: Label 'Report No.';
    Text007: Label 'Report Name';
    Text008: Label 'User ID';
    Text009: Label 'Date';
    Text010: Label 'G/L Filter';
    Text011: Label 'Period Filter';
    Trial_BalanceCaptionLbl: Label 'Trial Balance';
    CurrReport_PAGENOCaptionLbl: Label 'Page';
    Net_ChangeCaptionLbl: Label 'Net Change';
    BalanceCaptionLbl: Label 'Balance';
    PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl: Label 'Name';
    G_L_Account___Net_Change_CaptionLbl: Label 'Debit';
    G_L_Account___Net_Change__Control22CaptionLbl: Label 'Credit';
    G_L_Account___Balance_at_Date_CaptionLbl: Label 'Debit';
    G_L_Account___Balance_at_Date__Control24CaptionLbl: Label 'Credit';
    GLAcc: Record "G/L Account";
    G_L_Account___Opening_CaptionLbl: Label 'Debit';
    G_L_Account___Opening_Control7CaptionLbl: Label 'Credit';
    CompInfo: Record "Company Information";
    ShowBal: Boolean;
    GTotalOpnDebit: Decimal;
    GTotalOpnCredit: Decimal;
    GTotalNetDebit: Decimal;
    GTotalNetCredit: Decimal;
    GTotalClosingDebit: Decimal;
    GTotalClosingCredit: Decimal;
    TotalCredit: Decimal;
    TotalDebit: Decimal;
    TotalNetChange: Decimal;
    ServerFileName: Text;
    Text50000: Label 'Net Closing';
    BalanceDebit: Decimal;
    BalanceCredit: Decimal;
    ReportDateFrom: date;
    ReportDateTo: Date;
    BalATDate: Decimal;
    //[Scope('Internal')]
    procedure MakeExcelInfo()
    begin
        ExcelBuf.SetUseInfoSheet;
        //ExcelBuf.AddInfoColumn(FORMAT(Text005),FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(FORMAT(Text005), FALSE, TRUE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(COMPANYNAME, FALSE, FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddInfoColumn(FORMAT(Text007), FALSE, TRUE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(FORMAT(Text001), FALSE, FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddInfoColumn(FORMAT(Text006), FALSE, TRUE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(REPORT::"Trial Balance New", FALSE, FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.NewRow;
        ExcelBuf.AddInfoColumn(FORMAT(Text008), FALSE, TRUE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(USERID, FALSE, FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddInfoColumn(FORMAT(Text009), FALSE, TRUE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(TODAY, FALSE, FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Date);
        ExcelBuf.NewRow;
        ExcelBuf.AddInfoColumn(FORMAT(Text010), FALSE, TRUE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(GLAcc.GETFILTER("No."), FALSE, FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddInfoColumn(FORMAT(Text011), FALSE, TRUE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddInfoColumn(GLAcc.GETFILTER("Date Filter"), FALSE, FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.ClearNewRow;
        MakeExcelDataHeader;
    end;
    local procedure MakeExcelDataHeader()
    begin
        ExcelBuf.AddColumn(GLAcc.FIELDCAPTION("No."), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(GLAcc.FIELDCAPTION(Name), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FORMAT('Opening' + ' - ' + Text003), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FORMAT('Opening' + ' - ' + Text004), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FORMAT(GLAcc.FIELDCAPTION("Net Change") + ' - ' + Text003), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FORMAT(GLAcc.FIELDCAPTION("Net Change") + ' - ' + Text004), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        //added>
        ExcelBuf.AddColumn(FORMAT(GLAcc.FIELDCAPTION("Net Change")), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        //added<
        //ExcelBuf.AddColumn(
        //  FORMAT("G/L Account".FIELDCAPTION("Balance at Date") + ' - ' + Text003),FALSE,'',TRUE,FALSE,TRUE,'',
        //  ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FORMAT('Closing Balance at Date' + ' - ' + Text003), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FORMAT('Closing Balance at Date' + ' - ' + Text004), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(
        //  FORMAT("G/L Account".FIELDCAPTION("Balance at Date") + ' - ' + Text004),FALSE,'',TRUE,FALSE,TRUE,'',
        // ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FORMAT(Text50000), FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text); //GITL_SKB 260418
    end;
    //[Scope('Internal')]
    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin
        IF ShowBal THEN BEGIN
            IF(GLAcc."Balance at Date" = 0) AND (GLAcc."Net Change" = 0) AND (GLAcc."Balance at Date" = 0)THEN CurrReport.SKIP;
        END;
        BlankFiller:=PADSTR(' ', MAXSTRLEN(BlankFiller), ' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn(GLAcc."No.", FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        IF GLAcc.Indentation = 0 THEN ExcelBuf.AddColumn(GLAcc.Name, FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text)
        ELSE
            ExcelBuf.AddColumn(COPYSTR(BlankFiller, 1, 2 * GLAcc.Indentation) + GLAcc.Name, FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        CASE TRUE OF //opening
        GLAcc."Balance at Date" = 0: BEGIN
            ExcelBuf.AddColumn('', FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
            ExcelBuf.AddColumn('', FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        END;
        GLAcc."Balance at Date" > 0: BEGIN
            ExcelBuf.AddColumn(GLAcc."Balance at Date", FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
            ExcelBuf.AddColumn('', FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        END;
        GLAcc."Balance at Date" < 0: BEGIN
            ExcelBuf.AddColumn('', FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
            ExcelBuf.AddColumn(-GLAcc."Balance at Date", FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
        END;
        END;
        //opening
        ExcelBuf.AddColumn(GLAcc."Debit Amount", FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
        //ExcelBuf.AddColumn(
        //  "G/L Account"."Debit Amount",FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
        // ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ABS(GLAcc."Credit Amount"), FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
        //ExcelBuf.AddColumn(
        // ABS("G/L Account"."Credit Amount"),FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
        // ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(GLAcc."Net Change", FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
        //ExcelBuf.AddColumn(
        //"G/L Account"."Net Change",FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
        //ExcelBuf."Cell Type"::Text);
        /*
        CASE TRUE OF
          "G/L Account"."Net Change" = 0:
            BEGIN
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
            END;
          "G/L Account"."Net Change" > 0:
            BEGIN
              ExcelBuf.AddColumn(
                "G/L Account"."Net Change",FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,
                FALSE,FALSE,'#,##0.00',ExcelBuf."Cell Type"::Number);
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
            END;
          "G/L Account"."Net Change" < 0:
            BEGIN
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
              ExcelBuf.AddColumn(
                -"G/L Account"."Net Change",FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,
                FALSE,FALSE,'#,##0.00',ExcelBuf."Cell Type"::Number);
            END;
        END;
        */
        //>> GITL_SKB 260418: Commented existing code & added new one.
        /*
        CASE TRUE OF
          "G/L Account"."Balance at Date" = 0:
            BEGIN
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
            END;
          "G/L Account"."Balance at Date" > 0:
            BEGIN
              ExcelBuf.AddColumn(
                "G/L Account"."Balance at Date",FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,
                FALSE,FALSE,'#,##0.00',ExcelBuf."Cell Type"::Number);
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
            END;
          "G/L Account"."Balance at Date" < 0:
            BEGIN
              ExcelBuf.AddColumn(
                '',FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,FALSE,FALSE,'',
                ExcelBuf."Cell Type"::Text);
              ExcelBuf.AddColumn(
                -"G/L Account"."Balance at Date",FALSE,'',"G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting,
                FALSE,FALSE,'#,##0.00',ExcelBuf."Cell Type"::Number);
            END;
        END;
        */
        CLEAR(BalanceDebit);
        CLEAR(BalanceCredit);
        IF GLAcc."Balance at Date" >= 0 THEN BEGIN
            ExcelBuf.AddColumn((GLAcc."Balance at Date" + GLAcc."Debit Amount"), FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
            ExcelBuf.AddColumn(ABS(GLAcc."Credit Amount"), FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
            BalanceDebit:=GLAcc."Balance at Date" + GLAcc."Debit Amount";
            BalanceCredit:=ABS(GLAcc."Credit Amount");
        END;
        IF GLAcc."Balance at Date" < 0 THEN BEGIN
            ExcelBuf.AddColumn((GLAcc."Debit Amount"), FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
            ExcelBuf.AddColumn((ABS(GLAcc."Balance at Date") + ABS(GLAcc."Credit Amount")), FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
            BalanceDebit:=GLAcc."Debit Amount";
            BalanceCredit:=ABS(GLAcc."Balance at Date") + ABS(GLAcc."Credit Amount");
        END;
        ExcelBuf.AddColumn((BalanceDebit - BalanceCredit), FALSE, '', GLAcc."Account Type" <> GLAcc."Account Type"::Posting, FALSE, FALSE, '#,##0.00', ExcelBuf."Cell Type"::Number);
    //<< GITL_SKB 260418: Commented existing code & added new one.
    end;
    //[Scope('Internal')]
    procedure CreateExcelbook()
    begin
        // ExcelBuf.CreateBookAndOpenExcel(ServerFileName, Text002, Text001, COMPANYNAME, USERID);
        ERROR('');
    end;
    //[Scope('Internal')]
    procedure SetFileNameSilent(NewFileName: Text)
    begin
        ServerFileName:=NewFileName;
    end;
}
