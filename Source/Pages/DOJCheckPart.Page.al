page 88103 "DOJ Check Part"
{
    Caption = 'Checks', Comment = 'ESP="Comprobaciones"';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "DOJ Check Buffer";
    SourceTableTemporary = true;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Checks)
            {
                field(CheckField; CheckTxt)
                {
                    Caption = 'Check', Comment = 'ESP="Comprobación"';
                    ToolTip = 'Specifies what the Dojo checked in your data: a tick when your data meets it, a cross when it does not.', Comment = 'ESP="Especifica qué comprobó el Dojo en sus datos: un visto si sus datos lo cumplen, una cruz si no."';
                    StyleExpr = PassedStyle;
                }
            }
        }
    }
    var CheckTxt: Text;
    PassedStyle: Text;
    PassedLbl: Label '✔  %1', Locked = true;
    FailedLbl: Label '✘  %1', Locked = true;
    trigger OnAfterGetRecord()
    begin
        // The symbol keeps the result readable on the selected row, which loses the colour.
        if Rec.Passed then begin
            CheckTxt := StrSubstNo(PassedLbl, Rec.Description);
            PassedStyle := Format(PageStyle::Favorable);
        end
        else
        begin
            CheckTxt := StrSubstNo(FailedLbl, Rec.Description);
            PassedStyle := Format(PageStyle::Unfavorable);
        end;
    end;
    /// <summary>
    /// Shows the result of each check of the exercise.
    /// </summary>
    procedure SetChecks(var CheckBuffer: Record "DOJ Check Buffer" temporary)
    begin
        Rec.Copy(CheckBuffer, true);
        Rec.Reset();
        CurrPage.Update(false);
    end;
}
