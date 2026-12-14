
# ```{r plot n_cit_by_geog_barplot}

geog_scope <- read.csv(paste0(source_dir, "2026-05-28_all_citations_by_es.csv"))

geog_scope$geog_scope  |> unique()

n_by_geog <- geog_scope$geog_scope  |> table() |> as.data.frame()

names(n_by_geog) <- c("geographic_scope", "citation_n")

write.csv(n_by_geog, file = paste0(source_dir, "/n_by_geog.csv"),row.names = FALSE)

# seleccionando las que si sirven
good_by_geog <- n_by_geog[!grepl("no_", n_by_geog$geographic_scope),]
lat_ord <- c("global", "regional", "regional_islands","regional_south", "mexico", "mexico_locality", "revillagigedo", "clipperton", "revillagigedo;clipperton", "el_salvador", "nicaragua", "costa_rica", "costa_rica_locality","isla_del_coco", "panama", "panama_locality", "colombia", "colombia_locality", "malpelo", "ecuador", "ecuador_locality", "galapagos", "galapagos_locality", "peru", "peru_locality",  "chile", "easter_island")
good_by_geog$geographic_scope <- factor(good_by_geog$geographic_scope, levels = lat_ord, ordered = )

n_cit_by_geog_barplot <- good_by_geog |> ggplot(aes(x = factor(geographic_scope, levels = rev(lat_ord)), y = citation_n,
                                                    fill = citation_n <= 2)) +
  geom_bar(stat = "identity", show.legend = FALSE) +
  scale_fill_manual(values = c("FALSE" = "grey75", "TRUE" = "steelblue")) +
  coord_flip()+
  labs(x = "Geographic scope",
       y = "Number of citations") +
  theme_bw() +
  theme(panel.background = element_rect(fill = "transparent"),
        plot.background = element_rect(fill = "transparent", color = NA))

n_cit_by_geog_barplot

ggsave(paste0(source_dir, "/n_cit_by_geog_barplot.png"),
       bg = "transparent")

# ```

