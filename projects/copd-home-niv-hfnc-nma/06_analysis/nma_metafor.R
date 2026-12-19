# Contrast-based frequentist NMA with metafor::rma.mv (netmeta could not be installed: Bioconductor
# dependency Rhdf5lib unreachable). All included trials are two-arm, so contrast data need no
# within-study correlation. Reference: LTOT (oxygen alone). Usage: Rscript nma_metafor.R (from this dir)
.libPaths(c("/root/R/x86_64-pc-linux-gnu-library/4.3", .libPaths()))
suppressMessages(library(metafor))
set.seed(1)
here <- "../05_extraction/"; out <- "results/"; fig <- "figures/"
ref <- "LTOT"

nma <- function(d, label, effect_name, trts, ref, tau_sens = TRUE) {
  others <- setdiff(trts, ref)
  X <- sapply(others, function(t) (d$treat1 == t) - (d$treat2 == t))
  colnames(X) <- others
  fit_fe <- rma.mv(yi = d$yi, V = d$vi, mods = ~ 0 + X, method = "FE")
  est <- data.frame(treatment = others, effect = coef(fit_fe), se = fit_fe$se,
                    lcl = fit_fe$ci.lb, ucl = fit_fe$ci.ub, p = fit_fe$pval, model = "common-effect")
  rownames(est) <- NULL
  # Q for inconsistency+heterogeneity
  qe <- c(QE = fit_fe$QE, df = nrow(d) - length(others), p = fit_fe$QEp)
  res <- list(est = est, qe = qe, fit = fit_fe, X = X, others = others)
  # random-effects sensitivity: common tau^2 (REML via rma.mv with study random intercept per contrast row)
  if (tau_sens && nrow(d) > length(others)) {
    fit_re <- tryCatch(rma.mv(yi = d$yi, V = d$vi, mods = ~ 0 + X, random = ~ 1 | study, method = "REML", data = d),
                       error = function(e) NULL)
    if (!is.null(fit_re)) {
      e2 <- data.frame(treatment = others, effect = coef(fit_re), se = fit_re$se, lcl = fit_re$ci.lb,
                       ucl = fit_re$ci.ub, p = fit_re$pval, model = "random-effects (sens.)")
      res$est <- rbind(res$est, e2)
      res$tau2 <- fit_re$sigma2
    }
  }
  res$est$outcome <- label; res$est$scale <- effect_name
  res
}

## ---- PaCO2 (MD, mmHg) -------------------------------------------------------------------------
p <- read.csv(paste0(here, "pairwise_paco2.csv"), stringsAsFactors = FALSE)
p$yi <- p$te; p$vi <- p$se^2
trts_p <- c("LTOT", "HFNC", "NIV", "AVAPS")
r1 <- nma(p, "PaCO2", "MD (mmHg), vs LTOT", trts_p, ref)
# league: all pairwise estimates from the common-effect model
league <- function(res, trts, ref, expfun = identity) {
  b <- c(0, coef(res$fit)); names(b) <- c(ref, res$others)
  V <- matrix(0, length(b), length(b)); V[-1, -1] <- vcov(res$fit); dimnames(V) <- list(names(b), names(b))
  out <- NULL
  for (i in trts) for (j in trts) if (i != j) {
    e <- b[i] - b[j]; s <- sqrt(V[i, i] + V[j, j] - 2 * V[i, j])
    out <- rbind(out, data.frame(a = i, b = j, effect = expfun(e), lcl = expfun(e - 1.96 * s), ucl = expfun(e + 1.96 * s)))
  }
  out
}
lg1 <- league(r1, trts_p, ref)

# direct vs indirect (node-splitting-like check) for HFNC vs LTOT loop: HFNC-LTOT direct vs HFNC-NIV + NIV-LTOT
direct <- function(d, a, b) {
  s <- d[(d$treat1 == a & d$treat2 == b) | (d$treat1 == b & d$treat2 == a), ]
  if (!nrow(s)) return(NULL)
  y <- ifelse(s$treat1 == a, s$yi, -s$yi); f <- rma(y, s$vi, method = "FE")
  c(effect = unname(coef(f)), se = f$se, k = nrow(s))
}
d_h <- direct(p, "HFNC", "LTOT"); d_hn <- direct(p, "HFNC", "NIV"); d_nl <- direct(p, "NIV", "LTOT")
ind <- d_hn["effect"] + d_nl["effect"]; ind_se <- sqrt(d_hn["se"]^2 + d_nl["se"]^2)
incons <- data.frame(loop = "HFNC-LTOT vs (HFNC-NIV + NIV-LTOT)",
  direct = d_h["effect"], direct_se = d_h["se"], indirect = ind, indirect_se = ind_se,
  diff = d_h["effect"] - ind, diff_se = sqrt(d_h["se"]^2 + ind_se^2))
incons$z <- incons$diff / incons$diff_se; incons$p <- 2 * pnorm(-abs(incons$z))
write.csv(incons, paste0(out, "paco2_inconsistency_loop.csv"), row.names = FALSE)

