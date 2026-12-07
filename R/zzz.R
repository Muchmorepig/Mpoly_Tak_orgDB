datacache <- new.env(hash=TRUE, parent=emptyenv())

org.Mp.tak <- function() showQCData("org.Mp.tak", datacache)
org.Mp.tak_dbconn <- function() dbconn(datacache)
org.Mp.tak_dbfile <- function() dbfile(datacache)
org.Mp.tak_dbschema <- function(file="", show.indices=FALSE) dbschema(datacache, file=file, show.indices=show.indices)
org.Mp.tak_dbInfo <- function() dbInfo(datacache)

org.Mp.takORGANISM <- "Marchantia polymorpha"

.onLoad <- function(libname, pkgname)
{
    ## Connect to the SQLite DB
    dbfile <- system.file("extdata", "org.Mp.tak.sqlite", package=pkgname, lib.loc=libname)
    assign("dbfile", dbfile, envir=datacache)
    dbconn <- dbFileConnect(dbfile)
    assign("dbconn", dbconn, envir=datacache)

    ## Create the OrgDb object
    sPkgname <- sub(".db$","",pkgname)
    db <- loadDb(system.file("extdata", paste(sPkgname,
      ".sqlite",sep=""), package=pkgname, lib.loc=libname),
                   packageName=pkgname)    
    dbNewname <- AnnotationDbi:::dbObjectName(pkgname,"OrgDb")
    ns <- asNamespace(pkgname)
    assign(dbNewname, db, envir=ns)
    namespaceExport(ns, dbNewname)
        
    packageStartupMessage(AnnotationDbi:::annoStartupMessages("org.Mp.tak.db"))
}

.onUnload <- function(libpath)
{
    dbFileDisconnect(org.Mp.tak_dbconn())
}

