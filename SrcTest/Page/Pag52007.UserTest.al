namespace SAAS.SAAS;
using System.Security.AccessControl;

page 52007 UserTest
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'UserTest';
    PageType = List;
    SourceTable = UserTest;

    layout
    {
        area(Content)
        {

            repeater(General)
            {

                field(ID; Rec.ID)
                {
                    ToolTip = 'Specifies the value of the ID field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Email; Rec.Email)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                    ApplicationArea = All;
                }

                field(Organisation; Rec.Organisation)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.', Comment = '%';
                    ApplicationArea = All;
                }

            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(LicenseUser)
            {
                Caption = 'Add License user';
                ApplicationArea = All;
                trigger OnAction()
                var
                    RecLicenseUser: Record LicenceUserTest;
                    RecUsers: Record UserTest;
                begin
                    if not RecUsers.IsEmpty then
                        If Rec.Get(RecUsers) then
                            CurrPage.SetSelectionFilter(Rec);
                    RecLicenseUser.Init();
                    RecLicenseUser.TransferFields(Rec);
                    RecLicenseUser.Insert();
                end;
            }
            action(ViewLicenseUser)
            {
                Caption = 'View License user';
                ApplicationArea = All;
                trigger OnAction()
                var
                begin
                    Page.Run(52008);
                end;
            }
            action(DelLicUser)
            {
                Caption = 'Delete License user';
                ApplicationArea = All;
                trigger OnAction()
                var
                begin
                    Page.Run(52008);
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        RecUser: Record User;
        RecUserTest: Record UserTest;
    begin
        //RecUser.SetFilter((UserId);
        RecUserTest.SetRange(RecUserTest.Name, UserId);
        If RecUserTest.FindFirst() then begin
            Rec.FilterGroup(100);
            Rec.SetFilter(Rec.Organisation, RecUserTest.Organisation);
            Rec.FilterGroup(0);
            Rec.SetFilter(Rec.Email, RecUserTest.Email);
        end else
            Message('No user found');

    end;
}
