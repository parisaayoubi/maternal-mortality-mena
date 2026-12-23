# ==========================================
# Maternal Mortality Trends in MENA Countries
# (2000–2023)
#
# Author: Parisa Ayoubi, MPH
#
# Purpose:
# To compare maternal mortality trends between
# conflict-affected and comparison countries
# in the Middle East and North Africa from
# 2000–2023.
#
# Data source: 
# Our World in Data Maternal Mortality Ratio
# (sourced from WHO Global Health Observatory)
#
# Note:
# Run this script from the main project folder.
# The data file should be saved in data/.
# ==========================================

library(tidyverse)

# ------------------------------------------
# step 1: import data
# ------------------------------------------

mmr <- read.csv(
  "data/maternal-mortality-ratio-who-gho.csv"
) %>%
  rename(
    mmr = Maternal.mortality.ratio..per.100.000.live.births.
  )

# ------------------------------------------
# step 2: select countries of interest
# ------------------------------------------

conflict_countries <- c(
  "Yemen",
  "Syria",
  "Iraq",
  "Libya"
)

comparison_countries <- c(
  "Jordan",
  "Lebanon",
  "Tunisia",
  "Morocco",
  "Saudi Arabia",
  "United Arab Emirates",
  "Qatar",
  "Kuwait",
  "Oman",
  "Egypt",
  "Iran"
)

all_countries <- c(
  conflict_countries,
  comparison_countries
)

# stop if any country name is missing from the data

missing_countries <- setdiff(all_countries, unique(mmr$Entity))

if (length(missing_countries) > 0) {
  stop(
    "Missing from data: ",
    paste(missing_countries, collapse = ", ")
  )
}

# ------------------------------------------
# step 3: filter for years and countries
# ------------------------------------------

mmr_subset <- mmr %>%
  filter(
    Entity %in% all_countries,
    Year >= 2000,
    Year <= 2023
  )

# ------------------------------------------
# step 4: create a conflict status variable
# ------------------------------------------

mmr_subset <- mmr_subset %>%
  mutate(
    group = case_when(
      Entity %in% conflict_countries ~ "Conflict-Affected",
      TRUE ~ "Comparison Countries"
    )
  )

# ------------------------------------------
# step 5: calculate annual averages
# ------------------------------------------

trend_data <- mmr_subset %>%
  group_by(group, Year) %>%
  summarize(
    mean_mmr = mean(mmr, na.rm = TRUE),
    .groups = "drop"
  )

# ------------------------------------------
# step 6: check the size of the gap
# ------------------------------------------

# absolute gap = difference between group averages
# relative gap = ratio of group averages

calculate_gap <- function(data) {
  data %>%
    group_by(group, Year) %>%
    summarize(
      mean_mmr = mean(mmr, na.rm = TRUE),
      .groups = "drop"
    ) %>%
    pivot_wider(
      names_from = group,
      values_from = mean_mmr
    ) %>%
    mutate(
      absolute_gap = `Conflict-Affected` - `Comparison Countries`,
      relative_gap = `Conflict-Affected` / `Comparison Countries`
    )
}

# all countries

calculate_gap(mmr_subset) %>%
  print(n = Inf)

# without Morocco, which had the highest ratio
# of any included country in 2000 and raises the
# comparison average

mmr_subset %>%
  filter(Entity != "Morocco") %>%
  calculate_gap() %>%
  print(n = Inf)

# without Yemen, which raises the
# conflict-affected average

mmr_subset %>%
  filter(Entity != "Yemen") %>%
  calculate_gap() %>%
  print(n = Inf)

# change within each country, 2000 to 2023

mmr_subset %>%
  filter(Year %in% c(2000, 2023)) %>%
  select(group, Entity, Year, mmr) %>%
  pivot_wider(
    names_from = Year,
    values_from = mmr,
    names_prefix = "mmr_"
  ) %>%
  mutate(
    percent_change = 100 * (mmr_2023 - mmr_2000) / mmr_2000
  ) %>%
  arrange(percent_change) %>%
  print(n = Inf)

# ------------------------------------------
# step 7: create trend figure
# ------------------------------------------

