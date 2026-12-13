load('PMSM_Fault_Dataset.mat');

faultNames = {'Healthy','AG','BG','CG','AB','BC','CA', ...
              'ABG','BCG','CAG','ABC'};

numWindows = 10;

FeatureTable = table();

for f = 1:length(faultNames)

    fault = faultNames{f};

    I = getSignalData(Dataset.(fault).Iabc);
    V = getSignalData(Dataset.(fault).Vabc);
    W = getSignalData(Dataset.(fault).wm);
    T = getSignalData(Dataset.(fault).Te);

    N = size(I,1);

    startIndex = round(0.20/0.30*N) + 1;

    I = I(startIndex:end,:);
    V = V(startIndex:end,:);
    W = W(startIndex:end,:);
    T = T(startIndex:end,:);

    samplesPerWindow = floor(size(I,1)/numWindows);

    for w = 1:numWindows

        s = (w-1)*samplesPerWindow + 1;
        e = w*samplesPerWindow;

        Iw = I(s:e,:);
        Vw = V(s:e,:);
        Ww = W(s:e,:);
        Tw = T(s:e,:);

        row = table();

        % Current features
        for p = 1:3

            x = Iw(:,p);
            phase = char('a'+p-1);

            row.(['I' phase '_RMS']) = sqrt(mean(x.^2));
            row.(['I' phase '_Mean']) = mean(x);
            row.(['I' phase '_Std'])  = std(x);
            row.(['I' phase '_Peak']) = max(abs(x));
            row.(['I' phase '_P2P'])  = peak2peak(x);
            row.(['I' phase '_Kurt']) = mean((x - mean(x)).^4) / (std(x,1)^4);
            row.(['I' phase '_Skew']) = mean((x - mean(x)).^3) / (std(x,1)^3);

        end

        % Voltage features
        for p = 1:3

            x = Vw(:,p);
            phase = char('a'+p-1);

            row.(['V' phase '_RMS']) = sqrt(mean(x.^2));
            row.(['V' phase '_Mean']) = mean(x);
            row.(['V' phase '_Std'])  = std(x);
            row.(['V' phase '_Peak']) = max(abs(x));
            row.(['V' phase '_P2P'])  = peak2peak(x);
            row.(['V' phase '_Kurt']) = mean((x - mean(x)).^4) / (std(x,1)^4);
            row.(['V' phase '_Skew']) = mean((x - mean(x)).^3) / (std(x,1)^3);

        end

        % Speed features
        row.Speed_RMS = sqrt(mean(Ww.^2));
        row.Speed_Mean = mean(Ww);
        row.Speed_Std  = std(Ww);
        row.Speed_Peak = max(abs(Ww));
        row.Speed_P2P  = peak2peak(Ww);
        row.Speed_Kurt = mean((Ww - mean(Ww)).^4) / (std(Ww,1)^4);
        row.Speed_Skew = mean((Ww - mean(Ww)).^3) / (std(Ww,1)^3);

        % Torque features
        row.Torque_RMS = sqrt(mean(Tw.^2));
        row.Torque_Mean = mean(Tw);
        row.Torque_Std  = std(Tw);
        row.Torque_Peak = max(abs(Tw));
        row.Torque_P2P  = peak2peak(Tw);
        row.Torque_Kurt = mean((Tw - mean(Tw)).^4) / (std(Tw,1)^4);
        row.Torque_Skew = mean((Tw - mean(Tw)).^3) / (std(Tw,1)^3);

        % Fault label
        row.Fault = categorical({fault});

        FeatureTable = [FeatureTable; row];

    end
end

save('PMSM_Feature_Dataset.mat','FeatureTable');

disp('Feature extraction completed successfully.');
disp(['Number of samples: ' num2str(height(FeatureTable))]);
disp(['Number of columns: ' num2str(width(FeatureTable))]);

function data = getSignalData(signal)

    if isstruct(signal)

        data = signal.signals.values;

    elseif isa(signal,'timeseries')

        data = signal.Data;

    else

        error('Unsupported signal format.');

    end

end