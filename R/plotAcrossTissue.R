#' plotAcrossTissue
#'
#' Creates a figure plotting the gene expression using filtered TD-data from the Sharon et al. (2019) dataset across the prefrontal cortex and striatum tissues.
#'
#'
#' @param x A string containing a valid Mouse Genome Informatics (MGI) ID that is found in the dataset
#' @return A figure plotting the gene expression of filtered TD-data from the Sharon et al. (2019) dataset across the prefrontal cortex and striatum tissues.
#' @export




plotAcrossTissue <- function( x ) {
  df <- data.frame(counts(gutbrain, normalized=TRUE)[x,], gutbrain_metadata$tissue, row.names = row.names(gutbrain_metadata))
  colnames(df) <- c("counts", "tissue")
  df$tissue<- fct_relevel( factor( df$tissue), "STR", "PFC")
  ggplot( df ) +
    stat_summary( aes( tissue, counts ), fun = mean, geom = "col", fill = "grey55" ) +
    geom_jitter( aes( tissue, counts ), width = 0.15, size = 1.2, color = "grey15", alpha = 0.6, height = 0 ) +
    ggtitle(paste(x,"(Tissue)")) +
    xlab("Samples") +
    ylab("Average normalized counts") +
    theme_bw() +
    theme( axis.text.x = element_text( angle=90, vjust=0.5 ) )
}
