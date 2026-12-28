codeunit 88104 "DOJ Notifications"
{
    var WelcomeIdTxt: Label '5e11390c-1150-4011-8813-f1bca807db6c', Locked = true;
    NextExerciseIdTxt: Label 'd78a04a1-9431-4e17-ab9a-11ddf39cfbfe', Locked = true;
    WelcomeMsg: Label 'New to the Dojo? The setup wizard explains the belts and the points, and starts your first exercise.', Comment = 'ESP="¿Es nuevo en el Dojo? El asistente de configuración explica los cinturones y los puntos, y empieza su primer ejercicio."';
    WelcomeNameTxt: Label 'Dojo: first steps', Comment = 'ESP="Dojo: primeros pasos"', MaxLength = 128;
    WelcomeDescriptionTxt: Label 'Suggests the setup wizard on the Dojo Exercises page when you have not started any exercise.', Comment = 'ESP="Sugiere el asistente de configuración en la página Ejercicios del Dojo cuando aún no ha empezado ningún ejercicio."';
    StartDojoTxt: Label 'Start the Dojo', Comment = 'ESP="Empezar el Dojo"';
    NextExerciseMsg: Label 'Your next exercise: %1. It gives %2 points towards the %3 belt.', Comment = 'ESP="Su siguiente ejercicio: %1. Da %2 puntos para el cinturón %3.", %1 = Exercise, %2 = Number of points, %3 = Belt in lowercase';
    NextExerciseNameTxt: Label 'Dojo: next exercise', Comment = 'ESP="Dojo: siguiente ejercicio"', MaxLength = 128;
    NextExerciseDescriptionTxt: Label 'Shows your next exercise on the Dojo Exercises page and opens it.', Comment = 'ESP="Muestra su siguiente ejercicio en la página Ejercicios del Dojo y lo abre."';
    TrainNowTxt: Label 'Train now', Comment = 'ESP="Entrenar ahora"';
    DontShowAgainTxt: Label 'Don''t show again', Comment = 'ESP="No volver a mostrar"';
    /// <summary>
    /// Shows the notifications of the Dojo Exercises page: the setup wizard for new users, and the next exercise for the rest.
    /// Each one can be turned off in My Notifications.
    /// </summary>
    procedure ShowListNotifications()
    begin
        if not ShowWelcomeNotification() then ShowNextExerciseNotification();
    end;
    local procedure ShowWelcomeNotification(): Boolean
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
        MyNotifications: Record "My Notifications";
        WelcomeNotification: Notification;
    begin
        ExerciseProgress.SetRange("User Security ID", UserSecurityId());
        if not ExerciseProgress.IsEmpty() then exit(false);
        if not MyNotifications.IsEnabled(GetWelcomeId()) then exit(false);
        WelcomeNotification.Id := GetWelcomeId();
        WelcomeNotification.Message := WelcomeMsg;
        WelcomeNotification.Scope := NotificationScope::LocalScope;
        WelcomeNotification.AddAction(StartDojoTxt, Codeunit::"DOJ Notifications", 'StartDojo');
        WelcomeNotification.AddAction(DontShowAgainTxt, Codeunit::"DOJ Notifications", 'DisableWelcome');
        WelcomeNotification.Send();
        exit(true);
    end;
    local procedure ShowNextExerciseNotification()
    var
        Exercise: Record "DOJ Exercise";
        MyNotifications: Record "My Notifications";
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
        NextExerciseNotification: Notification;
    begin
        if not MyNotifications.IsEnabled(GetNextExerciseId()) then exit;
        if not DojoMgt.FindNextExercise(Exercise) then exit;
        NextExerciseNotification.Id := GetNextExerciseId();
        NextExerciseNotification.Message := StrSubstNo(NextExerciseMsg, Exercise.Exercise, Exercise.Points, LowerCase(Format(Exercise.Belt)));
        NextExerciseNotification.Scope := NotificationScope::LocalScope;
        NextExerciseNotification.AddAction(TrainNowTxt, Codeunit::"DOJ Notifications", 'TrainNow');
        NextExerciseNotification.AddAction(DontShowAgainTxt, Codeunit::"DOJ Notifications", 'DisableNextExercise');
        NextExerciseNotification.Send();
    end;
    /// <summary>
    /// Action of the notification: opens the setup wizard of the Dojo.
    /// </summary>
    procedure StartDojo(SentNotification: Notification)
    begin
        Page.Run(Page::"DOJ Dojo Setup Wizard");
    end;
    /// <summary>
    /// Action of the notification: opens the next exercise that the user has not passed yet.
    /// </summary>
    procedure TrainNow(SentNotification: Notification)
    var
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
    begin
        DojoMgt.ContinueTraining();
    end;
    procedure DisableWelcome(SentNotification: Notification)
    begin
        Disable(GetWelcomeId(), WelcomeNameTxt, WelcomeDescriptionTxt);
    end;
    procedure DisableNextExercise(SentNotification: Notification)
    begin
        Disable(GetNextExerciseId(), NextExerciseNameTxt, NextExerciseDescriptionTxt);
    end;
    local procedure Disable(NotificationId: Guid; Name: Text[128]; Description: Text)
    var
        MyNotifications: Record "My Notifications";
    begin
        if not MyNotifications.Disable(NotificationId) then MyNotifications.InsertDefault(NotificationId, Name, Description, false);
    end;
    local procedure GetWelcomeId()NotificationId: Guid
    begin
        Evaluate(NotificationId, WelcomeIdTxt);
    end;
    local procedure GetNextExerciseId()NotificationId: Guid
    begin
        Evaluate(NotificationId, NextExerciseIdTxt);
    end;
    [EventSubscriber(ObjectType::Page, Page::"My Notifications", 'OnInitializingNotificationWithDefaultState', '', false, false)]
    local procedure OnInitializingNotificationWithDefaultState()
    var
        MyNotifications: Record "My Notifications";
    begin
        // Listed in My Notifications, where users turn them on or off.
        MyNotifications.InsertDefault(GetWelcomeId(), WelcomeNameTxt, WelcomeDescriptionTxt, true);
        MyNotifications.InsertDefault(GetNextExerciseId(), NextExerciseNameTxt, NextExerciseDescriptionTxt, true);
    end;
}
