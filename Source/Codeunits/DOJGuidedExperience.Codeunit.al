codeunit 88103 "DOJ Guided Experience"
{
    var TrainTitleTxt: Label 'Train in the Dojo', Comment = 'ESP="Entrenar en el Dojo"';
    TrainShortTitleTxt: Label 'Dojo exercises', Comment = 'ESP="Ejercicios del Dojo"', MaxLength = 50;
    TrainDescriptionTxt: Label 'Learn Business Central by doing: hands-on exercises checked on your data, with points and belts from white to black.', Comment = 'ESP="Aprenda Business Central haciendo: ejercicios prácticos comprobados sobre sus datos, con puntos y cinturones del blanco al negro."', MaxLength = 1024;
    SetupTitleTxt: Label 'Set up the Dojo', Comment = 'ESP="Configurar el Dojo"';
    SetupShortTitleTxt: Label 'Set up Dojo', Comment = 'ESP="Configurar Dojo"', MaxLength = 50;
    SetupDescriptionTxt: Label 'Learn how the Dojo works, load the exercises and start your first one.', Comment = 'ESP="Conozca cómo funciona el Dojo, cargue los ejercicios y empiece el primero."', MaxLength = 1024;
    HelpUrlTxt: Label 'https://github.com/castordafonte/bc-dojo-training', Locked = true, MaxLength = 250;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Guided Experience", 'OnRegisterAssistedSetup', '', false, false)]
    local procedure OnRegisterAssistedSetup()
    var
        GuidedExperience: Codeunit "Guided Experience";
    begin
        GuidedExperience.InsertAssistedSetup(SetupTitleTxt, SetupShortTitleTxt, SetupDescriptionTxt, 5, ObjectType::Page, Page::"DOJ Dojo Setup Wizard", Enum::"Assisted Setup Group"::"DOJ Dojo", '', Enum::"Video Category"::Uncategorized, HelpUrlTxt);
        GuidedExperience.InsertAssistedSetup(TrainTitleTxt, TrainShortTitleTxt, TrainDescriptionTxt, 10, ObjectType::Page, Page::"DOJ Exercise List", Enum::"Assisted Setup Group"::"DOJ Dojo", '', Enum::"Video Category"::Uncategorized, HelpUrlTxt);
    end;
    procedure CompleteSetupWizard()
    var
        GuidedExperience: Codeunit "Guided Experience";
    begin
        GuidedExperience.CompleteAssistedSetup(ObjectType::Page, Page::"DOJ Dojo Setup Wizard");
    end;
}
