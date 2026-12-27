test_that("get_event_analytics_aggregate function works", {

    expect_error(get_event_analytics_aggregate())
    expect_error(get_event_analytics_aggregate(program = 123))
    expect_error(get_event_analytics_aggregate(program = 'a', stage = 123))

    skip_if_no_cred()
    skip_if_offline()

    expect_no_error(
        get_event_analytics_aggregate(program = 'PREnRHSp3be',
                                      stage = 'mj1stImcUCi',
                                      ou %.d% 'USER_ORGUNIT',
                                      pe %.d% 'LAST_12_MONTHS')
    )
})

test_that("get_event_analytics_aggregate returns names", {

    skip_if_no_cred()
    skip_if_offline()

    data <- get_event_analytics_aggregate(program = 'PREnRHSp3be',
                 stage = 'mj1stImcUCi',
                 ou %.d% 'IWp9dQGM0bS',
                 pe %.d% 'LAST_12_MONTHS',
                 return_type = 'name')
    expect_gt(nrow(data), 0)
    expect_false('IWp9dQGM0bS' %in% data$ou)
})
