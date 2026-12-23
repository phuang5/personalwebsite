---
layout: page
permalink: /research/
title: Research
---
{% assign thumbnail="right" %}
{% include network.html %}

<div class="paper" id="demography-2027">
	<p><strong>Joint Destiny? Mapping Political Polarization through Demographic Decomposition</strong> (<em>Demography</em>&nbsp; 2027)</p>
	Currently in press. Details to follow.
</div>

<div class="paper" id="imr-2026">
	<p><strong><a href="https://doi.org/10.1177/01979183261514441" target="_blank" rel="noopener noreferrer">Dispersed Settlement, Diverging Paths: The Uneven Geography of Second-Generation Educational Attainment</a></strong> (<em>International Migration Review</em>&nbsp; 2026)</p>
	{% include image.html url="../images/DSDP.png" caption="" height="300px" align=thumbnail%}
	Immigrants to the United States increasingly settle outside established gateways, in new destinations that differ widely in their contexts of reception. Using linked decennial Census and American Community Survey microdata, we examine the education attainment of children of immigrant and U.S.-born parents. Children who grow up outside established destinations complete less schooling. The second-generation advantage over children of U.S.-born parents narrows once accounting for settlement context. Place-based penalties appear larger among children from socially disadvantaged backgrounds, including those whose immigrant parents faced legal exclusion and those whose parents had less education.
</div>

<div class="paper" id="sn-2026">
	<p><strong><a href="https://doi.org/10.1016/j.socnet.2026.04.009" target="_blank" rel="noopener noreferrer">Micro–Macro Analysis of Network Change</a></strong> (<em>Social Networks</em>&nbsp; 2026)</p>
	{% include image.html url="../images/temporal_diagram.png" caption="" height="220px" align=thumbnail %}
	This paper introduces two complementary frameworks for longitudinal network analysis when the estimands differ from the coefficients of statistical models. The immediate effect model (IEM) quantifies how the change in micro-level mechanisms between two time points explain the change in macro-level outcomes. The cumulative effect model (CEM) captures the long-term impacts of changes in micro-level mechanisms across multiple time points on certain macro-level outcomes. The models can flexibly accommodate varying numbers of time points, different longitudinal network models, various counterfactual designs, and the existence of time-varying covariates. The paper provides estimands, identifying equations and assumptions, an estimation algorithm, and an empirical example.
</div>

<div class="paper" id="pnas-2025">
	<p><strong><a href="https://doi.org/10.1073/pnas.2502676122" target="_blank" rel="noopener noreferrer">Endogenous Competition and the Underrealized Reproduction of Infectious Diseases</a></strong> (<em>PNAS</em>&nbsp; 2025)</p>
	{% include image.html url="../images/Explainer_sp.png" caption="" height="220px" align=thumbnail %}
	Our understanding and policy decisions regarding evolving epidemics are often driven by measures of transmissibility, particularly reproduction numbers. By contextualizing the disease diffusion process with multiple reproduction numbers that leverage heterogeneous and clustered social network properties, we identify influential mechanisms that have not yet been incorporated in extant metrics and analyses. Specifically, we demonstrate that a disease can endogenously "compete" with itself when multiple infectious individuals race to infect the same susceptible, undermining its transmissibility. An empirically-calibrated model shows that this mechanism reduces the reproductive rate of early-pandemic COVID-19 by an average of 39%. We further characterize and quantify the effect sizes of different variations of endogenous competition mechanisms, paving the way to a more realistic disease reproduction model.
</div>


<div class="paper" id="jms-2024">
	<p><strong><a href="https://doi.org/10.1080/0022250X.2023.2284431" target="_blank" rel="noopener noreferrer">California Exodus? A Network Model of Population Redistribution in the United States</a></strong> (<em>Journal of Mathematical Sociology</em>&nbsp; 2024)</p>
	{% include image.html url="../images/CAExodus.png" caption="" height="340px" align=thumbnail %}
	Motivated by debates about California's net migration loss, we employ valued exponential-family random graph models to analyze the inter-county migration flow networks in the United States. We introduce a protocol that visualizes the complex effects of potential underlying mechanisms, and perform <em>knockout experiments</em> to quantify their contribution to the California Exodus. We find that racial dynamics contribute to the California Exodus, urbanization ameliorates it, and political climate and housing costs have little impact. Moreover, the severity of the California Exodus depends on how one measures it, and California is not the state with the most substantial population loss. The paper demonstrates how generative statistical models can provide mechanistic insights beyond simple hypothesis-testing.
</div>

<div class="paper" id="sn-2024">
	<p><strong><a href="https://doi.org/10.1016/j.socnet.2023.07.001" target="_blank" rel="noopener noreferrer">Parameter Estimation Procedures for Exponential-Family Random Graph Models on Count-Valued Networks: A Comparative Simulation Study</a></strong> (<em>Social Networks</em>&nbsp; 2024)</p>
	{% include image.html url="../images/EstimateValuedERGMsFig5.png" caption="" height="285px" align=thumbnail %}
	Computation remains a hurdle for analysis of valued networks using exponential-family random graph models (ERGMs). We implement an efficient parallelizable subsampled Maximum Pseudo-Likelihood Estimation (MPLE) method. We then perform a comparative simulation study to evaluate estimation quality and speed of MPLE, Contrastive Divergence (CD), and Monte Carlo Maximum Likelihood Estimation (MCMLE). Results show that edge value variance is a key factor in method performance, while network size mainly influences their relative merits in computational time. The paper concludes with a guideline for choosing and tuning computational methods for valued ERGM estimation.
