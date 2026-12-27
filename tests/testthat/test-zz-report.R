test_that("report", {
    skip_if_no_cred()
    skip_if_offline()
    lines <- character()
    look <- function(label, f, ...) {
        r <- tryCatch(f(program = 'PREnRHSp3be', ou %.d% 'IWp9dQGM0bS', pe %.d% 'LAST_12_MONTHS', ...), error = function(e) conditionMessage(e))
        if (is.character(r)) { lines <<- c(lines, paste('REPORT', label, 'error', r)); return(NULL) }
        places <- intersect(names(r), c('ou', 'ouname', 'oucode', 'programstatus'))
        lines <<- c(lines, paste('REPORT', label, 'columns:', paste(names(r), collapse = ', ')),
                    paste('REPORT', label, 'places:', paste(places, vapply(places, function(p) as.character(r[[p]][1]), ''), collapse = '; ')))
        r
    }
    for (n in c('get_event_analytics', 'get_enrollment_analytics')) {
        f <- get(n)
        a <- look(paste(n, 'uid'), f, return_type = 'uid')
        b <- look(paste(n, 'name'), f, return_type = 'name')
        if (!is.null(a) && !is.null(b) && identical(dim(a), dim(b))) {
            changed <- names(a)[!mapply(function(x, y) identical(sort(as.character(x)), sort(as.character(y))), a, b)]
            lines <- c(lines, paste('REPORT', n, 'columns that changed:', paste(changed, collapse = ', ')))
        }
    }
    fail(paste(lines, collapse = '\n'))
})