ggplot(
  trend_data,
  aes(
    x = Year,
    y = mean_mmr,
    color = group
  )
) +
  geom_line(linewidth = 2) +
  geom_point(size = 2) +
  
  scale_color_manual(
    values = c(
      "Conflict-Affected" = "#7D5A7B",
      "Comparison Countries" = "#6D8AA6"
    )
  ) +
  
  scale_x_continuous(
    breaks = seq(2000, 2024, by = 4)
  ) +
  
  labs(
    title = "Maternal Mortality Trends in MENA Countries (2000–2023)",
    subtitle = "Conflict-affected countries (Syria, Yemen, Iraq, Libya) and regional comparison countries",
    x = "Year",
    y = "Maternal mortality ratio\n(per 100,000 live births)",
    color = NULL,
    caption = "Source: Our World in Data, 2000–2023"
  ) +
  
  theme_minimal(base_size = 14) +
  
  theme(
    aspect.ratio = 0.6,
    
    plot.title = element_text(
      face = "bold",
      size = 22,
      hjust = 0.5
    ),
    
    plot.subtitle = element_text(
      size = 12,
      hjust = 0.5
    ),
    
    axis.title.x = element_text(
      margin = margin(t = 25)
    ),
    
    axis.title.y = element_text(
      margin = margin(r = 15)
    ),
    
    plot.caption = element_text(
      size = 7,
      color = "gray60",
      hjust = 1
    ),
    
    legend.position = "top",
    
    panel.grid.minor = element_blank(),
    
    panel.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.margin = margin(
      t = 25,
      r = 40,
      b = 25,
      l = 40
    )
  )

# ------------------------------------------
# step 8: save figure
# ------------------------------------------

ggsave(
  "maternal_mortality_trends_mena_2000_2023.png",
  width = 14,
  height = 9,
  dpi = 300
)

# ------------------------------------------
# step 9: create country-level figure
# ------------------------------------------

featured_countries <- c(
  "Yemen",
  "Syria",
  "Iraq",
  "Libya",
  "Iran",
  "Jordan",
  "Lebanon"
)

featured_data <- mmr_subset %>%
  filter(
    Entity %in% featured_countries
  )

ggplot(
  featured_data,
  aes(
    x = Year,
    y = mmr,
    color = Entity
  )
) +
  geom_line(
    linewidth = 1.6
  ) +
  
  scale_color_manual(
    values = c(
      
      # Conflict countries (plum family)
      
      "Yemen" = "#5F4B66",
      "Syria" = "#7D5A7B",
      "Iraq" = "#9A7B9F",
      "Libya" = "#B89BB8",
      
      # Comparison countries (blue family)
      
      "Iran" = "#2E4F6F",
      "Jordan" = "#4F779B",
      "Lebanon" = "#7DAFD8"
    )
  ) +
  
  scale_x_continuous(
    breaks = seq(2000, 2024, by = 4)
  ) +
  
  labs(
    title = "Maternal Mortality Trends by Country (2000–2023)",
    subtitle = "Selected conflict-affected and comparison countries in the Middle East and North Africa",
    x = "Year",
    y = "Maternal mortality ratio\n(per 100,000 live births)",
    color = NULL,
    caption = "Source: Our World in Data, 2000–2023"
  ) +
  
  theme_minimal(base_size = 14) +
  
  theme(
    aspect.ratio = 0.6,
    
    plot.title = element_text(
      face = "bold",
      size = 22,
      hjust = 0.5
    ),
    
    plot.subtitle = element_text(
      size = 12,
      hjust = 0.5
    ),
    
    axis.title.x = element_text(
      margin = margin(t = 25)
    ),
    
    axis.title.y = element_text(
      margin = margin(r = 15)
    ),
    
    plot.caption = element_text(
      size = 7,
      color = "gray60",
      hjust = 1
    ),
    
    legend.position = "right",
    
    panel.grid.minor = element_blank(),
    
    panel.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.margin = margin(
      t = 25,
      r = 40,
      b = 25,
      l = 40
    )
  )

# ------------------------------------------
# step 10: save country-level figure
# ------------------------------------------

ggsave(
  "maternal_mortality_by_country_2000_2023.png",
  width = 14,
  height = 9,
  dpi = 300
)
