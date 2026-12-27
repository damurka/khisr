#' Retrieves Disaggregated Analytics Data from DHIS2
#'
#' `get_analytics()` retrieves disaggregated data from DHIS2 analytics tables for a
#'   specified period and data element(s), without performing any aggregation.
#'
#' @param ... One or more [analytics_dimension()] parameters in key-value pairs.
#'   These define the analytics query, including data elements, periods, and organization units.
#' @param return_type Optional argument specifying the return format for identifiers.
#'   defaults to `'uid'`. Choose `'name'` for human readable labels.
#' @param retry Number of times to retry the API call in case of failure (defaults to 2).
#' @param verbosity Level of HTTP information to print during the call:
#'   - 0: No output
#'   - 1: Show headers
#'   - 2: Show headers and bodies
#'   - 3: Show headers, bodies, and CURL status message.
#' @param timeout Maximum number of seconds to wait for the API response.

#' @details
#' * Retrieves data directly from DHIS2 analytics tables.
#' * Allows specifying analytics dimensions, return format for identifiers, retry
#'   attempts, and logging verbosity.
#'
#' @return A tibble containing the disaggregated analytics data, or `NULL` if no data is retrieved.
#'
#' @export
#'
#' @examplesIf khis_has_cred()
#'
#' # Malaria data elements
#' # lYsfXxCw6Qi = MAL - Malaria confirmed cases reported
#' # GxlrIgMyEf4 = MAL - Malaria deaths
#' element_id <- c('lYsfXxCw6Qi', 'GxlrIgMyEf4')
#'
#' # Download data for the last year
#' data <- get_analytics(dx %.d% element_id, pe %.d% 'LAST_YEAR')
#' data

get_analytics <- function(...,
                          return_type = c('uid', 'name'),
                          retry = 2,
                          verbosity = 0,
                          timeout = 60) {

    return_type <- str_to_upper(arg_match(return_type))

    # DHIS2 takes the names from the metadata, so without it you get IDs
    skip_meta <- if (return_type == 'NAME') 'false' else 'true'

    response <- api_get('analytics',
                    ...,
                    outputIdScheme=return_type,
                    skipData = 'false',
                    skipMeta = skip_meta,
                    retry = retry,
                    verbosity = verbosity,
                    timeout = timeout)

    parse_analytics_rows(response$headers, response$rows)
}
