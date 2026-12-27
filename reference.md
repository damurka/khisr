# Reference


## Authorization Credentials

Set and securely store the DHIS2 authorization credentials

| Topic | Description |
|---|---|
| [`khis_cred()`](./authorization-credentials/khis-cred.md) | Sets DHIS2 Credentials |
| [`khis_has_cred()`](./authorization-credentials/khis-has-cred.md) | Check if DHIS2 Credentials are Available |
| [`khis_cred_clear()`](./authorization-credentials/khis-cred-clear.md) | Clear the Credentials from Memory |
| [`khis_username()`](./authorization-credentials/khis-username.md) | Retrieve the Configured Username |
| [`khis_display_name()`](./authorization-credentials/khis-display-name.md) | Retrieve the Configured Display Name |
| [`khis_base_url()`](./authorization-credentials/khis-base-url.md) | Retrieve the Configured DHIS2 API Base URL |
| [`khis_api_version()`](./authorization-credentials/khis-api-version.md) | Retrieve the Configured DHIS2 API Version |
| [`khisr-configuration`](./authorization-credentials/khisr-configuration.md) | khisr Configuration |

## DHIS2 Metadata

Download metadata information from DHIS2

| Topic | Description |
|---|---|
| [`get_metadata()`](./dhis2-metadata/get-metadata.md) | Get Metadata from a DHIS2 Instance |
| [`metadata-helpers`](./dhis2-metadata/metadata-helpers.md) | DHIS2 Metadata Helper Functions |
| [`metadata-filter`](./dhis2-metadata/metadata-filter.md) | Metadata Filter |

## DHIS2 Analytics

To access analytical, aggregated data in DHIS2, the raw data values behind it, and data-quality checks

| Topic | Description |
|---|---|
| [`get_analytics()`](./dhis2-analytics/get-analytics.md) | Retrieves Disaggregated Analytics Data from DHIS2 |
| [`analytics-dimension`](./dhis2-analytics/analytics-dimension.md) | Analytics Data Dimensions |
| [`get_data_value_sets()`](./dhis2-analytics/get-data-value-sets.md) | Get Raw Data Values from a DHIS2 Instance |
| [`get_event_analytics()`](./dhis2-analytics/get-event-analytics.md) | Retrieves Aggregated Event Analytics Data from DHIS2 |
| [`get_enrollment_analytics()`](./dhis2-analytics/get-enrollment-analytics.md) | Retrieves Aggregated Enrollment Analytics Data from DHIS2 |
| [`get_event_analytics_aggregate()`](./dhis2-analytics/get-event-analytics-aggregate.md) | Get Aggregated (Pivot-Style) Event Analytics from DHIS2 |
| [`get_enrollment_analytics_aggregate()`](./dhis2-analytics/get-enrollment-analytics-aggregate.md) | Get Aggregated (Pivot-Style) Enrollment Analytics from DHIS2 |
| [`get_analytics_outliers()`](./dhis2-analytics/get-analytics-outliers.md) | Get Statistical Outliers from DHIS2 Analytics |
| [`get_validation_results()`](./dhis2-analytics/get-validation-results.md) | Get Validation Rule Results from DHIS2 |
| [`get_complete_data_set_registrations()`](./dhis2-analytics/get-complete-data-set-registrations.md) | Get Raw Data Set Completeness Registrations from a DHIS2 Instance |

## DHIS2 Tracker

Retrieve tracked entities, events, enrollments, and relationships from DHIS2's Tracker API

| Topic | Description |
|---|---|
| [`get_tracked_entities()`](./dhis2-tracker/get-tracked-entities.md) | Get Tracked Entities from a DHIS2 Instance |
| [`get_events()`](./dhis2-tracker/get-events.md) | Get Events from a DHIS2 Instance |
| [`get_enrollments()`](./dhis2-tracker/get-enrollments.md) | Get Enrollments from a DHIS2 Instance |
| [`get_relationships()`](./dhis2-tracker/get-relationships.md) | Get Relationships from a DHIS2 Instance |
| [`tracked_entity_filter()`](./dhis2-tracker/tracked-entity-filter.md) | Tracked Entity Attribute Filter |

## DHIS2 System & Utilities

Instance information, mapping, SQL views, the key/value data store, audit history, and file resources

| Topic | Description |
|---|---|
| [`get_system_info()`](./dhis2-system-utilities/get-system-info.md) | Get DHIS2 Instance System Information |
| [`get_geo_features()`](./dhis2-system-utilities/get-geo-features.md) | Get Organisation Unit Geographic Features |
| [`get_sql_views()`](./dhis2-system-utilities/get-sql-views.md) | Get SQL Views Metadata from a DHIS2 Instance |
| [`get_sql_view_data()`](./dhis2-system-utilities/get-sql-view-data.md) | Get Data from a DHIS2 SQL View |
| [`get_data_store_namespaces()`](./dhis2-system-utilities/get-data-store-namespaces.md) | Get DHIS2 Data Store Namespaces |
| [`get_data_store_keys()`](./dhis2-system-utilities/get-data-store-keys.md) | Get the Keys in a DHIS2 Data Store Namespace |
| [`get_data_store_value()`](./dhis2-system-utilities/get-data-store-value.md) | Get a Value from a DHIS2 Data Store |
| [`get_data_value_audits()`](./dhis2-system-utilities/get-data-value-audits.md) | Get Data Value Change History from a DHIS2 Instance |
| [`get_file_resources()`](./dhis2-system-utilities/get-file-resources.md) | Get File Resources Metadata from a DHIS2 Instance |

## Experimental Functions

Experimental functions that formats the data in logical manner

| Topic | Description |
|---|---|
| [`get_analytics_by_level()`](./experimental-functions/get-analytics-by-level.md) | Retrieves Analytics Table Data |
| [`get_data_elements_with_category_options()`](./experimental-functions/get-data-elements-with-category-options.md) | Get Data Elements with Category Options |
| [`get_data_sets_by_level()`](./experimental-functions/get-data-sets-by-level.md) | Retrieves Data Set Reporting Rate Metrics |
| [`get_organisations_by_level()`](./experimental-functions/get-organisations-by-level.md) | Get Organisations by Level |
