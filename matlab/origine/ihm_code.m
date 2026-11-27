% =========================================================================
% Code de l'interface App Designer (fichier .mlapp d'origine, février–mars 2026)
% Publié pour lecture : le .mlapp lui-même n'est pas publié (il contient des
% images décoratives et la liste des membres du groupe). Changements par
% rapport à l'original : images décoratives et liste des membres retirées,
% noms de la classe et du titre neutralisés. Rien d'autre n'est modifié.
% Ce fichier n'est pas exécutable seul (il lui faut la mise en page du .mlapp).
% Les défauts relevés en 2026 sont décrits dans le README.
% =========================================================================
<![CDATA[classdef IHM_signaux_bruites < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                        matlab.ui.Figure
        TabGroup                        matlab.ui.container.TabGroup
        AccueilleTab                    matlab.ui.container.Tab
        Image2_2                        matlab.ui.control.Image
        CliquericipouravoirlecompterenduenPDFLabel  matlab.ui.control.Label
        Image_17                        matlab.ui.control.Image
        Image_16                        matlab.ui.control.Image
        Image_15                        matlab.ui.control.Image
        Image_14                        matlab.ui.control.Image
        Image3                          matlab.ui.control.Image
        CompterenduButton               matlab.ui.control.Button
        TitreLabel          matlab.ui.control.Label
        Image_13                        matlab.ui.control.Image
        Image_12                        matlab.ui.control.Image
        AccueilleLabel                  matlab.ui.control.Label
        SystmeTab                       matlab.ui.container.Tab
        Image_2                         matlab.ui.control.Image
        Image                           matlab.ui.control.Image
        SystmeLabel                     matlab.ui.control.Label
        p1Slider                        matlab.ui.control.Slider
        p1SliderLabel                   matlab.ui.control.Label
        p0Slider                        matlab.ui.control.Slider
        p0SliderLabel                   matlab.ui.control.Label
        minSpinner                      matlab.ui.control.Spinner
        minSpinnerLabel                 matlab.ui.control.Label
        nomberdepiontSlider             matlab.ui.control.Slider
        nomberdepiontSliderLabel        matlab.ui.control.Label
        maxSpinner                      matlab.ui.control.Spinner
        maxSpinnerLabel                 matlab.ui.control.Label
        ChoixdusystmeButtonGroup        matlab.ui.container.ButtonGroup
        puissanceButton                 matlab.ui.control.RadioButton
        logarithmiqueButton             matlab.ui.control.RadioButton
        exponentielleButton             matlab.ui.control.RadioButton
        linaireButton                   matlab.ui.control.RadioButton
        UIAxes                          matlab.ui.control.UIAxes
        BruitTab                        matlab.ui.container.Tab
        Image_4                         matlab.ui.control.Image
        Image_3                         matlab.ui.control.Image
        TypedebruitButtonGroup          matlab.ui.container.ButtonGroup
        UniformeButton                  matlab.ui.control.RadioButton
        GausienButton                   matlab.ui.control.RadioButton
        BruitLabel                      matlab.ui.control.Label
        NombredepointSlider             matlab.ui.control.Slider
        NombredepointSliderLabel        matlab.ui.control.Label
        carttypeSlider                  matlab.ui.control.Slider
        carttypeLabel                   matlab.ui.control.Label
        MoyenneSlider                   matlab.ui.control.Slider
        MoyenneSliderLabel              matlab.ui.control.Label
        UIAxes2                         matlab.ui.control.UIAxes
        UIAxes3                         matlab.ui.control.UIAxes
        systmebruitTab                  matlab.ui.container.Tab
        Image_7                         matlab.ui.control.Image
        Image_5                         matlab.ui.control.Image
        systmebruitLabel                matlab.ui.control.Label
        ChoixdumodleButtonGroup         matlab.ui.container.ButtonGroup
        puissanceButton_2               matlab.ui.control.RadioButton
        logarithmiqueButton_2           matlab.ui.control.RadioButton
        exponentielleButton_2           matlab.ui.control.RadioButton
        linaireButton_2                 matlab.ui.control.RadioButton
        UIAxes4                         matlab.ui.control.UIAxes
        ExtractionTab                   matlab.ui.container.Tab
        Image2                          matlab.ui.control.Image
        Image_9                         matlab.ui.control.Image
        Image_8                         matlab.ui.control.Image
        CoefficientdedterminationLabel  matlab.ui.control.Label
        REditField                      matlab.ui.control.EditField
        REditFieldLabel                 matlab.ui.control.Label
        Label                           matlab.ui.control.Label
        estimEditField                  matlab.ui.control.EditField
        estimEditFieldLabel             matlab.ui.control.Label
        OrdonnlorgineLabel              matlab.ui.control.Label
        b0b0EditField                   matlab.ui.control.EditField
        b0b0EditFieldLabel              matlab.ui.control.Label
        b1b1EditField                   matlab.ui.control.EditField
        b1b1EditFieldLabel              matlab.ui.control.Label
        PenteLabel                      matlab.ui.control.Label
        ExtractionLabel                 matlab.ui.control.Label
        OptionTab                       matlab.ui.container.Tab
        ImprimelesgraphesenPDFLabel     matlab.ui.control.Label
        FichiercvsLabel                 matlab.ui.control.Label
        Image2_3                        matlab.ui.control.Image
        ImprimerenmodeimporterunfichiercvsButton  matlab.ui.control.Button
        ImprimerButton                  matlab.ui.control.Button
        ImporterunfichiercvsButton      matlab.ui.control.Button
        Image_11                        matlab.ui.control.Image
        Image_10                        matlab.ui.control.Image
        OptionLabel                     matlab.ui.control.Label
        ProblmeLabel                    matlab.ui.control.Label
        ExporterunfichiercvsButton      matlab.ui.control.Button
        DebugButton                     matlab.ui.control.Button
    end

    
    properties (Access = private)
        x_data
        bruit
        x_import
        y_import
        y_total_import
        bruit_import
        R2_import
        useCSV = false
    end


    % Callbacks that handle component events
    methods (Access = private)

        % Value changing function: p1Slider
        function p1SliderValueChanging(app, event)
            app.updateAll();
            
            
        end

        % Value changing function: p0Slider
        function p0SliderValueChanging(app, event)
            app.updateAll();
            


            
        end

        % Value changed function: nomberdepiontSlider
        function nomberdepiontSliderValueChanged(app, event)
            app.updateAll();
            

            
        end

        % Value changed function: minSpinner
        function minSpinnerValueChanged(app, event)
            app.updateAll();
            
        end

        % Selection changed function: ChoixdusystmeButtonGroup
        function ChoixdusystmeButtonGroupSelectionChanged(app, event)
            app.updateAll();
            
        end

        % Value changed function: maxSpinner
        function maxSpinnerValueChanged(app, event)
            app.updateAll();
            
        end

        % Value changed function: MoyenneSlider
        function MoyenneSliderValueChanged(app, event)
            app.updateAll();
            
        end

        % Value changing function: MoyenneSlider
        function MoyenneSliderValueChanging(app, event)
            app.MoyenneSlider.Value = event.Value;
            app.updateAll();
            
        end

        % Value changed function: NombredepointSlider
        function NombredepointSliderValueChanged(app, event)
            app.updateAll();
            
        end

        % Value changing function: NombredepointSlider
        function NombredepointSliderValueChanging(app, event)
            app.NombredepointSlider.Value = event.Value;
            app.updateAll();
            
        end

        % Value changed function: carttypeSlider
        function carttypeSliderValueChanged(app, event)
            app.carttypeSlider.Value = event.Value;
            app.updateAll();
            
        end

        % Value changing function: carttypeSlider
        function carttypeSliderValueChanging(app, event)
            app.updateAll();
            
        end

        % Selection changed function: TypedebruitButtonGroup
        function TypedebruitButtonGroupSelectionChanged(app, event)
            app.updateAll();
            
        end

        % Button down function: UIAxes4
        function UIAxes4ButtonDown(app, event)
            app.updateAll();

        end

        % Selection changed function: ChoixdumodleButtonGroup
        function ChoixdumodleButtonGroupSelectionChanged(app, event)
            app.updateAll();
        end

        % Button down function: UIFigure
        function updateAll(app, event)
            app.refreshApp();
        end
        		function refreshApp(app)
                if app.useCSV

                    x = app.x_import;
                    y_sys = app.y_import;
                    bruit_vect = app.bruit_import;
                    y_total = app.y_total_import;
                    n_points = numel(x);

                else

                
				    % ===== 1) Axe X =====
				    x = linspace(0.1,10,200);  % 0.1 pour éviter log(0)
				    n_points = numel(x);       % nombre de points pour le bruit = taille de x

				    % ===== 2) Paramètres =====
				    p0 = app.p0Slider.Value;
				    p1 = app.p1Slider.Value;
				    sigma = app.carttypeSlider.Value;
                end

				% ===== 3) Type de fonction (Système réel) =====
				type_fct = 1; % linéaire par défaut
				if ~isempty(app.ChoixdusystmeButtonGroup.SelectedObject)
					txt = lower(app.ChoixdusystmeButtonGroup.SelectedObject.Text);
					switch txt
						case 'linéaire'
							type_fct = 1;
						case 'logarithmique'
							type_fct = 2;
						case 'exponentielle'
							type_fct = 3;
						case 'puissance'
							type_fct = 4;
					end
				end

				% ===== 4) Système réel =====
				if ~app.useCSV
                    y_sys = simu_sys(x,type_fct,p0,p1);
                end

				cla(app.UIAxes)
				plot(app.UIAxes,x,y_sys,'b','LineWidth',2)
				grid(app.UIAxes,'on')
				title(app.UIAxes,'Système réel')

				% ===== 5) Bruit =====
				type_bruit = 1; % Gaussien par défaut
				if ~isempty(app.TypedebruitButtonGroup.SelectedObject)
					txt_bruit = lower(app.TypedebruitButtonGroup.SelectedObject.Text);
					switch txt_bruit
						case 'gausien'
							type_bruit = 1;
						case 'uniforme'
							type_bruit = 2;
					end
				end

				mu = app.MoyenneSlider.Value;
				if ~app.useCSV
                    mu = app.MoyenneSlider.Value;
                    bruit_vect = mu + bruit(n_points, sigma, type_bruit);
                end

				% ===== 6) Système + Bruit =====
				y_total = y_sys + bruit_vect;

				% Mettre à jour les propriétés internes pour debug et réutilisation
				app.x_data = x;
				app.bruit  = bruit_vect;

				% ===== 7) Estimation automatique =====
				[~, stats] = analyse_automatique(x, y_total, false, []);

				% Meilleur modèle automatique
				[~, idx_auto] = max(stats.Score_R2);
				type_est = idx_auto;

				% Vérifier le choix manuel du modèle via ButtonGroup
				if ~isempty(app.ChoixdumodleButtonGroup.SelectedObject)
					txt = lower(app.ChoixdumodleButtonGroup.SelectedObject.Text);
					switch txt
						case 'linéaire'
							type_est = 1;
						case 'logarithmique'
							type_est = 2;
						case 'exponentielle'
							type_est = 3;
						case 'puissance'
							type_est = 4;
						otherwise
							type_est = idx_auto;
					end
				end

				% Paramètres estimés
				p0_est = stats.P0_Estime(type_est);
				p1_est = stats.P1_Estime(type_est);

				% Système estimé
				y_estime = simu_sys(x, type_est, p0_est, p1_est);

				% ===== 8) Tracé Système estimé + Système + Bruit =====
				cla(app.UIAxes4)
				hold(app.UIAxes4,'on')
				plot(app.UIAxes4,x,y_estime,'b--','LineWidth',1.5)
				plot(app.UIAxes4,x,y_total,'k.','MarkerSize',12)
				grid(app.UIAxes4,'on')
				legend(app.UIAxes4,{'Système estimé','Système + Bruit'})
				title(app.UIAxes4,'Analyse du modèle')
				hold(app.UIAxes4,'off')

				% ===== 9) Mise à jour des champs d'extraction =====
				app.REditField.Value  = num2str(stats.Score_R2(type_est),4);
				app.b0b0EditField.Value = num2str(p0_est,4);
				app.b1b1EditField.Value = num2str(p1_est,4);
				if app.useCSV
                    app.estimEditField.Value = '-';
                else
                    app.estimEditField.Value = num2str(sigma,4);
                end

				% ===== 10) Affichage du bruit dans IHM =====
                if app.useCSV

                        % Affichage  du bruit importé
                    cla(app.UIAxes3)
                    plot(app.UIAxes3, x, bruit_vect, 'r')
                    title(app.UIAxes3, 'Bruit importé')
                    grid(app.UIAxes3,'on')

                else

                    % Affichage bruit simulé
                     bruit(n_points, sigma, type_bruit, app.UIAxes3, app.UIAxes2);

                end			
        end

        % Button pushed function: ExporterunfichiercvsButton
        function ExporterunfichiercvsButtonPushed(app, event)
        % Vérifie que les données existent
			if isempty(app.x_data) || isempty(app.bruit)
				uialert(app.UIFigure,'Aucune donnée disponible pour export','Erreur');
				return
			end

			% Récupération du type de fonction directement dans le callback
			if ~isempty(app.ChoixdusystmeButtonGroup.SelectedObject)
				txt = lower(app.ChoixdusystmeButtonGroup.SelectedObject.Text);
				switch txt
					case 'linéaire'
						type_fct = 1;
					case 'logarithmique'
						type_fct = 2;
					case 'exponentielle'
						type_fct = 3;
					case 'puissance'
						type_fct = 4;
					otherwise
						type_fct = 1;
				end
			else
				type_fct = 1;
			end

			% Calcul des données
			x          = app.x_data(:);
			y_sys      = simu_sys(x, type_fct, app.p0Slider.Value, app.p1Slider.Value);
			bruit_vect = app.bruit(:);
			y_total    = y_sys + bruit_vect;

			% Création du tableau CSV
			T = table(x, y_sys, bruit_vect, y_total, ...
				'VariableNames', {'X','Systeme','Bruit','Systeme_plus_Bruit'});

			% Sauvegarde
			[file,path] = uiputfile('*.csv','Sauvegarder CSV');
			if isequal(file,0)
				return
			end
			writetable(T, fullfile(path,file));

			% Confirmation
			uialert(app.UIFigure,['Fichier CSV sauvegardé : ' fullfile(path,file)], 'Succès');

        
		    
	
        end

        % Button pushed function: DebugButton
        function DebugButtonPushed2(app, event)
            if isempty(app.x_data) || isempty(app.bruit)
					uialert(app.UIFigure,'Aucune donnée disponible pour debug','Erreur');
					return
				end

				% Affichage console
				disp('==== Debug IHM ====')
				disp(['Nombre de points : ' num2str(numel(app.x_data))])
				disp(['p0 Slider : ' num2str(app.p0Slider.Value)])
				disp(['p1 Slider : ' num2str(app.p1Slider.Value)])
				disp(['Sigma : ' num2str(app.carttypeSlider.Value)])
				disp(['Type de système : ' char(app.ChoixdusystmeButtonGroup.SelectedObject.Text)])
				disp(['Type de bruit : ' char(app.TypedebruitButtonGroup.SelectedObject.Text)])
				disp(['R² estimé : ' app.REditField.Value])

				% ===== Créer figure avec tab group =====
				f = figure('Name','Debug - Système + Bruit','NumberTitle','off','Position',[200 200 900 600]);
				tg = uitabgroup(f);

				% ===== Tab 1 : Système réel =====
				tab1 = uitab(tg,'Title','Système réel');
				ax1 = axes(tab1);
				y_sys = simu_sys(app.x_data, getTypeSysteme(app), app.p0Slider.Value, app.p1Slider.Value);
				plot(ax1, app.x_data, y_sys, 'b','LineWidth',2)
				grid(ax1,'on')
				title(ax1,'Système réel')
				xlabel(ax1,'X'); ylabel(ax1,'Y')

				% ===== Tab 2 : Bruit =====
				tab2 = uitab(tg,'Title','Bruit')
				ax2 = axes(tab2);
				plot(ax2, app.x_data, app.bruit, 'r.-')
				grid(ax2,'on')
				title(ax2,'Signal de Bruit')
				xlabel(ax2,'X'); ylabel(ax2,'Bruit')

				% ===== Tab 3 : Système + Bruit avec estimation =====
				tab3 = uitab(tg,'Title','Système + Bruit / Estimation');
				ax3 = axes(tab3);
				hold(ax3,'on')
				y_total = y_sys + app.bruit;
				plot(ax3, app.x_data, y_total, 'k.','MarkerSize',12)
				% Estimation automatique
				[~, stats] = analyse_automatique(app.x_data, y_total, false, []);
				[~, idx_auto] = max(stats.Score_R2);
				y_estime = simu_sys(app.x_data, idx_auto, stats.P0_Estime(idx_auto), stats.P1_Estime(idx_auto));
				plot(ax3, app.x_data, y_estime, 'b--','LineWidth',1.5)
				grid(ax3,'on')
				title(ax3,['Système + Bruit / Estimation, R² = ' num2str(stats.Score_R2(idx_auto),3)])
				xlabel(ax3,'X'); ylabel(ax3,'Signal total')
				legend(ax3,{'Système + Bruit','Système estimé'})
				hold(ax3,'off')

				% Confirmation
				uialert(app.UIFigure,'Debug effectué : voir console et figure','Debug');
			end

			% ===== Helper function pour récupérer le type de système =====
			function type = getTypeSysteme(app)
				txt = lower(app.ChoixdusystmeButtonGroup.SelectedObject.Text);
				switch txt
					case 'linéaire'
						type = 1;
					case 'logarithmique'
						type = 2;
					case 'exponentielle'
						type = 3;
					case 'puissance'
						type = 4;
					otherwise
						type = 1;
				end
			
        end

        % Button pushed function: ImporterunfichiercvsButton
        function ImporterunfichiercvsButtonPushed(app, event)
        [file,path] = uigetfile('*.csv','Sélectionner un fichier CSV');

        if isequal(file,0)
            return
        end

        T = readtable(fullfile(path,file));

        % Vérification minimale
        if ~all(ismember({'X','Systeme','Bruit','Systeme_plus_Bruit'}, ...
                T.Properties.VariableNames))
            uialert(app.UIFigure, ...
                'Format CSV incorrect. Colonnes attendues : X, Système, Bruit, Systeme_plus_Bruit', ...
                'Erreur import');
            return
        end

        % Stockage dans les propriétés privées
        app.x_import = T.X;
        app.y_import = T.Systeme;
        app.bruit_import = T.Bruit;
        app.y_total_import = T.Systeme_plus_Bruit;

        app.useCSV = true;

        % Mise à jour affichage
        app.refreshApp();

        uialert(app.UIFigure,'Fichier importé avec succès','Import réussi');
        end

        % Button pushed function: ImprimerButton
        function ImprimerButtonPushed(app, event)
            % Sélectionner le fichier PDF à créer
			[file, path] = uiputfile('*.pdf', 'Enregistrer PDF');
			if isequal(file,0)
						return; % l'utilisateur annule
			end
			pdfFile = fullfile(path, file);

			% Créer une figure invisible pour composer les courbes
			fig = figure('Visible','off');

			% ==== 1) Système réel ====
			ax1 = subplot(2,2,1);
			copyobj(allchild(app.UIAxes), ax1); % copie les courbes de UIAxes
			axes(ax1); % activer l'axe pour les commandes
			title('Système réel');
			xlabel('X'); ylabel('Réponse du système');
			grid on;

			% ==== 2) Bruit ====
			ax2 = subplot(2,2,2);
			copyobj(allchild(app.UIAxes3), ax2);
			axes(ax2);
			title('Bruit');
			xlabel('X'); ylabel('Amplitude du bruit');
			grid on;

			% ==== 3) Distribution du bruit ====
			ax3 = subplot(2,2,3);
			copyobj(allchild(app.UIAxes2), ax3);
			axes(ax3);
			title('Distribution : Gaussien');
			xlabel('Valeur du bruit'); ylabel('Fréquence');
			grid on;

			% ==== 4) Système + bruit / estimation ====
			ax4 = subplot(2,2,4);
			copyobj(allchild(app.UIAxes4), ax4);
			axes(ax4);
			title('Système + bruit / estimation');
			xlabel('X'); ylabel('Signal total');
			grid on;

			% Exporter en PDF
			set(fig, 'PaperPositionMode', 'auto'); % s'assure que tout rentre dans la page
			print(fig, pdfFile, '-dpdf', '-bestfit');

			% Fermer la figure temporaire
			close(fig);

			% Confirmation
			uialert(app.UIFigure, ['PDF créé avec succès : ' pdfFile], 'Succès');

        end

        % Button pushed function: ImprimerenmodeimporterunfichiercvsButton
        function ImprimerenmodeimporterunfichiercvsButtonPushed(app, event)
            % Sélectionner le fichier PDF à créer
			[file, path] = uiputfile('*.pdf', 'Enregistrer PDF');
			if isequal(file,0)
						return; % l'utilisateur annule
			end
			pdfFile = fullfile(path, file);

			% Créer une figure invisible pour composer les courbes
			fig = figure('Visible','off');

			% ==== 1) Système réel ====
			ax1 = subplot(3,1,1); % 3 lignes, 1 colonne, premier plot
			copyobj(allchild(app.UIAxes), ax1); % copie les courbes de UIAxes
			axes(ax1); % activer l'axe pour les commandes
			title('Système réel');
			xlabel('X'); ylabel('Réponse du système');
			grid on;

			% ==== 2) Bruit ====
			ax2 = subplot(3,1,2); % deuxième plot
			copyobj(allchild(app.UIAxes3), ax2);
			axes(ax2);
			title('Bruit');
			xlabel('X'); ylabel('Amplitude du bruit');
			grid on;

			% ==== 3) Système + bruit / estimation ====
			ax3 = subplot(3,1,3); % troisième plot
			copyobj(allchild(app.UIAxes4), ax3);
			axes(ax3);
			title('Système + bruit / estimation');
			xlabel('X'); ylabel('Signal total');
			grid on;

			% Exporter en PDF
			set(fig, 'PaperPositionMode', 'auto'); % s'assure que tout rentre dans la page
			print(fig, pdfFile, '-dpdf', '-bestfit');

			% Fermer la figure temporaire
			close(fig);

			% Confirmation
			uialert(app.UIFigure, ['PDF créé avec succès : ' pdfFile], 'Succès');
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Get the file path for locating images
            pathToMLAPP = fileparts(mfilename('fullpath'));

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';
            app.UIFigure.ButtonDownFcn = createCallbackFcn(app, @updateAll, true);

            % Create TabGroup
            app.TabGroup = uitabgroup(app.UIFigure);
            app.TabGroup.Position = [2 1 640 480];

            % Create AccueilleTab
            app.AccueilleTab = uitab(app.TabGroup);
            app.AccueilleTab.Title = 'Accueille';
            app.AccueilleTab.BackgroundColor = [1 0.851 0.851];

            % Create AccueilleLabel
            app.AccueilleLabel = uilabel(app.AccueilleTab);
            app.AccueilleLabel.FontSize = 36;
            app.AccueilleLabel.FontWeight = 'bold';
            app.AccueilleLabel.Position = [251 398 163 47];
            app.AccueilleLabel.Text = 'Accueille';

            % Create Image_12
            app.Image_12 = uiimage(app.AccueilleTab);
            app.Image_12.Position = [194 400 64 50];
            % app.Image_12.ImageSource : image décorative retirée de la version publiée

            % Create Image_13
            app.Image_13 = uiimage(app.AccueilleTab);
            app.Image_13.Position = [400 401 64 50];
            % app.Image_13.ImageSource : image décorative retirée de la version publiée

            % Create TitreLabel
            app.TitreLabel = uilabel(app.AccueilleTab);
            app.TitreLabel.FontSize = 36;
            app.TitreLabel.FontWeight = 'bold';
            app.TitreLabel.Position = [144 344 379 47];
            app.TitreLabel.Text = 'IHM';

            % Create CompterenduButton
            app.CompterenduButton = uibutton(app.AccueilleTab, 'push');
            app.CompterenduButton.BackgroundColor = [0.8588 0.6 0.6];
            app.CompterenduButton.Position = [381 132 100 23];
            app.CompterenduButton.Text = 'Compte rendu';


            % Create Image3
            app.Image3 = uiimage(app.AccueilleTab);
            app.Image3.Position = [28 -41 203 174];
            % app.Image3.ImageSource : image décorative retirée de la version publiée

            % Create Image_14
            app.Image_14 = uiimage(app.AccueilleTab);
            app.Image_14.Position = [4 222 40 24];
            % app.Image_14.ImageSource : image décorative retirée de la version publiée

            % Create Image_15
            app.Image_15 = uiimage(app.AccueilleTab);
            app.Image_15.Position = [4 189 40 24];
            % app.Image_15.ImageSource : image décorative retirée de la version publiée

            % Create Image_16
            app.Image_16 = uiimage(app.AccueilleTab);
            app.Image_16.Position = [4 155 40 24];
            % app.Image_16.ImageSource : image décorative retirée de la version publiée

            % Create Image_17
            app.Image_17 = uiimage(app.AccueilleTab);
            app.Image_17.Position = [4 122 40 24];
            % app.Image_17.ImageSource : image décorative retirée de la version publiée

            % Create CliquericipouravoirlecompterenduenPDFLabel
            app.CliquericipouravoirlecompterenduenPDFLabel = uilabel(app.AccueilleTab);
            app.CliquericipouravoirlecompterenduenPDFLabel.FontSize = 16;
            app.CliquericipouravoirlecompterenduenPDFLabel.FontWeight = 'bold';
            app.CliquericipouravoirlecompterenduenPDFLabel.Position = [343 159 187 84];
            app.CliquericipouravoirlecompterenduenPDFLabel.Text = {'  Cliquer ici pour avoir'; 'le compte rendu en PDF'};

            % Create Image2_2
            app.Image2_2 = uiimage(app.AccueilleTab);
            app.Image2_2.ScaleMethod = 'scaledown';
            app.Image2_2.HorizontalAlignment = 'left';
            app.Image2_2.Position = [541 -214 679 885];
            % app.Image2_2.ImageSource : image décorative retirée de la version publiée

            % Create SystmeTab
            app.SystmeTab = uitab(app.TabGroup);
            app.SystmeTab.Title = 'Système';
            app.SystmeTab.BackgroundColor = [1 0.851 0.851];

            % Create UIAxes
            app.UIAxes = uiaxes(app.SystmeTab);
            title(app.UIAxes, 'système')
            xlabel(app.UIAxes, 'X')
            ylabel(app.UIAxes, 'Réponse du système')
            zlabel(app.UIAxes, 'Z')
            app.UIAxes.FontWeight = 'bold';
            app.UIAxes.Position = [229 124 404 249];

            % Create ChoixdusystmeButtonGroup
            app.ChoixdusystmeButtonGroup = uibuttongroup(app.SystmeTab);
            app.ChoixdusystmeButtonGroup.SelectionChangedFcn = createCallbackFcn(app, @ChoixdusystmeButtonGroupSelectionChanged, true);
            app.ChoixdusystmeButtonGroup.Title = 'Choix du système';
            app.ChoixdusystmeButtonGroup.BackgroundColor = [0.8588 0.6 0.6];
            app.ChoixdusystmeButtonGroup.FontWeight = 'bold';
            app.ChoixdusystmeButtonGroup.Position = [28 228 171 116];

            % Create linaireButton
            app.linaireButton = uiradiobutton(app.ChoixdusystmeButtonGroup);
            app.linaireButton.Text = 'linéaire';
            app.linaireButton.FontWeight = 'bold';
            app.linaireButton.Position = [11 70 64 22];
            app.linaireButton.Value = true;

            % Create exponentielleButton
            app.exponentielleButton = uiradiobutton(app.ChoixdusystmeButtonGroup);
            app.exponentielleButton.Text = 'exponentielle';
            app.exponentielleButton.FontWeight = 'bold';
            app.exponentielleButton.Position = [11 48 99 22];

            % Create logarithmiqueButton
            app.logarithmiqueButton = uiradiobutton(app.ChoixdusystmeButtonGroup);
            app.logarithmiqueButton.Text = 'logarithmique';
            app.logarithmiqueButton.FontWeight = 'bold';
            app.logarithmiqueButton.Position = [11 26 101 22];

            % Create puissanceButton
            app.puissanceButton = uiradiobutton(app.ChoixdusystmeButtonGroup);
            app.puissanceButton.Text = 'puissance';
            app.puissanceButton.FontWeight = 'bold';
            app.puissanceButton.Position = [11 5 81 22];

            % Create maxSpinnerLabel
            app.maxSpinnerLabel = uilabel(app.SystmeTab);
            app.maxSpinnerLabel.BackgroundColor = [0.8588 0.6 0.6];
            app.maxSpinnerLabel.HorizontalAlignment = 'right';
            app.maxSpinnerLabel.FontWeight = 'bold';
            app.maxSpinnerLabel.Position = [460 80 29 22];
            app.maxSpinnerLabel.Text = 'max';

            % Create maxSpinner
            app.maxSpinner = uispinner(app.SystmeTab);
            app.maxSpinner.ValueChangedFcn = createCallbackFcn(app, @maxSpinnerValueChanged, true);
            app.maxSpinner.FontWeight = 'bold';
            app.maxSpinner.BackgroundColor = [0.8588 0.6 0.6];
            app.maxSpinner.Position = [504 80 100 22];

            % Create nomberdepiontSliderLabel
            app.nomberdepiontSliderLabel = uilabel(app.SystmeTab);
            app.nomberdepiontSliderLabel.HorizontalAlignment = 'right';
            app.nomberdepiontSliderLabel.FontWeight = 'bold';
            app.nomberdepiontSliderLabel.Position = [271 39 99 22];
            app.nomberdepiontSliderLabel.Text = 'nomber de piont';

            % Create nomberdepiontSlider
            app.nomberdepiontSlider = uislider(app.SystmeTab);
            app.nomberdepiontSlider.ValueChangedFcn = createCallbackFcn(app, @nomberdepiontSliderValueChanged, true);
            app.nomberdepiontSlider.FontWeight = 'bold';
            app.nomberdepiontSlider.Position = [392 48 150 3];

            % Create minSpinnerLabel
            app.minSpinnerLabel = uilabel(app.SystmeTab);
            app.minSpinnerLabel.BackgroundColor = [0.8588 0.6 0.6];
            app.minSpinnerLabel.HorizontalAlignment = 'right';
            app.minSpinnerLabel.FontWeight = 'bold';
            app.minSpinnerLabel.Position = [277 80 26 22];
            app.minSpinnerLabel.Text = 'min';

            % Create minSpinner
            app.minSpinner = uispinner(app.SystmeTab);
            app.minSpinner.ValueChangedFcn = createCallbackFcn(app, @minSpinnerValueChanged, true);
            app.minSpinner.FontWeight = 'bold';
            app.minSpinner.BackgroundColor = [0.8588 0.6 0.6];
            app.minSpinner.Position = [318 80 100 22];

            % Create p0SliderLabel
            app.p0SliderLabel = uilabel(app.SystmeTab);
            app.p0SliderLabel.HorizontalAlignment = 'right';
            app.p0SliderLabel.FontWeight = 'bold';
            app.p0SliderLabel.Position = [13 175 25 22];
            app.p0SliderLabel.Text = 'p0';

            % Create p0Slider
            app.p0Slider = uislider(app.SystmeTab);
            app.p0Slider.ValueChangingFcn = createCallbackFcn(app, @p0SliderValueChanging, true);
            app.p0Slider.FontWeight = 'bold';
            app.p0Slider.Position = [60 184 150 3];

            % Create p1SliderLabel
            app.p1SliderLabel = uilabel(app.SystmeTab);
            app.p1SliderLabel.HorizontalAlignment = 'right';
            app.p1SliderLabel.FontWeight = 'bold';
            app.p1SliderLabel.Position = [13 121 25 22];
            app.p1SliderLabel.Text = 'p1';

            % Create p1Slider
            app.p1Slider = uislider(app.SystmeTab);
            app.p1Slider.ValueChangingFcn = createCallbackFcn(app, @p1SliderValueChanging, true);
            app.p1Slider.FontWeight = 'bold';
            app.p1Slider.Position = [60 130 150 3];

            % Create SystmeLabel
            app.SystmeLabel = uilabel(app.SystmeTab);
            app.SystmeLabel.FontSize = 36;
            app.SystmeLabel.FontWeight = 'bold';
            app.SystmeLabel.Position = [257 400 153 47];
            app.SystmeLabel.Text = 'Système';

            % Create Image
            app.Image = uiimage(app.SystmeTab);
            app.Image.Position = [194 400 64 50];
            % app.Image.ImageSource : image décorative retirée de la version publiée

            % Create Image_2
            app.Image_2 = uiimage(app.SystmeTab);
            app.Image_2.Position = [410 401 52 49];
            % app.Image_2.ImageSource : image décorative retirée de la version publiée

            % Create BruitTab
            app.BruitTab = uitab(app.TabGroup);
            app.BruitTab.Title = 'Bruit';
            app.BruitTab.BackgroundColor = [1 0.851 0.851];

            % Create UIAxes3
            app.UIAxes3 = uiaxes(app.BruitTab);
            title(app.UIAxes3, 'Signal du Bruit Gaussien')
            xlabel(app.UIAxes3, 'X')
            ylabel(app.UIAxes3, 'Amplitude du bruit')
            zlabel(app.UIAxes3, 'Z')
            app.UIAxes3.Position = [289 1 344 216];

            % Create UIAxes2
            app.UIAxes2 = uiaxes(app.BruitTab);
            title(app.UIAxes2, 'Distribution : Gaussien')
            xlabel(app.UIAxes2, 'Valeur du bruit')
            ylabel(app.UIAxes2, 'Fréquence')
            zlabel(app.UIAxes2, 'Z')
            app.UIAxes2.Position = [289 218 344 233];

            % Create MoyenneSliderLabel
            app.MoyenneSliderLabel = uilabel(app.BruitTab);
            app.MoyenneSliderLabel.HorizontalAlignment = 'right';
            app.MoyenneSliderLabel.FontWeight = 'bold';
            app.MoyenneSliderLabel.Position = [39 195 57 22];
            app.MoyenneSliderLabel.Text = 'Moyenne';

            % Create MoyenneSlider
            app.MoyenneSlider = uislider(app.BruitTab);
            app.MoyenneSlider.ValueChangedFcn = createCallbackFcn(app, @MoyenneSliderValueChanged, true);
            app.MoyenneSlider.ValueChangingFcn = createCallbackFcn(app, @MoyenneSliderValueChanging, true);
            app.MoyenneSlider.FontWeight = 'bold';
            app.MoyenneSlider.Position = [118 204 150 3];

            % Create carttypeLabel
            app.carttypeLabel = uilabel(app.BruitTab);
            app.carttypeLabel.HorizontalAlignment = 'right';
            app.carttypeLabel.FontWeight = 'bold';
            app.carttypeLabel.Position = [21 133 75 22];
            app.carttypeLabel.Text = 'Écart type σ';

            % Create carttypeSlider
            app.carttypeSlider = uislider(app.BruitTab);
            app.carttypeSlider.ValueChangedFcn = createCallbackFcn(app, @carttypeSliderValueChanged, true);
            app.carttypeSlider.ValueChangingFcn = createCallbackFcn(app, @carttypeSliderValueChanging, true);
            app.carttypeSlider.FontWeight = 'bold';
            app.carttypeSlider.Position = [118 142 150 3];

            % Create NombredepointSliderLabel
            app.NombredepointSliderLabel = uilabel(app.BruitTab);
            app.NombredepointSliderLabel.HorizontalAlignment = 'right';
            app.NombredepointSliderLabel.FontWeight = 'bold';
            app.NombredepointSliderLabel.Position = [-4 71 100 22];
            app.NombredepointSliderLabel.Text = 'Nombre de point';

            % Create NombredepointSlider
            app.NombredepointSlider = uislider(app.BruitTab);
            app.NombredepointSlider.ValueChangedFcn = createCallbackFcn(app, @NombredepointSliderValueChanged, true);
            app.NombredepointSlider.ValueChangingFcn = createCallbackFcn(app, @NombredepointSliderValueChanging, true);
            app.NombredepointSlider.FontWeight = 'bold';
            app.NombredepointSlider.Position = [118 80 150 3];

            % Create BruitLabel
            app.BruitLabel = uilabel(app.BruitTab);
            app.BruitLabel.FontSize = 36;
            app.BruitLabel.FontWeight = 'bold';
            app.BruitLabel.Position = [105 390 89 47];
            app.BruitLabel.Text = 'Bruit';

            % Create TypedebruitButtonGroup
            app.TypedebruitButtonGroup = uibuttongroup(app.BruitTab);
            app.TypedebruitButtonGroup.SelectionChangedFcn = createCallbackFcn(app, @TypedebruitButtonGroupSelectionChanged, true);
            app.TypedebruitButtonGroup.BorderColor = [0.149 0.149 0.149];
            app.TypedebruitButtonGroup.HighlightColor = [0.149 0.149 0.149];
            app.TypedebruitButtonGroup.Title = 'Type de bruit';
            app.TypedebruitButtonGroup.BackgroundColor = [0.8588 0.6 0.6];
            app.TypedebruitButtonGroup.FontWeight = 'bold';
            app.TypedebruitButtonGroup.Position = [66 254 175 106];

            % Create GausienButton
            app.GausienButton = uiradiobutton(app.TypedebruitButtonGroup);
            app.GausienButton.Text = 'Gausien';
            app.GausienButton.FontWeight = 'bold';
            app.GausienButton.Position = [11 60 69 22];
            app.GausienButton.Value = true;

            % Create UniformeButton
            app.UniformeButton = uiradiobutton(app.TypedebruitButtonGroup);
            app.UniformeButton.Text = 'Uniforme';
            app.UniformeButton.FontWeight = 'bold';
            app.UniformeButton.Position = [11 38 75 22];

            % Create Image_3
            app.Image_3 = uiimage(app.BruitTab);
            app.Image_3.Position = [50 390 64 50];
            % app.Image_3.ImageSource : image décorative retirée de la version publiée

            % Create Image_4
            app.Image_4 = uiimage(app.BruitTab);
            app.Image_4.Position = [183 390 64 50];
            % app.Image_4.ImageSource : image décorative retirée de la version publiée

            % Create systmebruitTab
            app.systmebruitTab = uitab(app.TabGroup);
            app.systmebruitTab.Title = 'système + bruit';
            app.systmebruitTab.BackgroundColor = [1 0.851 0.851];

            % Create UIAxes4
            app.UIAxes4 = uiaxes(app.systmebruitTab);
            title(app.UIAxes4, 'Analyse du modèle ')
            xlabel(app.UIAxes4, 'X')
            ylabel(app.UIAxes4, 'Signal total')
            zlabel(app.UIAxes4, 'Z')
            app.UIAxes4.FontWeight = 'bold';
            app.UIAxes4.ButtonDownFcn = createCallbackFcn(app, @UIAxes4ButtonDown, true);
            app.UIAxes4.Position = [13 57 606 342];

            % Create ChoixdumodleButtonGroup
            app.ChoixdumodleButtonGroup = uibuttongroup(app.systmebruitTab);
            app.ChoixdumodleButtonGroup.SelectionChangedFcn = createCallbackFcn(app, @ChoixdumodleButtonGroupSelectionChanged, true);
            app.ChoixdumodleButtonGroup.Title = 'Choix du modèle';
            app.ChoixdumodleButtonGroup.BackgroundColor = [0.8588 0.6 0.6];
            app.ChoixdumodleButtonGroup.FontWeight = 'bold';
            app.ChoixdumodleButtonGroup.Position = [39 5 566 49];

            % Create linaireButton_2
            app.linaireButton_2 = uiradiobutton(app.ChoixdumodleButtonGroup);
            app.linaireButton_2.Text = 'linéaire';
            app.linaireButton_2.FontWeight = 'bold';
            app.linaireButton_2.Position = [11 3 64 22];
            app.linaireButton_2.Value = true;

            % Create exponentielleButton_2
            app.exponentielleButton_2 = uiradiobutton(app.ChoixdumodleButtonGroup);
            app.exponentielleButton_2.Text = 'exponentielle';
            app.exponentielleButton_2.FontWeight = 'bold';
            app.exponentielleButton_2.Position = [159 3 99 22];

            % Create logarithmiqueButton_2
            app.logarithmiqueButton_2 = uiradiobutton(app.ChoixdumodleButtonGroup);
            app.logarithmiqueButton_2.Text = 'logarithmique';
            app.logarithmiqueButton_2.FontWeight = 'bold';
            app.logarithmiqueButton_2.Position = [329 3 101 22];

            % Create puissanceButton_2
            app.puissanceButton_2 = uiradiobutton(app.ChoixdumodleButtonGroup);
            app.puissanceButton_2.Text = 'puissance';
            app.puissanceButton_2.FontWeight = 'bold';
            app.puissanceButton_2.Position = [476 3 81 22];

            % Create systmebruitLabel
            app.systmebruitLabel = uilabel(app.systmebruitTab);
            app.systmebruitLabel.FontSize = 36;
            app.systmebruitLabel.FontWeight = 'bold';
            app.systmebruitLabel.Position = [221 401 273 47];
            app.systmebruitLabel.Text = 'système + bruit';

            % Create Image_5
            app.Image_5 = uiimage(app.systmebruitTab);
            app.Image_5.Position = [161 400 64 50];
            % app.Image_5.ImageSource : image décorative retirée de la version publiée

            % Create Image_7
            app.Image_7 = uiimage(app.systmebruitTab);
            app.Image_7.Position = [484 400 64 50];
            % app.Image_7.ImageSource : image décorative retirée de la version publiée

            % Create ExtractionTab
            app.ExtractionTab = uitab(app.TabGroup);
            app.ExtractionTab.Title = 'Extraction';
            app.ExtractionTab.BackgroundColor = [1 0.851 0.851];

            % Create ExtractionLabel
            app.ExtractionLabel = uilabel(app.ExtractionTab);
            app.ExtractionLabel.FontSize = 36;
            app.ExtractionLabel.FontWeight = 'bold';
            app.ExtractionLabel.Position = [188 400 181 47];
            app.ExtractionLabel.Text = 'Extraction';

            % Create PenteLabel
            app.PenteLabel = uilabel(app.ExtractionTab);
            app.PenteLabel.FontWeight = 'bold';
            app.PenteLabel.Position = [34 297 38 22];
            app.PenteLabel.Text = 'Pente';

            % Create b1b1EditFieldLabel
            app.b1b1EditFieldLabel = uilabel(app.ExtractionTab);
            app.b1b1EditFieldLabel.HorizontalAlignment = 'right';
            app.b1b1EditFieldLabel.FontWeight = 'bold';
            app.b1b1EditFieldLabel.Position = [162 298 59 22];
            app.b1b1EditFieldLabel.Text = 'b1 + Δb1 ';

            % Create b1b1EditField
            app.b1b1EditField = uieditfield(app.ExtractionTab, 'text');
            app.b1b1EditField.Position = [236 298 100 22];

            % Create b0b0EditFieldLabel
            app.b0b0EditFieldLabel = uilabel(app.ExtractionTab);
            app.b0b0EditFieldLabel.HorizontalAlignment = 'right';
            app.b0b0EditFieldLabel.FontWeight = 'bold';
            app.b0b0EditFieldLabel.Position = [162 246 59 22];
            app.b0b0EditFieldLabel.Text = 'b0 + Δb0 ';

            % Create b0b0EditField
            app.b0b0EditField = uieditfield(app.ExtractionTab, 'text');
            app.b0b0EditField.Position = [236 246 100 22];

            % Create OrdonnlorgineLabel
            app.OrdonnlorgineLabel = uilabel(app.ExtractionTab);
            app.OrdonnlorgineLabel.FontWeight = 'bold';
            app.OrdonnlorgineLabel.Position = [34 246 111 22];
            app.OrdonnlorgineLabel.Text = 'Ordonné à l''orgine';

            % Create estimEditFieldLabel
            app.estimEditFieldLabel = uilabel(app.ExtractionTab);
            app.estimEditFieldLabel.HorizontalAlignment = 'right';
            app.estimEditFieldLabel.FontWeight = 'bold';
            app.estimEditFieldLabel.Position = [166 187 55 22];
            app.estimEditFieldLabel.Text = 'σ estimé';

            % Create estimEditField
            app.estimEditField = uieditfield(app.ExtractionTab, 'text');
            app.estimEditField.Position = [236 187 100 22];

            % Create Label
            app.Label = uilabel(app.ExtractionTab);
            app.Label.FontWeight = 'bold';
            app.Label.Position = [38 185 25 22];
            app.Label.Text = 'σ';

            % Create REditFieldLabel
            app.REditFieldLabel = uilabel(app.ExtractionTab);
            app.REditFieldLabel.HorizontalAlignment = 'right';
            app.REditFieldLabel.FontWeight = 'bold';
            app.REditFieldLabel.Position = [196 133 25 22];
            app.REditFieldLabel.Text = 'R²';

            % Create REditField
            app.REditField = uieditfield(app.ExtractionTab, 'text');
            app.REditField.Position = [236 133 100 22];

            % Create CoefficientdedterminationLabel
            app.CoefficientdedterminationLabel = uilabel(app.ExtractionTab);
            app.CoefficientdedterminationLabel.FontWeight = 'bold';
            app.CoefficientdedterminationLabel.Position = [28 133 167 22];
            app.CoefficientdedterminationLabel.Text = 'Coefficient de détermination';

            % Create Image_8
            app.Image_8 = uiimage(app.ExtractionTab);
            app.Image_8.Position = [127 400 64 50];
            % app.Image_8.ImageSource : image décorative retirée de la version publiée

            % Create Image_9
            app.Image_9 = uiimage(app.ExtractionTab);
            app.Image_9.Position = [362 400 64 50];
            % app.Image_9.ImageSource : image décorative retirée de la version publiée

            % Create Image2
            app.Image2 = uiimage(app.ExtractionTab);
            app.Image2.ScaleMethod = 'scaledown';
            app.Image2.HorizontalAlignment = 'left';
            app.Image2.Position = [460 -214 679 885];
            % app.Image2.ImageSource : image décorative retirée de la version publiée

            % Create OptionTab
            app.OptionTab = uitab(app.TabGroup);
            app.OptionTab.Title = 'Option';
            app.OptionTab.BackgroundColor = [1 0.851 0.851];

            % Create DebugButton
            app.DebugButton = uibutton(app.OptionTab, 'push');
            app.DebugButton.ButtonPushedFcn = createCallbackFcn(app, @DebugButtonPushed2, true);
            app.DebugButton.BackgroundColor = [0.8588 0.6 0.6];
            app.DebugButton.FontWeight = 'bold';
            app.DebugButton.Position = [24 321 100 23];
            app.DebugButton.Text = 'Debug';

            % Create ExporterunfichiercvsButton
            app.ExporterunfichiercvsButton = uibutton(app.OptionTab, 'push');
            app.ExporterunfichiercvsButton.ButtonPushedFcn = createCallbackFcn(app, @ExporterunfichiercvsButtonPushed, true);
            app.ExporterunfichiercvsButton.BackgroundColor = [0.8588 0.6 0.6];
            app.ExporterunfichiercvsButton.FontWeight = 'bold';
            app.ExporterunfichiercvsButton.Position = [25 232 144 23];
            app.ExporterunfichiercvsButton.Text = 'Exporter un fichier.cvs';

            % Create ProblmeLabel
            app.ProblmeLabel = uilabel(app.OptionTab);
            app.ProblmeLabel.FontSize = 18;
            app.ProblmeLabel.FontWeight = 'bold';
            app.ProblmeLabel.Position = [24 359 98 23];
            app.ProblmeLabel.Text = 'Problème :';

            % Create OptionLabel
            app.OptionLabel = uilabel(app.OptionTab);
            app.OptionLabel.FontSize = 36;
            app.OptionLabel.FontWeight = 'bold';
            app.OptionLabel.Position = [255 402 121 47];
            app.OptionLabel.Text = 'Option';

            % Create Image_10
            app.Image_10 = uiimage(app.OptionTab);
            app.Image_10.Position = [190 401 64 50];
            % app.Image_10.ImageSource : image décorative retirée de la version publiée

            % Create Image_11
            app.Image_11 = uiimage(app.OptionTab);
            app.Image_11.Position = [368 401 64 50];
            % app.Image_11.ImageSource : image décorative retirée de la version publiée

            % Create ImporterunfichiercvsButton
            app.ImporterunfichiercvsButton = uibutton(app.OptionTab, 'push');
            app.ImporterunfichiercvsButton.ButtonPushedFcn = createCallbackFcn(app, @ImporterunfichiercvsButtonPushed, true);
            app.ImporterunfichiercvsButton.BackgroundColor = [0.8588 0.6 0.6];
            app.ImporterunfichiercvsButton.FontWeight = 'bold';
            app.ImporterunfichiercvsButton.Position = [25 196 144 23];
            app.ImporterunfichiercvsButton.Text = 'Importer un fichier.cvs';

            % Create ImprimerButton
            app.ImprimerButton = uibutton(app.OptionTab, 'push');
            app.ImprimerButton.ButtonPushedFcn = createCallbackFcn(app, @ImprimerButtonPushed, true);
            app.ImprimerButton.BackgroundColor = [0.8588 0.6 0.6];
            app.ImprimerButton.FontWeight = 'bold';
            app.ImprimerButton.Position = [25 108 100 23];
            app.ImprimerButton.Text = 'Imprimer';

            % Create ImprimerenmodeimporterunfichiercvsButton
            app.ImprimerenmodeimporterunfichiercvsButton = uibutton(app.OptionTab, 'push');
            app.ImprimerenmodeimporterunfichiercvsButton.ButtonPushedFcn = createCallbackFcn(app, @ImprimerenmodeimporterunfichiercvsButtonPushed, true);
            app.ImprimerenmodeimporterunfichiercvsButton.BackgroundColor = [0.8588 0.6 0.6];
            app.ImprimerenmodeimporterunfichiercvsButton.FontWeight = 'bold';
            app.ImprimerenmodeimporterunfichiercvsButton.Position = [25 71 253 23];
            app.ImprimerenmodeimporterunfichiercvsButton.Text = 'Imprimer en mode importer un fichier.cvs';

            % Create Image2_3
            app.Image2_3 = uiimage(app.OptionTab);
            app.Image2_3.ScaleMethod = 'scaledown';
            app.Image2_3.HorizontalAlignment = 'left';
            app.Image2_3.Position = [440 -214 679 885];
            % app.Image2_3.ImageSource : image décorative retirée de la version publiée

            % Create FichiercvsLabel
            app.FichiercvsLabel = uilabel(app.OptionTab);
            app.FichiercvsLabel.FontSize = 18;
            app.FichiercvsLabel.FontWeight = 'bold';
            app.FichiercvsLabel.Position = [24 268 109 23];
            app.FichiercvsLabel.Text = 'Fichier.cvs :';

            % Create ImprimelesgraphesenPDFLabel
            app.ImprimelesgraphesenPDFLabel = uilabel(app.OptionTab);
            app.ImprimelesgraphesenPDFLabel.FontSize = 18;
            app.ImprimelesgraphesenPDFLabel.FontWeight = 'bold';
            app.ImprimelesgraphesenPDFLabel.Position = [24 152 261 23];
            app.ImprimelesgraphesenPDFLabel.Text = 'Imprime les graphes en PDF :';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = IHM_signaux_bruites

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end]]>