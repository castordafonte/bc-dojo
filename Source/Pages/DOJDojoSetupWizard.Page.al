page 88111 "DOJ Dojo Setup Wizard"
{
    Caption = 'Set Up the Dojo', Comment = 'ESP="Configurar el Dojo"';
    PageType = NavigatePage;
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(StandardBanner)
            {
                ShowCaption = false;
                Editable = false;
                Visible = TopBannerVisible and not FinishStepVisible;

                field(MediaResourcesStandard; MediaResourcesStandard."Media Reference")
                {
                    ShowCaption = false;
                    ToolTip = 'Specifies the wizard banner.', Comment = 'ESP="Especifica el banner del asistente."';
                }
            }
            group(FinishedBanner)
            {
                ShowCaption = false;
                Editable = false;
                Visible = TopBannerVisible and FinishStepVisible;

                field(MediaResourcesDone; MediaResourcesDone."Media Reference")
                {
                    ShowCaption = false;
                    ToolTip = 'Specifies the wizard banner.', Comment = 'ESP="Especifica el banner del asistente."';
                }
            }
            group(WelcomeStep)
            {
                ShowCaption = false;
                Visible = WelcomeStepVisible;

                group(WelcomeHeader)
                {
                    Caption = 'Welcome to the Dojo', Comment = 'ESP="Bienvenido al Dojo"';
                    InstructionalText = 'A dojo is a place where you train with your hands, not with theory. Each exercise is a real task in Business Central: you do it on your data and the Dojo checks the result in the tables. No code, no simulator.', Comment = 'ESP="Un dojo es un lugar donde se entrena con las manos, no con teoría. Cada ejercicio es una tarea real de Business Central: la hace sobre sus datos y el Dojo comprueba el resultado en las tablas. Sin código y sin simulador."';
                }
                group(WelcomeLetsGo)
                {
                    Caption = 'Let''s go!', Comment = 'ESP="¡Vamos!"';
                    InstructionalText = 'Choose Next to check that this is the right environment for training.', Comment = 'ESP="Pulse Siguiente para comprobar que este es el entorno adecuado para entrenar."';
                }
            }
            group(EnvironmentStep)
            {
                ShowCaption = false;
                Visible = EnvironmentStepVisible;

                group(EnvironmentHeader)
                {
                    Caption = 'Train Only on a Demo Environment', Comment = 'ESP="Entrene solo en un entorno de demostración"';
                    InstructionalText = 'The Dojo is designed for a Microsoft CDX demo tenant or another demo environment with the CRONUS company. The exercises post real documents, change posting setup and close fiscal years, and none of that can be undone. Never use the Dojo in a customer environment or with real company data.', Comment = 'ESP="El Dojo está pensado para un tenant de demostración CDX de Microsoft u otro entorno de demostración con la empresa CRONUS. Los ejercicios registran documentos reales, cambian la configuración contable y cierran ejercicios contables, y nada de eso se puede deshacer. No use nunca el Dojo en un entorno de cliente ni con datos reales de una empresa."';

                    field(CompanyField; CompanyName())
                    {
                        Caption = 'Company', Comment = 'ESP="Empresa"';
                        ToolTip = 'Specifies the company where you are going to train.', Comment = 'ESP="Especifica la empresa donde va a entrenar."';
                        Editable = false;
                    }
                    field(EnvironmentField; EnvironmentTxt)
                    {
                        Caption = 'Environment', Comment = 'ESP="Entorno"';
                        ToolTip = 'Specifies the Business Central environment where you are going to train.', Comment = 'ESP="Especifica el entorno de Business Central donde va a entrenar."';
                        Editable = false;
                    }
                    field(DemoConfirmedField; DemoConfirmed)
                    {
                        Caption = 'Demo environment', Comment = 'ESP="Entorno de demostración"';
                        ToolTip = 'Specifies that you are in a CDX or other demo environment, and not in a customer environment.', Comment = 'ESP="Especifica que está en un entorno CDX u otro entorno de demostración, y no en un entorno de cliente."';
                    }
                }
            }
            group(BeltsStep)
            {
                ShowCaption = false;
                Visible = BeltsStepVisible;

                group(BeltsHeader)
                {
                    Caption = 'Belts and Points', Comment = 'ESP="Cinturones y puntos"';
                    InstructionalText = 'The exercises are grouped in five belts. Pass all the exercises of a belt, and those of the lower belts, to earn it.', Comment = 'ESP="Los ejercicios se agrupan en cinco cinturones. Supere todos los ejercicios de un cinturón, y los de los cinturones inferiores, para conseguirlo."';
                }
                group(WhiteBelt)
                {
                    Caption = 'White Belt', Comment = 'ESP="Cinturón blanco"';
                    InstructionalText = 'Customers, items and vendors.', Comment = 'ESP="Clientes, productos y proveedores."';
                }
                group(YellowBelt)
                {
                    Caption = 'Yellow Belt', Comment = 'ESP="Cinturón amarillo"';
                    InstructionalText = 'Invoice and post sales and purchases.', Comment = 'ESP="Facturar y registrar ventas y compras."';
                }
                group(OrangeBelt)
                {
                    Caption = 'Orange Belt', Comment = 'ESP="Cinturón naranja"';
                    InstructionalText = 'Payments, credit memos and applications.', Comment = 'ESP="Cobros, abonos y liquidaciones."';
                }
                group(GreenBelt)
                {
                    Caption = 'Green Belt', Comment = 'ESP="Cinturón verde"';
                    InstructionalText = 'Posting groups and VAT setup.', Comment = 'ESP="Grupos contables y configuración de IVA."';
                }
                group(BlackBelt)
                {
                    Caption = 'Black Belt', Comment = 'ESP="Cinturón negro"';
                    InstructionalText = 'Fiscal year close.', Comment = 'ESP="Cierre del ejercicio."';
                }
                group(PointRules)
                {
                    Caption = 'The Points', Comment = 'ESP="Los puntos"';
                    InstructionalText = 'Each exercise gives 10 points in the white belt, 20 in the yellow one and so on up to 50 in the black one. Showing the hint halves them. You can check your work as many times as you need.', Comment = 'ESP="Cada ejercicio da 10 puntos en el cinturón blanco, 20 en el amarillo y así hasta 50 en el negro. Mostrar la pista los reduce a la mitad. Puede comprobar su trabajo tantas veces como necesite."';
                }
            }
            group(FinishStep)
            {
                ShowCaption = false;
                Visible = FinishStepVisible;

                group(ThatsIt)
                {
                    Caption = 'That''s it!', Comment = 'ESP="¡Eso es todo!"';
                    InstructionalText = 'Choose Finish to load the exercises. Type Dojo in the search to come back at any time.', Comment = 'ESP="Pulse Finalizar para cargar los ejercicios. Escriba Dojo en la búsqueda para volver cuando quiera."';

                    field(StartFirstField; StartFirst)
                    {
                        Caption = 'Start the next exercise', Comment = 'ESP="Empezar el siguiente ejercicio"';
                        ToolTip = 'Specifies whether the first exercise you have not passed yet opens when you choose Finish.', Comment = 'ESP="Especifica si al pulsar Finalizar se abre el primer ejercicio que aún no ha superado."';
                    }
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
                    NextStep(true);
                end;
            }
            action(ActionNext)
            {
                Caption = 'Next', Comment = 'ESP="Siguiente"';
                ToolTip = 'Go to the next step.', Comment = 'ESP="Va al paso siguiente."';
                Image = NextRecord;
                InFooterBar = true;
                Enabled = NextEnabled;

                trigger OnAction()
                begin
                    NextStep(false);
                end;
            }
            action(ActionFinish)
            {
                Caption = 'Finish', Comment = 'ESP="Finalizar"';
                ToolTip = 'Load the exercises and close.', Comment = 'ESP="Carga los ejercicios y cierra."';
                Image = Approve;
                InFooterBar = true;
                Enabled = FinishEnabled;

                trigger OnAction()
                begin
                    FinishWizard();
                end;
            }
        }
    }
    var MediaRepositoryDone: Record "Media Repository";
    MediaRepositoryStandard: Record "Media Repository";
    MediaResourcesDone: Record "Media Resources";
    MediaResourcesStandard: Record "Media Resources";
    Step: Option Welcome, Environment, Belts, Finish;
    EnvironmentTxt: Text;
    TopBannerVisible: Boolean;
    WelcomeStepVisible: Boolean;
    EnvironmentStepVisible: Boolean;
    BeltsStepVisible: Boolean;
    FinishStepVisible: Boolean;
    BackEnabled: Boolean;
    NextEnabled: Boolean;
    FinishEnabled: Boolean;
    DemoConfirmed: Boolean;
    StartFirst: Boolean;
    NotConfirmedErr: Label 'Confirm that this is a demo environment without real data. The Dojo must not be used in a customer environment.', Comment = 'ESP="Confirme que este es un entorno de demostración sin datos reales. El Dojo no se debe usar en un entorno de cliente."';
    SandboxLbl: Label '%1 (sandbox)', Comment = 'ESP="%1 (sandbox)", %1 = Environment name';
    ProductionLbl: Label '%1 (production)', Comment = 'ESP="%1 (producción)", %1 = Environment name';
    trigger OnInit()
    begin
        LoadTopBanners();
        StartFirst := true;
    end;
    trigger OnOpenPage()
    var
        EnvironmentInformation: Codeunit "Environment Information";
    begin
        if EnvironmentInformation.IsSandbox() then EnvironmentTxt := StrSubstNo(SandboxLbl, EnvironmentInformation.GetEnvironmentName())
        else
            EnvironmentTxt := StrSubstNo(ProductionLbl, EnvironmentInformation.GetEnvironmentName());
        Step := Step::Welcome;
        ShowStep();
    end;
    local procedure NextStep(Backwards: Boolean)
    begin
        if Backwards then Step -= 1
        else
        begin
            if (Step = Step::Environment) and not DemoConfirmed then Error(NotConfirmedErr);
            Step += 1;
        end;
        ShowStep();
    end;
    local procedure ShowStep()
    begin
        WelcomeStepVisible := Step = Step::Welcome;
        EnvironmentStepVisible := Step = Step::Environment;
        BeltsStepVisible := Step = Step::Belts;
        FinishStepVisible := Step = Step::Finish;
        BackEnabled := Step <> Step::Welcome;
        NextEnabled := Step <> Step::Finish;
        FinishEnabled := Step = Step::Finish;
    end;
    local procedure FinishWizard()
    var
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
        GuidedExperience: Codeunit "DOJ Guided Experience";
    begin
        DojoMgt.LoadExercises();
        GuidedExperience.CompleteSetupWizard();
        // The exercise list stays open behind the exercises, which open in a modal wizard.
        Commit();
        CurrPage.Close();
        Page.Run(Page::"DOJ Exercise List");
        if StartFirst then DojoMgt.ContinueTraining();
    end;
    local procedure LoadTopBanners()
    begin
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) and MediaRepositoryDone.Get('AssistedSetupDone-NoText-400px.png', Format(CurrentClientType())) then
            if MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref") and MediaResourcesDone.Get(MediaRepositoryDone."Media Resources Ref") then TopBannerVisible := MediaResourcesDone."Media Reference".HasValue();
    end;
}