## ---- Mortality (RR) ---------------------------------------------------------------------------
m <- read.csv(paste0(here, "pairwise_mortality.csv"), stringsAsFactors = FALSE)
es <- escalc(measure = "RR", ai = m$events1, n1i = m$n1, ci = m$events2, n2i = m$n2, add = 0.5, to = "only0")
m$yi <- es$yi; m$vi <- es$vi; m$study <- m$study
trts_m <- c("LTOT", "NIV", "SC", "HFNC")
r2 <- nma(m, "All-cause mortality", "log RR vs LTOT", trts_m, ref)
r2$est[, c("effect", "lcl", "ucl")] <- exp(r2$est[, c("effect", "lcl", "ucl")]); r2$est$scale <- "RR vs LTOT"
lg2 <- league(r2, trts_m, ref, exp)

est <- rbind(r1$est, r2$est); write.csv(est, paste0(out, "nma_estimates.csv"), row.names = FALSE)
write.csv(lg1, paste0(out, "league_paco2_MD.csv"), row.names = FALSE)
write.csv(lg2, paste0(out, "league_mortality_RR.csv"), row.names = FALSE)
writeLines(c(sprintf("PaCO2 common-effect Q = %.2f, df = %d, p = %.3f", r1$qe["QE"], r1$qe["df"], r1$qe["p"]),
             sprintf("Mortality common-effect Q = %.2f, df = %d, p = %.3f", r2$qe["QE"], r2$qe["df"], r2$qe["p"]),
             sprintf("PaCO2 tau2 (REML, sens.) = %s", paste(round(r1$tau2, 3), collapse = ",")),
             sprintf("Mortality tau2 (REML, sens.) = %s", paste(round(r2$tau2, 3), collapse = ","))),
           paste0(out, "heterogeneity.txt"))

## ---- Sensitivity: leave-one-out for PaCO2 (drop each study if network stays connected) -----------
loo <- NULL
for (s in unique(p$study)) {
  d <- p[p$study != s, ]; if (length(unique(c(d$treat1, d$treat2))) < 4) { loo <- rbind(loo, data.frame(dropped = s, treatment = NA, effect = NA, lcl = NA, ucl = NA, note = "network disconnects/loses a node")); next }
  rr <- nma(d, "PaCO2", "MD", trts_p, ref, tau_sens = FALSE)
  loo <- rbind(loo, data.frame(dropped = s, rr$est[, c("treatment", "effect", "lcl", "ucl")], note = ""))
}
write.csv(loo, paste0(out, "paco2_leave_one_out.csv"), row.names = FALSE)

## ---- Figures ----------------------------------------------------------------------------------
png(paste0(fig, "forest_nma_paco2.png"), width = 2000, height = 1100, res = 300)
e <- r1$est[r1$est$model == "common-effect", ]; par(mar = c(4.5, 8, 3, 2))
yy <- rev(seq_len(nrow(e))); plot(e$effect, yy, xlim = range(c(e$lcl, e$ucl, 0)) + c(-1, 1), ylim = c(0.5, nrow(e) + 0.5), yaxt = "n", ylab = "", xlab = "Mean difference in PaCO2 vs LTOT (mmHg)\n(negative favours treatment)", pch = 15, main = "NMA: daytime PaCO2")
segments(e$lcl, yy, e$ucl, yy); axis(2, yy, e$treatment, las = 1); abline(v = 0, lty = 2)
dev.off()
png(paste0(fig, "forest_nma_mortality.png"), width = 2000, height = 1100, res = 300)
e <- r2$est[r2$est$model == "common-effect", ]; par(mar = c(4.5, 8, 3, 2)); yy <- rev(seq_len(nrow(e)))
plot(log(e$effect), yy, xlim = log(c(0.1, 10)), ylim = c(0.5, nrow(e) + 0.5), yaxt = "n", ylab = "", xaxt = "n", xlab = "Risk ratio for all-cause mortality vs LTOT (log scale)", pch = 15, main = "NMA: all-cause mortality")
segments(log(e$lcl), yy, log(e$ucl), yy); axis(2, yy, e$treatment, las = 1); axis(1, log(c(0.1, 0.25, 0.5, 1, 2, 4, 10)), c(0.1, 0.25, 0.5, 1, 2, 4, 10)); abline(v = 0, lty = 2)
dev.off()
net_plot <- function(d, file, title) {
  nodes <- unique(c(d$treat1, d$treat2)); ang <- seq(0, 2 * pi, length.out = length(nodes) + 1)[-1]
  xy <- cbind(cos(ang), sin(ang)); rownames(xy) <- nodes
  ed <- aggregate(study ~ treat1 + treat2, d, length)
  png(file, width = 1600, height = 1600, res = 300); par(mar = c(1, 1, 3, 1)); plot(NA, xlim = c(-1.5, 1.5), ylim = c(-1.5, 1.5), axes = FALSE, xlab = "", ylab = "", main = title)
  for (i in seq_len(nrow(ed))) { a <- xy[ed$treat1[i], ]; b <- xy[ed$treat2[i], ]; segments(a[1], a[2], b[1], b[2], lwd = 2 + 2 * ed$study[i]); points((a[1] + b[1]) / 2, (a[2] + b[2]) / 2, pch = 21, bg = "white", cex = 3); text((a[1] + b[1]) / 2, (a[2] + b[2]) / 2, ed$study[i], cex = 0.9) }
  points(xy, pch = 21, bg = "grey85", cex = 4); text(xy[, 1] * 1.28, xy[, 2] * 1.28, nodes, font = 2); dev.off()
}
net_plot(p, paste0(fig, "network_paco2.png"), "PaCO2 network (line width = number of trials)")
net_plot(m, paste0(fig, "network_mortality.png"), "Mortality network (line width = number of trials)")
cat("done\n")
