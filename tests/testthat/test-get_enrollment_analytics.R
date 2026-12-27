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

test_that("get_enrollment_analytics returns the ID and the name of each place", {

    skip_if_no_cred()
    skip_if_offline()

    for (return_type in c('uid', 'name')) {
        data <- get_enrollment_analytics(program = 'PREnRHSp3be',
                     ou %.d% 'IWp9dQGM0bS',
                     pe %.d% 'LAST_12_MONTHS',
                     return_type = return_type)
        expect_gt(nrow(data), 0)
        expect_match(data$ou, '^[A-Za-z][A-Za-z0-9]{10}$')
        expect_false(any(data$ouname %in% data$ou))
    }
})
