# Maternal Mortality Trends in Conflict-Affected and Comparison Countries in the Middle East and North Africa (2000–2023)
 
## Overview
 
This project examines maternal mortality trends across selected countries in the Middle East and North Africa (MENA) between 2000 and 2023. Using maternal mortality ratio (MMR) estimates published by Our World in Data and derived from the World Health Organization’s Global Health Observatory, I compared countries that experienced prolonged periods of armed conflict with a group of regional comparison countries.
 
The project was motivated by a broader interest in how conflict, political instability, and health system disruption shape population health outcomes over time. While maternal mortality is often discussed in relation to healthcare access and economic development, it is also deeply intertwined with war, displacement, governance, and the resilience of public institutions.
 
Two visualizations were produced. The first compares average maternal mortality ratios among conflict-affected and comparison countries. The second examines country-level trajectories to highlight variation that may be obscured by regional averages.
 
![Average maternal mortality ratios in conflict-affected and comparison countries, 2000–2023](maternal_mortality_trends_mena_2000_2023.png)
 
![Maternal mortality ratios by country, 2000–2023](maternal_mortality_by_country_2000_2023.png)
 
---
 
## Research Question
 
How have maternal mortality trends differed between conflict-affected and comparison countries in the Middle East and North Africa between 2000 and 2023?
 
---
 
## Data Source
 
Data were obtained from Our World in Data’s maternal mortality ratio dataset, which compiles estimates from the World Health Organization’s Global Health Observatory.
 
Maternal mortality ratio (MMR) is defined as the number of maternal deaths per 100,000 live births.
 
These figures are modeled estimates, not direct counts of deaths. This analysis includes annual estimates from 2000 to 2023. Data cleaning, processing, and visualization were conducted in R using the tidyverse package.
 
---
 
## Country Selection
 
### Conflict-Affected Countries
 
The following countries were classified as conflict-affected:
 
* Syria
* Yemen
* Iraq
* Libya
 
Each experienced prolonged periods of armed conflict, foreign intervention, civil war, or substantial political instability during the study period, although not at the same time. The invasion of Iraq began in 2003, the conflicts in Syria and Libya in 2011, and Yemen’s current war in 2014. The grouping is fixed across all years, so it includes years before some of these conflicts began. Palestine is not included in this version of the analysis, which is discussed below.
 
### Comparison Countries
 
The comparison group included:
 
* Jordan
* Lebanon
* Egypt
* Iran
* Tunisia
* Morocco
* Saudi Arabia
* Kuwait
* Qatar
* Oman
* United Arab Emirates
 
It’s important to note that the distinction between conflict-affected and comparison countries should not be interpreted as a strict binary. Several countries in the comparison group experienced political instability, economic crises, refugee influxes, or localized security challenges. Lebanon and Iran, in particular, occupy positions that are more analytically complex than the label “comparison country” might suggest.
 
They were nevertheless retained within the comparison group because the objective was to contrast countries that experienced prolonged, large-scale armed conflicts with countries whose healthcare systems remained comparatively intact throughout most of the study period.
 
Group averages are unweighted, meaning each country contributes equally regardless of population size.
 
---
 
## Findings
 
### Long-Term Regional Progress
 
Maternal mortality declined substantially across nearly all countries included in the analysis. This pattern is consistent with broader improvements in maternal healthcare access, skilled birth attendance, emergency obstetric care, and health system capacity throughout the region.
 
The overall trajectory is encouraging; across much of MENA, maternal mortality fell considerably between 2000 and 2023, reflecting decades of investment in maternal and child health.
 
### Persistent Differences Between Conflict-Affected and Comparison Countries
 
Despite improvements in both groups, conflict-affected countries exhibited higher average maternal mortality ratios throughout the study period. They began with substantially higher ratios and continued to experience poorer outcomes, on average, more than two decades later.
 
The gap narrowed over time but never disappeared; it fell from approximately 70 deaths per 100,000 live births in 2000 to 46 in 2023. What is perhaps more notable is that comparison countries improved at a faster rate. The average ratio in conflict-affected countries was 2.3 times that of comparison countries in 2000, and by 2023 it was 3.3 times. Morocco accounts for part of this, as its maternal mortality ratio fell from approximately 271 to 70. Without Morocco, the difference between the groups still grows, but only from 4.0 to 4.5 times. It is also important to note that this gap already existed in 2000, before the conflicts in Syria, Libya, and Yemen began, so those conflicts alone cannot explain it.
 
