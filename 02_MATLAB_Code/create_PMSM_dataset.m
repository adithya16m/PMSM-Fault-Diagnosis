clearvars -except out Iabc_* Vabc_* wm_* Te_* tout

% Healthy
Iabc_healthy = out.Iabc_healthy;
Vabc_healthy = out.Vabc_healthy;
wm_healthy   = out.wm_healthy;
Te_healthy   = out.Te_healthy;

% Store all datasets
Dataset.Healthy.Iabc = Iabc_healthy;
Dataset.Healthy.Vabc = Vabc_healthy;
Dataset.Healthy.wm   = wm_healthy;
Dataset.Healthy.Te   = Te_healthy;

Dataset.AG.Iabc = Iabc_AG;
Dataset.AG.Vabc = Vabc_AG;
Dataset.AG.wm   = wm_AG;
Dataset.AG.Te   = Te_AG;

Dataset.BG.Iabc = Iabc_BG;
Dataset.BG.Vabc = Vabc_BG;
Dataset.BG.wm   = wm_BG;
Dataset.BG.Te   = Te_BG;

Dataset.CG.Iabc = Iabc_CG;
Dataset.CG.Vabc = Vabc_CG;
Dataset.CG.wm   = wm_CG;
Dataset.CG.Te   = Te_CG;

Dataset.AB.Iabc = Iabc_AB;
Dataset.AB.Vabc = Vabc_AB;
Dataset.AB.wm   = wm_AB;
Dataset.AB.Te   = Te_AB;

Dataset.BC.Iabc = Iabc_BC;
Dataset.BC.Vabc = Vabc_BC;
Dataset.BC.wm   = wm_BC;
Dataset.BC.Te   = Te_BC;

Dataset.CA.Iabc = Iabc_CA;
Dataset.CA.Vabc = Vabc_CA;
Dataset.CA.wm   = wm_CA;
Dataset.CA.Te   = Te_CA;

Dataset.ABG.Iabc = Iabc_ABG;
Dataset.ABG.Vabc = Vabc_ABG;
Dataset.ABG.wm   = wm_ABG;
Dataset.ABG.Te   = Te_ABG;

Dataset.BCG.Iabc = Iabc_BCG;
Dataset.BCG.Vabc = Vabc_BCG;
Dataset.BCG.wm   = wm_BCG;
Dataset.BCG.Te   = Te_BCG;

Dataset.CAG.Iabc = Iabc_CAG;
Dataset.CAG.Vabc = Vabc_CAG;
Dataset.CAG.wm   = wm_CAG;
Dataset.CAG.Te   = Te_CAG;

Dataset.ABC.Iabc = Iabc_ABC;
Dataset.ABC.Vabc = Vabc_ABC;
Dataset.ABC.wm   = wm_ABC;
Dataset.ABC.Te   = Te_ABC;

save('PMSM_Fault_Dataset.mat','Dataset');

disp('PMSM Fault Dataset saved successfully.');