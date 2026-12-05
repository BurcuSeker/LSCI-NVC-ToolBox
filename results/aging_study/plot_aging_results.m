% New descriptive example; not part of the original raw-data pipeline.
% Each CSV is a separate table of group-level point measurements. No ID join.
root = fileparts(mfilename('fullpath'));
files = {'Fig1C_max_CBF.csv','Fig1D_whisker_slope.csv'};
ylabels = {'Maximum CBF increase (% baseline)','Response slope (AU)'};
groups = {'6-8 weeks','1 year','2 years'};
colors = [0.52 0.52 0.52; 0.46 0.17 0.40; 0.38 0.60 0.79];
for k = 1:numel(files)
    T = readtable(fullfile(root,files{k}));
    figure('Color','w'); hold on;
    for g = 1:3
        v = T.value(strcmp(T.age_group,groups{g}));
        expectedN = [9 6 10];
        assert(numel(v)==expectedN(g));
        assert(all(isfinite(v)));
        x = g + linspace(-0.16,0.16,numel(v))';
        scatter(x,v,36,'MarkerEdgeColor',colors(g,:),'LineWidth',1.4);
        errorbar(g,mean(v),std(v)/sqrt(numel(v)),'k_','LineWidth',1.2,'MarkerSize',14);
    end
    set(gca,'XTick',1:3,'XTickLabel',groups,'TickDir','out','Box','off');
    xlim([0.55 3.45]); yl=ylim; ylim([0 yl(2)]);
    ylabel(ylabels{k});
    title('Recovered original Prism values: mean +/- SEM');
end