### The Influence of Yemen
 
Among the seven countries plotted individually, Yemen consistently reported the highest maternal mortality ratios. Its values remained substantially above those observed in Iraq, Libya, and Syria for much of the study period.
 
Because the conflict-affected group contains only four countries, Yemen exerts considerable influence on group-level averages. Without Yemen, the 2023 group average falls from approximately 66 to 49, which is still more than twice that of the comparison countries. At the same time, Yemen’s trajectory may reflect the cumulative consequences of prolonged conflict, humanitarian crisis, food insecurity, and health system deterioration.
 
### Syria Does Not Follow the Group Pattern
 
One of the more surprising findings was Syria, whose maternal mortality ratio remained below the comparison group average in nearly every year, including most years of its civil war, although Morocco raises that average considerably. This may reflect a stronger health system prior to the conflict, but it may also reflect the difficulty of measuring maternal deaths during one.
 
### Country Trajectories Tell a Different Story
 
Examining each country individually complicates the regional picture. Yemen had been making considerable progress, and its maternal mortality ratio fell by 44% between 2000 and 2013. As the country descended into war, that progress nearly stopped; between 2013 and 2019, the ratio fell by only 3%. In Syria, a decade of gradual improvement reversed, and the ratio rose from approximately 19 in 2010 to 25 in 2013. Libya had seen little change in the years before its 2011 uprising and the NATO intervention, yet its ratio rose from approximately 71 to 81 in that single year. Iraq does not fit this pattern. Despite repeated periods of war, its ratio fell by more than half between 2000 and 2023.
 
These findings are consistent with existing evidence demonstrating that conflict can disrupt healthcare delivery through the destruction of infrastructure, displacement of health workers, interruptions in medical supply chains, and reduced access to emergency obstetric care, although this analysis cannot establish causation.
 
### A Regional Increase Around 2020–2021
 
One of the most notable findings in the dataset is a visible increase in maternal mortality around 2020–2021. The increase appears across multiple countries and is not limited to those experiencing active armed conflict. All seven countries plotted individually had higher ratios in 2021 than in 2020, with Jordan, Libya, and Lebanon showing the sharpest rises. By 2022, all seven had returned close to or below their 2019 levels. This timing coincides with the COVID-19 pandemic.
 
