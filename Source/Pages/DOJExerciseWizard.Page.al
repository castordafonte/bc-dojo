page 88110 "DOJ Exercise Wizard"
{
    Caption = 'Dojo Exercise', Comment = 'ESP="Ejercicio del Dojo"';
    PageType = NavigatePage;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "DOJ Exercise";
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            group(StandardBanner)
            {
                ShowCaption = false;
                Editable = false;
                Visible = TopBannerVisible;

                field(MediaResourcesStandard; MediaResourcesStandard."Media Reference")
                {
                    ShowCaption = false;
                    ToolTip = 'Specifies the wizard banner.', Comment = 'ESP="Especifica el banner del asistente."';
                }
            }
            group(StatementStep)
            {
                ShowCaption = false;
                Visible = StatementStepVisible;

                group(StatementHeader)
                {
                    Caption = 'Your Exercise', Comment = 'ESP="Su ejercicio"';
                    InstructionalText = 'Read the statement. When you choose Next, the Dojo starts the clock: only the records you create or change from that moment count.', Comment = 'ESP="Lea el enunciado. Al pulsar Siguiente, el Dojo pone el reloj en marcha: solo cuentan los registros que cree o modifique desde ese momento."';

                    field(ExerciseField; Rec.Exercise)
                    {
                        Editable = false;
                        Style = Strong;
                    }
                    field(RewardField; RewardTxt)
                    {
                        Caption = 'Reward', Comment = 'ESP="Recompensa"';
                        ToolTip = 'Specifies the points the exercise gives and its belt.', Comment = 'ESP="Especifica los puntos que da el ejercicio y su cinturón."';
                        Editable = false;
                    }
                    field(StatementField; StatementTxt)
                    {
                        Caption = 'Statement', Comment = 'ESP="Enunciado"';
                        ToolTip = 'Specifies what you must do in Business Central to pass the exercise.', Comment = 'ESP="Especifica qué debe hacer en Business Central para superar el ejercicio."';
                        MultiLine = true;
                        Editable = false;
                    }
                }
                group(LearnFirst)
                {
                    Caption = 'Learn First', Comment = 'ESP="Aprenda primero"';
                    InstructionalText = 'New to this task? The Microsoft Learn lesson explains the theory in a few minutes.', Comment = 'ESP="¿Es nueva para usted esta tarea? La lección de Microsoft Learn explica la teoría en pocos minutos."';
                    Visible = Rec."Learn URL" <> '';

                    field(LessonField; OpenLessonTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies the Microsoft Learn lesson of the exercise. Choose it to open it.', Comment = 'ESP="Especifica la lección de Microsoft Learn del ejercicio. Púlsela para abrirla."';
                        Editable = false;

                        trigger OnDrillDown()
                        var
                            DojoMgt: Codeunit "DOJ Dojo Mgt.";
                        begin
                            DojoMgt.OpenLesson(Rec);
                        end;
                    }
                }
            }
            group(PracticeStep)
            {
                ShowCaption = false;
                Visible = PracticeStepVisible;

                group(PracticeHeader)
                {
                    Caption = 'Practise in Business Central', Comment = 'ESP="Practique en Business Central"';
                    InstructionalText = 'Open the practice page, do the exercise and come back here with the Back arrow of each page. Then choose Check My Work. You can close this wizard and continue later: the clock keeps running.', Comment = 'ESP="Abra la página de práctica, haga el ejercicio y vuelva aquí con la flecha Atrás de cada página. Después pulse Comprobar mi trabajo. Puede cerrar este asistente y continuar más tarde: el reloj sigue en marcha."';

                    field(PracticeRewardField; RewardTxt)
                    {
                        Caption = 'Reward', Comment = 'ESP="Recompensa"';
                        ToolTip = 'Specifies the points the exercise gives and its belt.', Comment = 'ESP="Especifica los puntos que da el ejercicio y su cinturón."';
                        Editable = false;
                    }
                    field(PracticeStatementField; StatementTxt)
                    {
                        Caption = 'Statement', Comment = 'ESP="Enunciado"';
                        ToolTip = 'Specifies what you must do in Business Central to pass the exercise.', Comment = 'ESP="Especifica qué debe hacer en Business Central para superar el ejercicio."';
                        MultiLine = true;
                        Editable = false;
                    }
                    field(PracticePageField; OpenPracticePageTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies the page where you do the exercise. Choose it to open it.', Comment = 'ESP="Especifica la página donde se hace el ejercicio. Púlsela para abrirla."';
                        Editable = false;

                        trigger OnDrillDown()
                        var
                            DojoMgt: Codeunit "DOJ Dojo Mgt.";
                        begin
                            DojoMgt.OpenPracticePage(Rec);
                        end;
                    }
                }
                // Visible expressions on single fields are not evaluated again in this wizard; on groups they are.
                group(SecondPracticePage)
                {
                    ShowCaption = false;
                    Visible = Rec."Second Practice Page ID" <> 0;

                    field(SecondPracticePageField; OpenSecondPracticePageTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies a second page that the exercise needs. Choose it to open it.', Comment = 'ESP="Especifica una segunda página que necesita el ejercicio. Púlsela para abrirla."';
                        Editable = false;

                        trigger OnDrillDown()
                        var
                            DojoMgt: Codeunit "DOJ Dojo Mgt.";
                        begin
                            DojoMgt.OpenSecondPracticePage(Rec);
                        end;
                    }
                }
                group(PracticeReport)
                {
                    ShowCaption = false;
                    Visible = Rec."Practice Report ID" <> 0;

                    field(PracticeReportField; RunPracticeReportTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies the batch job that the exercise runs. Choose it to run it.', Comment = 'ESP="Especifica el proceso que ejecuta el ejercicio. Púlselo para ejecutarlo."';
                        Editable = false;

                        trigger OnDrillDown()
                        var
                            DojoMgt: Codeunit "DOJ Dojo Mgt.";
                        begin
                            DojoMgt.RunPracticeReport(Rec);
                        end;
                    }
                }
                group(ShowHintGroup)
                {
                    ShowCaption = false;
                    Visible = not HintVisible;

                    field(ShowHintField; ShowHintTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies a hint about where to click. Showing it halves the points of the exercise.', Comment = 'ESP="Especifica una pista sobre dónde hacer clic. Mostrarla reduce a la mitad los puntos del ejercicio."';
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            ShowHint();
                        end;
                    }
                }
                group(HintGroup)
                {
                    Caption = 'Hint', Comment = 'ESP="Pista"';
                    Visible = HintVisible;

                    field(HintField; HintTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies where to click in Business Central to do the exercise.', Comment = 'ESP="Especifica dónde hacer clic en Business Central para hacer el ejercicio."';
                        MultiLine = true;
                        Editable = false;
                    }
                }
            }
            group(ResultStep)
            {
                ShowCaption = false;
                Visible = ResultStepVisible;

                group(PassedHeader)
                {
                    Caption = 'Well done!', Comment = 'ESP="¡Bien hecho!"';
                    InstructionalText = 'Your data meets every check of the exercise.', Comment = 'ESP="Sus datos cumplen todas las comprobaciones del ejercicio."';
                    Visible = Passed;

                    field(PointsEarnedField; PointsEarnedTxt)
                    {
                        Caption = 'Points Earned', Comment = 'ESP="Puntos ganados"';
                        ToolTip = 'Specifies the points you earned in the exercise and your total.', Comment = 'ESP="Especifica los puntos que ganó en el ejercicio y su total."';
                        Editable = false;
                        Style = Favorable;
                    }
                }
                group(NewBeltGroup)
                {
                    Caption = 'New Belt', Comment = 'ESP="Nuevo cinturón"';
                    Visible = Passed and (NewBeltTxt <> '');

                    field(NewBeltField; NewBeltTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies the belt you have just earned.', Comment = 'ESP="Especifica el cinturón que acaba de conseguir."';
                        Editable = false;
                        Style = StrongAccent;
                    }
                }
                group(AllDoneGroup)
                {
                    Caption = 'Dojo Completed', Comment = 'ESP="Dojo completado"';
                    InstructionalText = 'You have passed all the exercises of the Dojo. Congratulations, black belt!', Comment = 'ESP="Ha superado todos los ejercicios del Dojo. ¡Enhorabuena, cinturón negro!"';
                    Visible = Passed and AllDone;
                }
                group(OpenNextGroup)
                {
                    ShowCaption = false;
                    Visible = Passed and not AllDone;

                    field(OpenNextField; OpenNext)
                    {
                        Caption = 'Open the next exercise', Comment = 'ESP="Abrir el siguiente ejercicio"';
                        ToolTip = 'Specifies whether the next exercise you have not passed yet opens when you choose Finish.', Comment = 'ESP="Especifica si al pulsar Finalizar se abre el siguiente ejercicio que aún no ha superado."';
                    }
                }
                group(NotYetHeader)
                {
                    Caption = 'Not Yet', Comment = 'ESP="Todavía no"';
                    InstructionalText = 'Some checks failed. Fix the items marked with a cross on the practice page and choose Check My Work again.', Comment = 'ESP="Algunas comprobaciones han fallado. Corrija en la página de práctica los puntos marcados con una cruz y pulse de nuevo Comprobar mi trabajo."';
                    Visible = not Passed;

                    field(RetryPracticePageField; OpenPracticePageTxt)
                    {
                        ShowCaption = false;
                        ToolTip = 'Specifies the page where you do the exercise. Choose it to open it.', Comment = 'ESP="Especifica la página donde se hace el ejercicio. Púlsela para abrirla."';
                        Editable = false;

                        trigger OnDrillDown()
                        var
                            DojoMgt: Codeunit "DOJ Dojo Mgt.";
                        begin
                            DojoMgt.OpenPracticePage(Rec);
                        end;
                    }
                }
                part(Checks; "DOJ Check Part")
                {
                    Caption = 'What the Dojo Checked', Comment = 'ESP="Qué ha comprobado el Dojo"';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ActionBack)
            {
                Caption = 'Back', Comment = 'ESP="Atrás"';
                ToolTip = 'Go to the previous step.', Comment = 'ESP="Va al paso anterior."';
                Image = PreviousRecord;
                InFooterBar = true;
                Enabled = BackEnabled;

                trigger OnAction()
                begin
                    Step -= 1;
                    ShowStep();
                end;
            }
            action(ActionNext)
            {
                Caption = 'Next', Comment = 'ESP="Siguiente"';
                ToolTip = 'Start the exercise and go to the practice step.', Comment = 'ESP="Empieza el ejercicio y va al paso de práctica."';
                Image = NextRecord;
                InFooterBar = true;
                Enabled = NextEnabled;

                trigger OnAction()
                begin
                    StartExercise();
                end;
            }
            action(ActionCheck)
            {
                Caption = 'Check My Work', Comment = 'ESP="Comprobar mi trabajo"';
                ToolTip = 'Check the result of the exercise in your data and score it.', Comment = 'ESP="Comprueba el resultado del ejercicio en sus datos y lo puntúa."';
                Image = CheckList;
                InFooterBar = true;
                Enabled = CheckEnabled;

                trigger OnAction()
                begin
                    CheckExercise();
                end;
            }
            action(ActionFinish)
            {
                Caption = 'Finish', Comment = 'ESP="Finalizar"';
                ToolTip = 'Close the exercise.', Comment = 'ESP="Cierra el ejercicio."';
                Image = Approve;
                InFooterBar = true;
                Enabled = Passed;

                trigger OnAction()
                begin
                    Finished := true;
                    CurrPage.Close();
                end;
            }
        }
    }
    var MediaRepositoryStandard: Record "Media Repository";
    MediaResourcesStandard: Record "Media Resources";
    Step: Option Statement, Practice, Result;
    ExerciseToRun: Enum "DOJ Exercise";
    StatementTxt: Text;
    RewardTxt: Text;
    HintTxt: Text;
    PointsEarnedTxt: Text;
    NewBeltTxt: Text;
    OpenPracticePageTxt: Text;
    OpenSecondPracticePageTxt: Text;
    RunPracticeReportTxt: Text;
    TopBannerVisible: Boolean;
    StatementStepVisible: Boolean;
    PracticeStepVisible: Boolean;
    ResultStepVisible: Boolean;
    HintVisible: Boolean;
    BackEnabled: Boolean;
    NextEnabled: Boolean;
    CheckEnabled: Boolean;
    Passed: Boolean;
    AllDone: Boolean;
    Finished: Boolean;
    OpenNext: Boolean;
    RewardLbl: Label '%1 points, %2 belt', Comment = 'ESP="%1 puntos, cinturón %2", %1 = Number of points, %2 = Belt in lowercase';
    RewardWithHintLbl: Label '%1 points (hint used), %2 belt', Comment = 'ESP="%1 puntos (pista usada), cinturón %2", %1 = Number of points, %2 = Belt in lowercase';
    PointsEarnedLbl: Label '+%1 points. Your total is %2 points.', Comment = 'ESP="+%1 puntos. Su total es de %2 puntos.", %1 = Points of the exercise, %2 = Total points';
    PointsEarnedWithHintLbl: Label '+%1 points (hint used). Your total is %2 points.', Comment = 'ESP="+%1 puntos (pista usada). Su total es de %2 puntos.", %1 = Points of the exercise, %2 = Total points';
    NewBeltLbl: Label 'You earned the %1 belt!', Comment = 'ESP="¡Ha conseguido el cinturón %1!", %1 = Belt in lowercase';
    OpenPracticePageLbl: Label 'Open the practice page: %1', Comment = 'ESP="Abrir la página de práctica: %1", %1 = Page caption';
    OpenSecondPracticePageLbl: Label 'Open the second practice page: %1', Comment = 'ESP="Abrir la segunda página de práctica: %1", %1 = Page caption';
    RunPracticeReportLbl: Label 'Run the batch job: %1', Comment = 'ESP="Ejecutar el proceso: %1", %1 = Report caption';
    OpenLessonTxt: Label 'Open the Microsoft Learn lesson', Comment = 'ESP="Abrir la lección de Microsoft Learn"';
    ShowHintTxt: Label 'Show a hint (halves the points)', Comment = 'ESP="Mostrar una pista (reduce los puntos a la mitad)"';
    ShowHintQst: Label 'The hint halves the points of this exercise. Do you want to see it?', Comment = 'ESP="La pista reduce a la mitad los puntos de este ejercicio. ¿Desea verla?"';
    trigger OnInit()
    begin
        LoadTopBanner();
        OpenNext := true;
    end;
    trigger OnOpenPage()
    var
        Exercise: Record "DOJ Exercise";
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
        ExerciseCatalog: Codeunit "DOJ Exercise Catalog";
    begin
        Exercise.SetRange("User Filter", UserSecurityId());
        Exercise.Get(ExerciseToRun);
        Exercise.CalcFields(Status);
        Rec := Exercise;
        Rec.Insert();
        CurrPage.Caption(Format(Rec.Exercise));
        StatementTxt := ExerciseCatalog.GetStatement(Rec.Exercise);
        OpenPracticePageTxt := GetObjectLinkText(OpenPracticePageLbl, ObjectType::Page, Rec."Practice Page ID");
        OpenSecondPracticePageTxt := GetObjectLinkText(OpenSecondPracticePageLbl, ObjectType::Page, Rec."Second Practice Page ID");
        RunPracticeReportTxt := GetObjectLinkText(RunPracticeReportLbl, ObjectType::Report, Rec."Practice Report ID");
        // A hint that was already paid for stays visible.
        if DojoMgt.IsHintUsed(Rec.Exercise) then begin
            HintTxt := ExerciseCatalog.GetHint(Rec.Exercise);
            HintVisible := true;
        end;
        UpdateReward();
        // An exercise in progress opens on the practice step, so the user continues where they left it.
        if Exercise.Status = Exercise.Status::"In Progress" then Step := Step::Practice
        else
            Step := Step::Statement;
        ShowStep();
    end;
    /// <summary>
    /// Sets the exercise the wizard runs.
    /// </summary>
    procedure SetExercise(NewExercise: Enum "DOJ Exercise")
    begin
        ExerciseToRun := NewExercise;
    end;
    /// <summary>
    /// Returns true when the user passed the exercise, chose Finish and asked to open the next exercise.
    /// </summary>
    procedure IsNextExerciseRequested(): Boolean
    begin
        exit(Finished and OpenNext and not AllDone);
    end;
    local procedure StartExercise()
    var
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
    begin
        DojoMgt.StartExercise(Rec.Exercise);
        // The practice step opens other pages, some of them modal.
        Commit();
        Step := Step::Practice;
        ShowStep();
    end;
    local procedure CheckExercise()
    var
        TempCheckBuffer: Record "DOJ Check Buffer" temporary;
        NextExercise: Record "DOJ Exercise";
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
        OldBelt: Enum "DOJ Belt";
        NewBelt: Enum "DOJ Belt";
        HadBelt: Boolean;
        WasPassed: Boolean;
    begin
        HadBelt := DojoMgt.GetBelt(OldBelt);
        WasPassed := DojoMgt.IsPassed(Rec.Exercise);
        Passed := DojoMgt.CheckExercise(Rec.Exercise, TempCheckBuffer);
        // The practice page can be opened again from the result step.
        Commit();
        CurrPage.Checks.Page.SetChecks(TempCheckBuffer);
        NewBeltTxt := '';
        AllDone := false;
        if Passed then begin
            if DojoMgt.IsHintUsed(Rec.Exercise) then PointsEarnedTxt := StrSubstNo(PointsEarnedWithHintLbl, DojoMgt.CalcPoints(Rec.Exercise, true), DojoMgt.GetTotalPoints())
            else
                PointsEarnedTxt := StrSubstNo(PointsEarnedLbl, DojoMgt.CalcPoints(Rec.Exercise, false), DojoMgt.GetTotalPoints());
            if DojoMgt.GetBelt(NewBelt) then
                if (not HadBelt) or (NewBelt <> OldBelt) then
                    NewBeltTxt := StrSubstNo(NewBeltLbl, LowerCase(Format(NewBelt)));
            // Only the exercise that completes the Dojo celebrates it, not a passed one practised again.
            AllDone := (not WasPassed) and (not DojoMgt.FindNextExercise(NextExercise));
        end;
        Step := Step::Result;
        ShowStep();
    end;
    local procedure ShowHint()
    var
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
    begin
        // The status is read from the progress table: the temporary record loses the user filter of its FlowFields.
        if not DojoMgt.IsHintUsed(Rec.Exercise) and not DojoMgt.IsPassed(Rec.Exercise) then
            if not Confirm(ShowHintQst) then exit;
        HintTxt := DojoMgt.ShowHint(Rec.Exercise);
        HintVisible := true;
        UpdateReward();
        CurrPage.Update(false);
    end;
    local procedure UpdateReward()
    var
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
    begin
        if DojoMgt.IsHintUsed(Rec.Exercise) then RewardTxt := StrSubstNo(RewardWithHintLbl, DojoMgt.CalcPoints(Rec.Exercise, true), LowerCase(Format(Rec.Belt)))
        else
            RewardTxt := StrSubstNo(RewardLbl, Rec.Points, LowerCase(Format(Rec.Belt)));
    end;
    local procedure GetObjectLinkText(LinkLbl: Text; LinkObjectType: ObjectType; ObjectId: Integer): Text
    var
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        if ObjectId = 0 then exit('');
        if LinkObjectType = ObjectType::Report then AllObjWithCaption.SetRange("Object Type", AllObjWithCaption."Object Type"::Report)
        else
            AllObjWithCaption.SetRange("Object Type", AllObjWithCaption."Object Type"::Page);
        AllObjWithCaption.SetRange("Object ID", ObjectId);
        if AllObjWithCaption.FindFirst() then exit(StrSubstNo(LinkLbl, AllObjWithCaption."Object Caption"));
        exit(StrSubstNo(LinkLbl, ObjectId));
    end;
    local procedure ShowStep()
    begin
        StatementStepVisible := Step = Step::Statement;
        PracticeStepVisible := Step = Step::Practice;
        ResultStepVisible := Step = Step::Result;
        BackEnabled := (Step = Step::Practice) or ((Step = Step::Result) and not Passed);
        NextEnabled := Step = Step::Statement;
        CheckEnabled := (Step = Step::Practice) or ((Step = Step::Result) and not Passed);
    end;
    local procedure LoadTopBanner()
    begin
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) then
            if MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref") then TopBannerVisible := MediaResourcesStandard."Media Reference".HasValue();
    end;
}
