# Datastore LabVIEW Examples

This repo contains the source code for examples that show how to use the LabVIEW API of NI Measurement Data Services.
These examples do not go through any build process, you can simply copy them to a system that has the necessary
software installed.

The examples use the v2 Data Store API through the LabVIEW v2 client. They don't run against the v1 client.

## Required Software

1. LabVIEW 2026 Q3 (or newer)
2. NI Measurement Data Services with the LabVIEW v2 client
   - NI Measurement Data Services is installed as a recommended install when installing LabVIEW.
   - The installer must deliver `vi.lib\Plug-In SDKs\Clients\Data Store V2\Data Store V2 Client.lvlibp` and
     `vi.lib\Plug-In SDKs\Clients\Metadata Store V1\Metadata Store Client.lvlibp`. Without the v2 client, the
     examples open with missing subVIs.

## Running the Examples

1. Clone or download this repository, specifically the contents of the `Examples` directory.
2. Open an example project and VI and run it.

You don't configure a service address. The client finds the Data Store service through NI Discovery.

## Service configuration

Each example calls
[Initialize Data Store Paths.vi](https://github.com/ni/datastore-labview/blob/main/Examples/Common/Initialize%20Data%20Store%20Paths.vi)
at its start and
[Restore Data Store Paths.vi](https://github.com/ni/datastore-labview/blob/main/Examples/Common/Restore%20Data%20Store%20Paths.vi)
at its end. Initialize Data Store Paths.vi sets these environment variables for the LabVIEW process:

| Variable                                                 | Value                             |
| -------------------------------------------------------- | --------------------------------- |
| `NIDISCOVERY_CLUSTERID`                                  | `ni_mds_v2_examples`              |
| `NIDATASTORE_APIMODE`                                    | `v2`                              |
| `NIDATASTORE_V2DATASTORESETTINGS__SQLITEDATABASEPATH`    | `Examples\temp_data\DataStore.db` |
| `NIDATASTORE_V2DATASTORESETTINGS__DATAFILESDIRECTORY`    | `Examples\temp_data\DataFiles`    |
| `NIDATASTORE_V2DATASTORESETTINGS__INGESTDIRECTORY`       | `Examples\temp_data\Ingest`       |
| `NIDATASTORE_V2DATASTORESETTINGS__FAILEDINGESTDIRECTORY` | `Examples\temp_data\FailedIngest` |

The cluster ID makes NI Discovery start a separate Data Store service for the examples. That service runs the v2 API
and writes to `Examples\temp_data` instead of your default data store. To run the examples against your own service,
start it with `NIDATASTORE_APIMODE=v2` and remove the two calls.

## How Measurement Data Services is organized

Measurement Data Services stores test data in two services, and each has its own LabVIEW client.

```text
Metadata Store (Metadata Store Client.lvlibp)
  Describes who and what ran the test: operators, test stations, hardware items,
  software items, test adapters, UUTs, UUT instances, tests, test descriptions,
  extension schemas, and aliases.

Data Store (Data Store V2 Client.lvlibp)
  Stores the results:
  test result                  one run of a test on a UUT instance
  └── step                     a part of the run; steps can name a parent step
      ├── measurement          a value (scalar, array, XY, waveform, ...) with optional limits
      └── condition            a setting the step ran under, such as a supply voltage
```

Test results, steps, and measurements refer to metadata by ID or alias. Create the metadata first with the Metadata
Store client, then pass its ID or alias when you create the test result. Then create steps, measurements, and
conditions with the Data Store client, passing the ID of the parent each one belongs to.

## Examples

| Example                        | Shows                                                                             |
| ------------------------------ | --------------------------------------------------------------------------------- |
| `Overview`                     | Metadata, a test result, a step, and a waveform measurement, read back            |
| `Measurement Values`           | Measurements of several value types, and limits, read back                        |
| `Capture System Configuration` | Linking the hardware, software, station, and operator to a test result            |
| `Extension Attributes`         | Metadata extension attributes and schemas, and querying measurements              |
| `Alias`                        | Creating, resolving, and deleting metadata aliases                                |
| `Query`                        | Creating data from a sequence file and querying steps, measurements, and metadata |
| `Test Result Lifecycle`        | Step hierarchy, conditions, an update with a mask, and an expected error          |
| `Metadata Links`               | Linking and unlinking metadata on an existing test result and measurement         |
| `Batch Create`                 | Creating several steps and measurements with one call each                        |
| `Update and Delete`            | Renaming and deleting a step and a measurement                                    |

## Notes on the v2 API

- Steps are flat. A child step names its parent through `parent step id`; Get Step and Query Steps return it.
  `Test Result Lifecycle.vi` creates a parent step and a child step.
- The LabVIEW client creates each resource with its own call and references metadata only by ID or alias. It
  can't create metadata, steps, or measurements inline inside a test result. Create metadata first with the
  Metadata Store client, then pass its ID or alias in fields such as `operator id`. Create steps and measurements
  with Create Step and Create Measurement, naming their parent.
- Conditions belong to a step. Add one with Add Condition, read it with Get Condition Value, and remove it with
  Remove Condition. The v2 API has no condition query.
- Create Measurement and Read Measurement Value are polymorphic: pick the instance for the value type, such as DBL,
  Boolean, String, DBL Array, XY, DBL Spectrum, or Digital Waveform. Wire `limits` on Create Measurement to store
  lower and upper limits with the value; Read Measurement Value returns them. `Measurement Values.vi` shows several
  types and limits.
- To link metadata after a test result or measurement exists, use Add Test Result Metadata or Add Measurement
  Metadata; Remove Test Result Metadata and Remove Measurement Metadata unlink it. A measurement can only link
  metadata that its test result links. `Metadata Links.vi` shows the order.
- Create Step (Batch) and Batch Create Measurements create several resources in one call. Batch Create Measurements
  pairs the `measurements` and `values` arrays by index. `Batch Create.vi` shows both.
- An update changes only the fields you wire to `fields` (the update mask). If `fields` isn't wired, the update
  sends every updatable field, so start from the resource you read or created and change only what you need.
  `Test Result Lifecycle.vi` updates with a mask; `Update and Delete.vi` renames a step and a measurement
  without one.
- Delete Step and Delete Measurement remove a step or a measurement; Get on a deleted resource returns an error.
  `Update and Delete.vi` shows both and handles that error.
- The v2 service stores extension data on test results, steps, and measurements as a JSON object, and it rejects a
  `schema id` on them. The LabVIEW v2 client doesn't send extension data for them. Extension attributes and schemas
  still apply to metadata, as `Extension Attributes.vi` shows.
- Delete Test Result refuses a test result that has steps unless `force` is TRUE. `Test Result Lifecycle.vi` shows
  that refusal as an expected error and then deletes with `force`.