</div>


<!--
	## Peer-Reviewed Journal Papers
	## Working Papers
<a href="https://arxiv.org/abs/2205.02347" target="_blank" rel="noopener noreferrer"> 

small skip for forthcoming: &nbsp; forthcoming
 <a href="https://arxiv.org/pdf/2111.02372.pdf" target="_blank" rel="noopener noreferrer">[pdf]</a>
 <a href="https://www.pnas.org/doi/epdf/10.1073/pnas.2121675119" target="_blank" rel="noopener noreferrer">[pdf]</a>
 <a href="https://www.pnas.org/doi/epdf/10.1073/pnas.2011656117" target="_blank" rel="noopener noreferrer">[pdf]</a>
 <a href="https://arxiv.org/pdf/2205.02347.pdf" target="_blank" rel="noopener noreferrer">[pdf]</a>
-->


<div class="paper" id="smx-2024">
        <p><strong><a href="https://doi.org/10.1177/00811750231203218" target="_blank" rel="noopener noreferrer">Marginal-preserving Imputation of Three-way Array Data in Nested Structures, with Application to Small Areal Units</a></strong> (<em>Sociological Methodology</em>&nbsp; 2024)</p>
	{% include image.html url="../images/CrosstabImputation.png" height="210px" align=thumbnail %}
	Geospatial population data is typically organized into nested hierarchies of areal units, in which each unit is a union of units at the next lower level. Despite increasing interest in analyses at fine geographical detail, these lowest rungs of the areal unit hierarchy are often incompletely tabulated due to cost, privacy, or other considerations. We introduce a novel algorithm to impute crosstabs of up to three dimensions (e.g., race, ethnicity, and sex) from marginal data combined with data at higher levels of aggregation. Our method exactly preserves the observed fine-grained marginals, while approximating higher-order correlations observed in more complete higher-level data. We show how this approach can be used with U.S. Census data via a case study involving differences in exposure to crime across demographic groups, showing that the imputation process introduces very little error into downstream analysis, while depicting social process at the more fine-grained level.
</div>

<div class="paper" id="asr-2023">
	<p><strong><a href="https://doi.org/10.1177/00031224231212679" target="_blank" rel="noopener noreferrer">Rooted America: Immobility and Segregation of the Intercounty Migration Network</a></strong> (<em>American Sociological Review</em>&nbsp; 2023)</p>
	{% include image.html url="../images/networkapproach.jpeg" caption="Figure 1: Marginal approach versus network approach" height="278px" align="left" %}
	{% include image.html url="../images/PoliAllFig.jpg" caption="Figure 2: Immobility from political division" height="278px" align="right" %}
	Despite the popular narrative that the United States is a "land of mobility," the country may have become a "rooted America" after a decades-long decline in migration rates. This paper interrogates the lingering question about the social forces that limit migration, with the empirical focus on the internal migration in the United States. We propose a systemic, network model of migration flows, combining demographic, economic, political, geographical factors and network dependence structures that reflect the internal dynamics of migration systems. Using valued temporal exponential-family random graph models, we model the network of inter-county migration flows during the 2011-2015 period. Our analysis reveals a pattern of segmented immobility, where fewer people migrate between counties with dissimilar political contexts, levels of urbanization, and racial compositions. Probing our model using "knockout experiments" suggests that one would have observed approximately 4.6 million (27%) more inter-county migrants each year were the segmented immobility mechanisms inoperative. The paper offers a systemic view of internal migration and reveals the social and political cleavages that underlie geographical immobility in America.
</div>


<div class="paper" id="pnas-2022">
        <p><strong><a href="https://doi.org/10.1073/pnas.2121675119" target="_blank" rel="noopener noreferrer">Geographical Patterns of Social Cohesion Drive Disparities in Early COVID Infection Hazard</a></strong> (<em>PNAS</em>&nbsp; 2022)</p>
	{% include image.html url="../images/combMap.jpg" caption=" Cohesion-related hazard (A) and infection time (B) in San Francisco" height="220px" align=thumbnail %}
	The uneven spread of COVID-19 has resulted in disparate experiences for marginalized populations in urban centers. Using computational models, we examine the effects of local cohesion on COVID-19 spread in social contact networks for the city of San Francisco, finding that more early COVID-19 infections occur in areas with strong local cohesion. This spatially correlated process tends to affect Black and Hispanic communities more than their Non-Hispanic White counterparts. Local social cohesion thus acts as a potential source of hidden risk for COVID-19 infection.
</div>

<div class="paper" id="pnas-2020">
     <p><strong><a href="https://doi.org/10.1073/pnas.2011656117" target="_blank" rel="noopener noreferrer"> Spatial Heterogeneity Can Lead to Substantial Local Variations inCOVID-19 Timing and Severity</a></strong> (<em>PNAS</em>&nbsp; 2020)</p>
	{% include image.html url="../images/combfig1.jpeg" caption="" height="250px" align=thumbnail %}
	Standard epidemiological models for COVID-19 employ variants of compartment (SIR) models at local scales, implicitly assuming spatially uniform local mixing. Using a diffusion model based on interpersonal contact networks, this paper shows that the spread of COVID-19 has distinct timing and severity across different parts of a city. The paper demonstrates that spatial heterogeneity can produce dramatic differences in social exposures to those with the illness, and stress local healthcare systems differently in timing and extremity.
</div>





