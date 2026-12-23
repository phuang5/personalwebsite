# Lays out the paper-theme network on the Research page.
# After any change to nw/adj.mat.csv, run this whole script in RStudio, or in a terminal:  Rscript nw/layout.R
# Writes _data/network.csv, which _includes/network.html draws. Needs the sna and MASS packages.

W <- 760; H <- 420                                    # canvas size, same as the viewBox in network.html
theme.r <- function(n) 24 + 11 * sqrt(n)              # theme radius: a base plus the square root of its paper count
# ColorBrewer's Set2, all eight colors. Labels are dark, so any new color should be light too.
theme.col <- c("Networks" = "#8da0cb", "Migration" = "#fc8d62", "Spatial Demography" = "#66c2a5",
               "Methodology" = "#b3b3b3", "Health" = "#e78ac3", "Segregation" = "#a6d854",
               "Polarization" = "#e5c494", "Inequality" = "#ffd92f")

# Paths below start at the repo root. If R was started elsewhere, go there: one folder up from this script.
if (!file.exists("nw/adj.mat.csv")) {
  me <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))     # run with Rscript
  if (!length(me)) me <- rstudioapi::getSourceEditorContext()$path             # run in RStudio
  setwd(file.path(dirname(me), ".."))
}

A <- as.matrix(read.csv("nw/adj.mat.csv", row.names = 1, check.names = FALSE, fileEncoding = "UTF-8-BOM"))
stopifnot(A %in% 0:1, rowSums(A) > 0, colSums(A) > 0)
p <- nrow(A); k <- ncol(A); n <- p + k; is.p <- 1:n <= p

# MDS of the path lengths in the two-mode network. Sammon mapping is an MDS that protects short
# distances: classical MDS puts papers with the same themes on top of each other.
G <- rbind(cbind(matrix(0, p, p), A), cbind(t(A), matrix(0, k, k)))
D <- sna::geodist(G, inf.replace = n)$gdist
set.seed(1)
XY <- MASS::sammon(D, cmdscale(D) + rnorm(2 * n, sd = .02), trace = FALSE)$points
XY <- prcomp(XY)$x                                    # long axis horizontal

# Scale to the canvas (stretched sideways by at most 1.6), then push apart nodes that overlap
rng <- apply(XY, 2, range)
s <- (c(W, H) - c(150, 130)) / (rng[2, ] - rng[1, ]); s[1] <- min(s[1], 1.6 * s[2])
XY <- t((t(XY) - colMeans(rng)) * s + c(W, H) / 2)
r <- ifelse(is.p, 8, theme.r(colSums(G)))
label <- c(rownames(A), colnames(A))
reach <- ifelse(is.p, pmax(34, 3.5 * nchar(label) + 4), r + 7)     # papers need room for their label
gap <- outer(reach, reach, "+"); gap[is.p, is.p] <- 72
lo <- cbind(ifelse(is.p, reach, r + 4), r + 4)        # keep everything inside the canvas
hi <- cbind(W - lo[, 1], H - r - ifelse(is.p, 28, 4))
for (step in 1:400) {
  for (i in 2:n) for (j in 1:(i - 1)) {
    v <- XY[i, ] - XY[j, ]; d <- sqrt(sum(v^2))
    push <- v / d * max(gap[i, j] - d, 0) / 2
    XY[i, ] <- XY[i, ] + push; XY[j, ] <- XY[j, ] - push
  }
  XY <- pmin(pmax(XY, lo), hi)
}

slug <- function(x) gsub("[^a-z0-9]+", "-", tolower(x))
out <- data.frame(id = slug(label), type = ifelse(is.p, "paper", "theme"),
                  label = c(rownames(A), sapply(strwrap(colnames(A), 14, simplify = FALSE), paste, collapse = "|")),
                  x = round(XY[, 1], 1), y = round(XY[, 2], 1), r = round(r, 1),
                  color = c(rep(NA, p), theme.col[colnames(A)]),
                  themes = c(apply(A, 1, function(a) paste(slug(colnames(A)[a == 1]), collapse = " ")), rep(NA, k)))
out$color[!is.p & is.na(out$color)] <- "#d9d9d9"      # pale gray for a theme with no color listed above
write.csv(out, "_data/network.csv", row.names = FALSE, na = "")

# Each paper links to its entry on the Research page, which needs the same id
page <- paste(readLines("research.md"), collapse = "\n")
for (i in out$id[is.p]) if (!grepl(paste0('id="', i, '"'), page, fixed = TRUE)) warning('research.md has no entry with id="', i, '"')
