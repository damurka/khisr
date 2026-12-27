test_that("get_enrollment_analytics function works", {

    expect_error(get_enrollment_analytics())
    expect_error(get_enrollment_analytics(program = 123))

    skip_if_no_cred()
    skip_if_offline()

    expect_no_error(
        get_enrollment_analytics(program = 'PREnRHSp3be',
                                 ou %.d% 'USER_ORGUNIT',
                                 pe %.d% 'LAST_12_MONTHS')
    )
})

test_that("get_enrollment_analytics returns names", {

    skip_if_no_cred()
    skip_if_offline()

    ask <- function(return_type) {
        get_enrollment_analytics(program = 'PREnRHSp3be',
             ou %.d% 'IWp9dQGM0bS',
             pe %.d% 'LAST_12_MONTHS',
             return_type = return_type)
    }
    ids <- ask('uid')
    named <- ask('name')
    expect_gt(nrow(named), 0)
    expect_false(any(named$ou %in% ids$ou))
})
