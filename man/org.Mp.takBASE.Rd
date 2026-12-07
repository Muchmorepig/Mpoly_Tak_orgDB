\name{org.Mp.tak.db}
\alias{org.Mp.tak.db}
\alias{org.Mp.tak}
\title{Marchantia polymorpha MpTak v7.1r2 standard genome annotation}
\description{An OrgDb with MpTak gene identifiers (GID), transcript identifiers
(TXNAME), gene symbols, and direct and ancestor Gene Ontology annotations.}
\details{Use keyType = "GID" when passing this object to clusterProfiler::enrichGO.
The source GO table supplies no evidence codes.}
\examples{
AnnotationDbi::select(org.Mp.tak.db, "Mp2g17310", c("SYMBOL", "GO"), "GID")
}
\keyword{datasets}
