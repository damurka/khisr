test_that("get_analytics function works", {

    skip_if_no_cred()
    skip_if_offline()

    expect_error(get_analytics())
    expect_error(get_analytics(return_type = 'ABC'))
    expect_null(
        get_analytics(
            dx %.d% 'lYsfXxCw6Qi',
            startDate = '2019-01-01',
            endDate = '2019-01-01'
        )
    )
    expect_no_error(
        get_analytics(
            dx %.d% 'lYsfXxCw6Qi',
            pe %.d% 'LAST_MONTH'
        )
    )
})

test_that("get_analytics asks for the metadata only when it needs the names", {

    sent <- NULL
    local_mocked_bindings(api_get = function(endpoint, ...) {
        sent <<- list(...)
        list(headers = list(), rows = list())
    })

    get_analytics(return_type = 'name')
    expect_identical(sent$outputIdScheme, 'NAME')
    expect_identical(sent$skipMeta, 'false')

    get_analytics()
    expect_identical(sent$outputIdScheme, 'UID')
    expect_identical(sent$skipMeta, 'true')
})

test_that("get_analytics returns names", {

    skip_if_no_cred()
    skip_if_offline()

    data <- get_analytics(
        dx %.d% 'lYsfXxCw6Qi',
        pe %.f% '2024',
        ou %.d% 'LEVEL-2',
        return_type = 'name'
    )
    expect_identical(unique(data$dx), 'MAL - Malaria confirmed cases reported')
    expect_false('W6sNfkJcXGC' %in% data$ou)
})
