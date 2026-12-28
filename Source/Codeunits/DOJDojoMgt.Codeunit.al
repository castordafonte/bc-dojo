codeunit 88100 "DOJ Dojo Mgt."
{
    var NoPracticePageErr: Label 'The exercise %1 has no practice page. Find the page with the search icon (Alt+Q), using the exercise statement and its Microsoft Learn lesson.', Comment = 'ESP="El ejercicio %1 no tiene página de práctica. Busque la página con el icono de búsqueda (Alt+Q) a partir del enunciado del ejercicio y su lección de Microsoft Learn.", %1 = Exercise';
    ResetProgressQst: Label 'This deletes your progress and your %1 points in all the exercises. The documents you posted stay in the company. Do you want to continue?', Comment = 'ESP="Se eliminará su progreso y sus %1 puntos en todos los ejercicios. Los documentos que registró siguen en la empresa. ¿Desea continuar?", %1 = Number of points';
    /// <summary>
    /// Adds the exercises of the catalog that are not in the company yet. Existing exercises only get the extra practice
    /// objects when they are blank, so the values already in the company stay as they are.
    /// </summary>
    procedure LoadExercises()
    var
        Exercise: Record "DOJ Exercise";
        ExerciseCatalog: Codeunit "DOJ Exercise Catalog";
        SecondPracticePageId: Integer;
        PracticeReportId: Integer;
        Ordinal: Integer;
    begin
        foreach Ordinal in Enum::"DOJ Exercise".Ordinals() do begin
            ExerciseCatalog.GetExtraPracticeObjects(Enum::"DOJ Exercise".FromInteger(Ordinal), SecondPracticePageId, PracticeReportId);
            if not Exercise.Get(Enum::"DOJ Exercise".FromInteger(Ordinal)) then begin
                Exercise.Init();
                Exercise.Exercise := Enum::"DOJ Exercise".FromInteger(Ordinal);
                ExerciseCatalog.GetDefaults(Exercise.Exercise, Exercise.Belt, Exercise.Points, Exercise."Practice Page ID", Exercise."Learn URL");
                Exercise."Second Practice Page ID" := SecondPracticePageId;
                Exercise."Practice Report ID" := PracticeReportId;
                Exercise.Insert();
            end
            else // Exercises loaded by an earlier version get the practice objects added later.
                if ((Exercise."Second Practice Page ID" = 0) and (SecondPracticePageId <> 0)) or ((Exercise."Practice Report ID" = 0) and (PracticeReportId <> 0)) then begin
                    if Exercise."Second Practice Page ID" = 0 then Exercise."Second Practice Page ID" := SecondPracticePageId;
                    if Exercise."Practice Report ID" = 0 then Exercise."Practice Report ID" := PracticeReportId;
                    Exercise.Modify();
                end;
        end;
    end;
    /// <summary>
    /// Starts the exercise for the current user. From this moment the checks only count records created or changed by the user.
    /// An exercise in progress keeps its starting time, so the user can leave and come back later.
    /// </summary>
    procedure StartExercise(Exercise: Enum "DOJ Exercise")
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
    begin
        GetProgress(Exercise, ExerciseProgress);
        if ExerciseProgress.Status = ExerciseProgress.Status::"In Progress" then exit;
        // A passed exercise can be practised again; it keeps its status and its points.
        if ExerciseProgress.Status = ExerciseProgress.Status::"Not Started" then ExerciseProgress.Status := ExerciseProgress.Status::"In Progress";
        ExerciseProgress."Started At" := CurrentDateTime();
        SaveProgress(ExerciseProgress);
    end;
    /// <summary>
    /// Checks the exercise in the company data and scores it. Returns true when it is passed, and the result of each check
    /// in CheckBuffer.
    /// </summary>
    procedure CheckExercise(Exercise: Enum "DOJ Exercise"; var CheckBuffer: Record "DOJ Check Buffer" temporary): Boolean
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
        ExerciseChecks: Codeunit "DOJ Exercise Checks";
        Passed: Boolean;
        Points: Integer;
    begin
        GetProgress(Exercise, ExerciseProgress);
        if ExerciseProgress."Started At" = 0DT then ExerciseProgress."Started At" := CurrentDateTime();
        Passed := ExerciseChecks.Check(Exercise, ExerciseProgress."Started At", CheckBuffer);
        ExerciseProgress.Attempts += 1;
        if Passed then begin
            Points := CalcPoints(Exercise, ExerciseProgress."Hint Used");
            if Points > ExerciseProgress."Points Earned" then ExerciseProgress."Points Earned" := Points;
            if ExerciseProgress.Status <> ExerciseProgress.Status::Passed then begin
                ExerciseProgress.Status := ExerciseProgress.Status::Passed;
                ExerciseProgress."Passed At" := CurrentDateTime();
            end;
        end
        else
            if ExerciseProgress.Status = ExerciseProgress.Status::"Not Started" then
                ExerciseProgress.Status := ExerciseProgress.Status::"In Progress";
        SaveProgress(ExerciseProgress);
        exit(Passed);
    end;
    /// <summary>
    /// Returns the hint of the exercise. Until the exercise is passed, reading the hint halves its points.
    /// </summary>
    procedure ShowHint(Exercise: Enum "DOJ Exercise"): Text
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
        ExerciseCatalog: Codeunit "DOJ Exercise Catalog";
    begin
        GetProgress(Exercise, ExerciseProgress);
        if (ExerciseProgress.Status <> ExerciseProgress.Status::Passed) and not ExerciseProgress."Hint Used" then begin
            ExerciseProgress."Hint Used" := true;
            SaveProgress(ExerciseProgress);
        end;
        exit(ExerciseCatalog.GetHint(Exercise));
    end;
    /// <summary>
    /// Returns the points the exercise gives: all of them, or half when the hint was used.
    /// </summary>
    procedure CalcPoints(Exercise: Enum "DOJ Exercise"; HintUsed: Boolean): Integer
    var
        DojoExercise: Record "DOJ Exercise";
    begin
        if not DojoExercise.Get(Exercise) then exit(0);
        if HintUsed then exit(DojoExercise.Points div 2);
        exit(DojoExercise.Points);
    end;
    /// <summary>
    /// Returns whether the current user has passed the exercise.
    /// </summary>
    procedure IsPassed(Exercise: Enum "DOJ Exercise"): Boolean
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
    begin
        GetProgress(Exercise, ExerciseProgress);
        exit(ExerciseProgress.Status = ExerciseProgress.Status::Passed);
    end;
    /// <summary>
    /// Returns whether the hint of the exercise has been used by the current user.
    /// </summary>
    procedure IsHintUsed(Exercise: Enum "DOJ Exercise"): Boolean
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
    begin
        GetProgress(Exercise, ExerciseProgress);
        exit(ExerciseProgress."Hint Used");
    end;
    /// <summary>
    /// Returns the highest belt of the current user: a belt is earned when all its exercises and those of the lower belts are
    /// passed. Returns false when the user has no belt yet.
    /// </summary>
    procedure GetBelt(var Belt: Enum "DOJ Belt"): Boolean
    var
        Exercise: Record "DOJ Exercise";
        Ordinal: Integer;
        HasBelt: Boolean;
    begin
        Exercise.SetRange("User Filter", UserSecurityId());
        foreach Ordinal in Enum::"DOJ Belt".Ordinals() do begin
            Exercise.SetRange(Belt, Enum::"DOJ Belt".FromInteger(Ordinal));
            if Exercise.IsEmpty() then exit(HasBelt);
            Exercise.SetFilter(Status, '<>%1', Exercise.Status::Passed);
            if not Exercise.IsEmpty() then exit(HasBelt);
            Exercise.SetRange(Status);
            Belt := Enum::"DOJ Belt".FromInteger(Ordinal);
            HasBelt := true;
        end;
        exit(HasBelt);
    end;
    /// <summary>
    /// Returns the points the current user earned in all the exercises.
    /// </summary>
    procedure GetTotalPoints(): Integer
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
    begin
        ExerciseProgress.SetRange("User Security ID", UserSecurityId());
        ExerciseProgress.CalcSums("Points Earned");
        exit(ExerciseProgress."Points Earned");
    end;
    /// <summary>
    /// Returns how many exercises the current user passed.
    /// </summary>
    procedure GetPassedCount(): Integer
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
    begin
        ExerciseProgress.SetRange("User Security ID", UserSecurityId());
        ExerciseProgress.SetRange(Status, ExerciseProgress.Status::Passed);
        exit(ExerciseProgress.Count());
    end;
    /// <summary>
    /// Finds the first exercise of the training path that the current user has not passed yet.
    /// </summary>
    procedure FindNextExercise(var Exercise: Record "DOJ Exercise"): Boolean
    begin
        Exercise.Reset();
        Exercise.SetRange("User Filter", UserSecurityId());
        Exercise.SetFilter(Status, '<>%1', Exercise.Status::Passed);
        exit(Exercise.FindFirst());
    end;
    /// <summary>
    /// Opens the exercise wizard on the exercise, and then on the next ones while the user passes them and asks for more.
    /// </summary>
    procedure RunExercise(Exercise: Enum "DOJ Exercise")
    var
        NextExercise: Record "DOJ Exercise";
        ExerciseWizard: Page "DOJ Exercise Wizard";
        NextRequested: Boolean;
    begin
        repeat Clear(ExerciseWizard);
            ExerciseWizard.SetExercise(Exercise);
            ExerciseWizard.RunModal();
            NextRequested := ExerciseWizard.IsNextExerciseRequested() and FindNextExercise(NextExercise);
            Exercise := NextExercise.Exercise;
        until not NextRequested;
    end;
    /// <summary>
    /// Opens the exercise wizard on the first exercise that the current user has not passed yet.
    /// Returns false when all the exercises are passed.
    /// </summary>
    procedure ContinueTraining(): Boolean
    var
        Exercise: Record "DOJ Exercise";
    begin
        LoadExercises();
        if not FindNextExercise(Exercise) then exit(false);
        // The wizard writes the progress and opens other pages, so the exercises loaded above are committed first.
        Commit();
        RunExercise(Exercise.Exercise);
        exit(true);
    end;
    /// <summary>
    /// Opens the Business Central page where the exercise is done.
    /// </summary>
    procedure OpenPracticePage(Exercise: Record "DOJ Exercise")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        if Exercise."Practice Page ID" = 0 then Error(NoPracticePageErr, Exercise.Exercise);
        // Only an open invoice can be cancelled, and they are hard to find among hundreds of posted ones.
        if (Exercise.Exercise = Exercise.Exercise::"Cancel Posted Invoice") and (Exercise."Practice Page ID" = Page::"Posted Sales Invoices") then begin
            SalesInvoiceHeader.SetRange(Closed, false);
            SalesInvoiceHeader.SetRange(Cancelled, false);
            Page.Run(Exercise."Practice Page ID", SalesInvoiceHeader);
            exit;
        end;
        Page.Run(Exercise."Practice Page ID");
    end;
    /// <summary>
    /// Opens the second Business Central page that the exercise needs.
    /// </summary>
    procedure OpenSecondPracticePage(Exercise: Record "DOJ Exercise")
    begin
        Exercise.TestField("Second Practice Page ID");
        Page.Run(Exercise."Second Practice Page ID");
    end;
    /// <summary>
    /// Runs the batch job or report that the exercise needs.
    /// </summary>
    procedure RunPracticeReport(Exercise: Record "DOJ Exercise")
    begin
        Exercise.TestField("Practice Report ID");
        Report.Run(Exercise."Practice Report ID");
    end;
    procedure OpenLesson(Exercise: Record "DOJ Exercise")
    begin
        Exercise.TestField("Learn URL");
        Hyperlink(Exercise."Learn URL");
    end;
    /// <summary>
    /// Deletes the progress of the current user in all the exercises, after asking to confirm.
    /// </summary>
    procedure ResetProgress()
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
    begin
        if not Confirm(ResetProgressQst, false, GetTotalPoints()) then exit;
        ExerciseProgress.SetRange("User Security ID", UserSecurityId());
        ExerciseProgress.DeleteAll();
    end;
    local procedure GetProgress(Exercise: Enum "DOJ Exercise"; var ExerciseProgress: Record "DOJ Exercise Progress")
    begin
        if ExerciseProgress.Get(UserSecurityId(), Exercise) then exit;
        ExerciseProgress.Init();
        ExerciseProgress."User Security ID" := UserSecurityId();
        ExerciseProgress.Exercise := Exercise;
        ExerciseProgress."User ID" := CopyStr(UserId(), 1, MaxStrLen(ExerciseProgress."User ID"));
    end;
    local procedure SaveProgress(var ExerciseProgress: Record "DOJ Exercise Progress")
    begin
        if not ExerciseProgress.Modify() then ExerciseProgress.Insert();
    end;
}
