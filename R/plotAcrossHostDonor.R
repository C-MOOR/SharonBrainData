
#' plotAcrossHostDonor
#'
#' Creates a figure plotting the gene expression using filtered TD-data from the Sharon et al. (2019) dataset across samples from a given host donor
#'
#'
#' @param x A string containing a valid Mouse Genome Informatics (MGI) ID that is found in the dataset
#' @return A figure plotting the gene expression of filtered TD-data from the Sharon et al. (2019) dataset across samples from a given host donor
#' @export




plotAcrossHostDonor<- function( x ) {
  df <- data.frame(counts(gutbrain, normalized=TRUE)[x,], gutbrain_metadata$host_donor_tissue, row.names = row.names(gutbrain_metadata))
  colnames(df) <- c("counts", "host_donor_tissue")
  df$host_donor_tissue <- fct_relevel( factor( df$host_donor_tissue), "TD_1_STR","TD_2_STR","TD_3_STR","TD_1_PFC", "TD_2_PFC", "TD_3_PFC")
  ggplot( df ) +
    stat_summary( aes( host_donor_tissue, counts ), fun = mean, geom = "col", fill = "grey55" ) +
    geom_jitter( aes( host_donor_tissue, counts ), width = 0.15, size = 1.2, color = "grey15", alpha = 0.6, height = 0 ) +
    ggtitle(paste(x,"(Human host donor)")) +
    xlab("Samples") +
    ylab("Average normalized counts") +
    theme_bw() +
    theme( axis.text.x = element_text( angle=90, vjust=0.5 ) )
}

