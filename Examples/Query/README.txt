The Query example consists of multiple top level VIs.
It is recommended to run Publish Data.vi first to populate the Datastore database.
Then you can run any of the Query VIs to retrieve data created by Publish Data.vi.

Publish Data.vi also adds conditions to each step. The v2 API has no condition query:
read a step's condition with Get Condition Value, as Test Result Lifecycle.vi shows.
