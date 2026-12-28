page 88102 "DOJ Belt FactBox"
{
    Caption = 'My Belt', Comment = 'ESP="Mi cinturón"';
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "DOJ Exercise";
    Editable = false;

    layout
    {
        area(Content)
        {
            field(BeltField; BeltTxt)
            {
                Caption = 'Belt', Comment = 'ESP="Cinturón"';
                ToolTip = 'Specifies your highest belt. You earn a belt when you pass all its exercises and those of the lower belts.', Comment = 'ESP="Especifica su cinturón más alto. Consigue un cinturón cuando supera todos sus ejercicios y los de los cinturones inferiores."';
                Style = Strong;
            }
            field(PointsField; TotalPoints)
            {
                Caption = 'Points', Comment = 'ESP="Puntos"';
                ToolTip = 'Specifies the points you earned in all the exercises.', Comment = 'ESP="Especifica los puntos que ganó en todos los ejercicios."';
            }
            field(PassedField; PassedTxt)
            {
                Caption = 'Exercises Passed', Comment = 'ESP="Ejercicios superados"';
                ToolTip = 'Specifies how many exercises you passed out of the total.', Comment = 'ESP="Especifica cuántos ejercicios superó del total."';
            }
            field(NextExerciseField; NextExerciseTxt)
            {
                Caption = 'Next Exercise', Comment = 'ESP="Siguiente ejercicio"';
                ToolTip = 'Specifies the first exercise you have not passed yet. Choose it to start training.', Comment = 'ESP="Especifica el primer ejercicio que aún no ha superado. Púlselo para empezar a entrenar."';

                trigger OnDrillDown()
                var
                    DojoMgt: Codeunit "DOJ Dojo Mgt.";
                begin
                    DojoMgt.ContinueTraining();
                    CurrPage.Update(false);
                end;
            }
        }
    }
    var BeltTxt: Text;
    PassedTxt: Text;
    NextExerciseTxt: Text;
    TotalPoints: Integer;
    NoBeltTxt: Label 'No belt yet', Comment = 'ESP="Aún sin cinturón"';
    PassedLbl: Label '%1 of %2', Comment = 'ESP="%1 de %2", %1 = Exercises passed, %2 = Total exercises';
    AllPassedTxt: Label 'All passed', Comment = 'ESP="Todos superados"';
    trigger OnAfterGetCurrRecord()
    begin
        Refresh();
    end;
    local procedure Refresh()
    var
        Exercise: Record "DOJ Exercise";
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
        Belt: Enum "DOJ Belt";
    begin
        if DojoMgt.GetBelt(Belt) then BeltTxt := Format(Belt)
        else
            BeltTxt := NoBeltTxt;
        TotalPoints := DojoMgt.GetTotalPoints();
        PassedTxt := StrSubstNo(PassedLbl, DojoMgt.GetPassedCount(), Exercise.Count());
        if DojoMgt.FindNextExercise(Exercise) then NextExerciseTxt := Format(Exercise.Exercise)
        else
            NextExerciseTxt := AllPassedTxt;
    end;
}
