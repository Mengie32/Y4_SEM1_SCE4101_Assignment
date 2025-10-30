% SCE4101 - Computational Intelligence
% Department of Systems and Control Engineering
% Nathaniel Barbara

function A_SCE4101_FeatureExtraction
    clc;
    clear all;
    close all;
    
    %% Load Original Dataset
    file = load('datasets\emnist-digits.mat');
    dataset = file.DigitDataset;

    plotting = 0;
    
    FeatureMatrix  = [];
    Targets_1_of_K = [];
    Targets        = [];
    
    for identifier = 1:50000 % 50,000 images carefully chosen so that we may collect 4800 images per digit (despite the digits are random in the MNIST Dataset)
        identifier
        Image = dataset.train.images(identifier,:);
        TrueClass = dataset.train.labels(identifier);
        IM_formatted = FormatImage(Image);
        
        if (plotting)
            figure;
            imagesc(IM_formatted); colormap(gray);
            title(['True Class: ', num2str(TrueClass)]);
        end

        %% Sum of Rows & Columns
        %IM_formatted = ones(28,28); % For Debugging Only
        features = zeros(1,56);
        for i=1:28
            features(1,i) = sum(IM_formatted(:,i)); % Sum of Rows
            features(1,i+28) = sum(IM_formatted(i,:)); % Sum of Columns
        end

        Targets_1_of_K = [Targets_1_of_K; transformToOneOfK(TrueClass)];
        Targets = [Targets; TrueClass];
        FeatureMatrix = [FeatureMatrix;  features];
    end
    save('FeatureMatrix.mat','FeatureMatrix');
    save('Targets_1_of_K.mat','Targets_1_of_K');
    save('Targets.mat','Targets');
    
    return
end
   
% Convert labels to desired output column matrix, to be used by cost/loss
% func
function z = transformToOneOfK(TrueClass)
    z = zeros(1,10);
    if (TrueClass == 0)
        z(10) = 1;
    else
        z(TrueClass) = 1;
    end
    
    return
end

function z = FormatImage(Image_Vector_Format)    
    for col = 1:28
        elements_for_one_column = 28*(col-1) + 1 : 28*col;
        z(:,col) = Image_Vector_Format(elements_for_one_column);
    end
    
    return
end
    