% SCE4101 - Computational Intelligence
% Department of Systems and Control Engineering
% Nathaniel Barbara

function B_SCE4101_DimensionalityReduction_students
    clc;
    clear all;
    close all;
    
    %% Load Data
    load('FeatureMatrix.mat');
    load('Targets.mat')
    load('Targets_1_of_K.mat')
    
    %% Propeties       
    C = 10; % Number of classes to consider... '1','2',...
    howMany = 4800;
    
    %% Obtain Features ordered per C classes
    FeatureMatrix_ordered = [];
    Targets_1_of_K_ordered = [];
    Targets_ordered = [];
    for i = 1:C
        if (i == 10)
            Pointer_Class_i = find(Targets == 0);
        else
            Pointer_Class_i = find(Targets == i);
        end
        Pointer_Class_i = Pointer_Class_i(1:howMany);
        
        FeatureMatrix_ordered = [FeatureMatrix_ordered; FeatureMatrix(Pointer_Class_i,:)];
        Targets_1_of_K_ordered = [Targets_1_of_K_ordered; Targets_1_of_K(Pointer_Class_i,:)];
        Targets_ordered = [Targets_ordered; Targets(Pointer_Class_i)];
    end
    
    %% PCA Analysis
    
    [coeff,~,latent,~,explained] = pca(FeatureMatrix_ordered);
    
    figure;
    plot(coeff);
    title('Coefficients (Covariance)');

    figure
    plot(latent);
    title('Latent (Eigenvalues)');

    figure;
    subplot(2,1,1);
    plot(explained);
    title('Explained');
    subplot(2,1,2);
    plot(cumsum(explained));
    title('Explained (Cumulative)');


    max_dimensions = 11; % For at least 90% variance explained
    FeatureMatrix_PCA = FeatureMatrix_ordered*coeff(:,1:max_dimensions);
    TargetClass_C = Targets_1_of_K_ordered(:,1:C);
    
    figure;
    gscatter(FeatureMatrix_PCA(:,1),FeatureMatrix_PCA(:,2),TargetClass_C,['r','b','g'],'o+*.x^v><_',5);
    title("First 2 principle components for digits 1,2");
    legend('Digit 1','Digit 2','Digit 3','Digit 4','Digit 5','Digit 6','Digit 7','Digit 8','Digit 9','Digit 0');
    xlabel("1st Principle Component");
    ylabel("2nd Principle Component");
    
    % Not Required
    if max_dimensions >=3 && C == 3
        figure;
        scatter3(FeatureMatrix_PCA(:,1),FeatureMatrix_PCA(:,2),FeatureMatrix_PCA(:,3),10,TargetClass_C,'.');
        title("First 3 principle components for digits 1,2");
        %legend('Digit 1','Digit 2','Digit 3'); % Doesn't work on scatter3
        xlabel("1st Principle Component");
        ylabel("2nd Principle Component");
        zlabel("3rd Principle Component");
    end

    save(['FeatureMatrix_PCA_',num2str(C),'Classes.mat'],'FeatureMatrix_PCA','TargetClass_C');
    
    return
end