What makes this pattern particularly striking is that it appears across countries with very different political and economic circumstances. It should be interpreted with caution, however. For 2020 through 2022, the United Nations estimates used [a modified approach](https://unstats.un.org/sdgs/metadata/files/Metadata-03-01-01.pdf) that added a modeled COVID-19 component to a baseline estimated without the pandemic, so the increase partly reflects how the estimates were constructed. Reduced healthcare access, delayed care-seeking, workforce shortages, and strained hospital systems may have affected maternal health outcomes across the region, but these data cannot confirm it.
 
### Lebanon as an Intermediate Case

Lebanon occupies a particularly interesting position within the dataset. Its maternal mortality ratio remained slightly below Syria’s and far below Yemen’s for most of the study period, yet it rose from approximately 15 in 2019 to 54 in 2021, surpassing Syria. By 2022, it had returned to approximately 15. The increase coincided with the pandemic, economic collapse, and the Beirut port explosion. However, because the ratio fell so quickly while the economic crisis continued, the increase may largely reflect the modeled COVID-19 component. Economic collapse and prolonged institutional strain can shape maternal health, but these estimates cannot show how much they did so in Lebanon.
 
### Conflict Is Not the Sole Explanation
 
The country-level analysis demonstrates substantial variation within both groups. Not all conflict-affected countries follow the same trajectory, nor do all comparison countries. This suggests that maternal mortality is influenced by a complex combination of factors, including conflict exposure, healthcare capacity, governance, economic conditions, demographic pressures, international assistance, and broader public health infrastructure. Conflict appears to be an important explanatory factor, but not a sufficient one.
 
---
 
## Palestine
 
Palestine is not included in the figures or group averages above. This is a significant omission, because an analysis of conflict and maternal health in this region is incomplete without Palestinian women. I intend to address it in Part 2 of this project, which will focus on Palestine and on how maternal mortality changes within countries as conflict begins and escalates.
 
It is worth acknowledging what Palestinians achieved under occupation. According to Our World in Data, Palestine’s maternal mortality ratio fell from approximately 59 deaths per 100,000 live births in 2000 to 16 in 2023. This 73% decline was larger than that of any conflict-affected country examined here, and it occurred despite movement restrictions, blockade, and repeated military assaults on Gaza.
 
Much of what made that progress possible in Gaza has since been destroyed. According to the [United Nations Human Rights Office](https://news.un.org/en/story/2025/12/1166569), 94% of Gaza’s hospitals have been damaged or destroyed, and by late 2024, women in Gaza were three times more likely to die in childbirth than before the war. A [United Nations Commission of Inquiry](https://www.ohchr.org/en/press-releases/2025/03/more-human-can-bear-israels-systematic-use-sexual-reproductive-and-other) found that Israeli forces systematically destroyed sexual and reproductive healthcare facilities across Gaza, and concluded that this destruction amounted to genocidal acts. The 2023 estimate of 16 deaths per 100,000 live births does not reflect what women in Gaza have experienced since.
 
I use the term “conflict-affected” throughout this project, but I do not believe it is adequate for Gaza. It does not identify who destroyed the hospitals or who prevented medical supplies from entering. Women are dying from complications of pregnancy and childbirth because the care they needed was destroyed or withheld, and many of these deaths were preventable. Maternal health in Palestine cannot be protected while attacks on healthcare and the blockade continue.
 
This violence also affects the data. When the Palestinian Ministry of Health and UNFPA prepared their [2022 maternal mortality report](https://palestine.unfpa.org/sites/default/files/pub-pdf/2024-09/Maternal%20Mortality%20Report%20-%20West%20Bank.pdf), colleagues in Gaza were unable to participate because of the war, and the report covers only the West Bank. This illustrates a broader challenge within global health research: populations experiencing some of the most significant humanitarian burdens are often among the most difficult to measure. The countries represented in international datasets are shaped not only by epidemiological realities but also by administrative and geopolitical ones.
 
---
 
## Limitations
 
Several limitations should be considered when interpreting these findings.
 
* Maternal mortality estimates are modeled rather than directly observed counts, and the uncertainty intervals around them are not shown.
* Conflict status is fixed for the full study period and does not reflect when each conflict began or how its intensity changed.
* Group classifications simplify complex political realities.
* Countries differ substantially in population size, healthcare capacity, and socioeconomic conditions.
* Group averages may obscure important country-level variation.
* The analysis is descriptive and cannot establish causal relationships.
* Palestine is not included in the group averages or country-level figure, which limits the completeness of regional comparisons.
* For several countries included in this analysis, data collection occurred during periods of armed conflict, political instability, displacement, or health system disruption. Under these conditions, the collection of accurate demographic and health data becomes considerably more difficult, and estimates may be subject to greater uncertainty than those produced in more stable settings.
 
---
 
## Conclusion
 
Maternal mortality declined in both groups between 2000 and 2023. Despite this progress, conflict-affected countries reported higher average maternal mortality ratios than their regional counterparts, and the relative gap between them grew. At the same time, the findings suggest that conflict alone cannot explain variation in maternal health outcomes, as Syria and Iraq both demonstrate.
 
Arguably, the most important takeaway is that maternal health does not exist in isolation. Understanding maternal mortality requires looking beyond the health sector itself and considering the broader environments that shape people’s lives.
 
---
 
## Reproducibility
 
This analysis was conducted in R (version 4.6.0) using the tidyverse package. To reproduce it:
 
1. Download or clone this repository. The dataset is included in the `data` folder and is also available from [Our World in Data](https://ourworldindata.org/grapher/maternal-mortality-ratio-who-gho).
2. Set the main project folder as the working directory in R.
3. Run `maternal_mortality_mena.R`.
 
The script prints the group averages and gaps discussed above and saves both figures as PNG files.
 
---
 
## Author
 
Parisa Ayoubi, MPH
 
Interests: infectious diseases, the impacts of conflict, health inequities, Middle Eastern and North African populations, and spatial epidemiology.
 
