# Firestore Conditional Lookup for Server-Side GTM

An efficient, cost-saving alternative to the native Google Tag Manager Firestore Lookup variable. 

This template allows you to perform advanced Firestore database queries directly from Server-Side GTM, wrapped inside a **conditional gatekeeper** that prevents unintended database reads and helps optimize your Google Cloud Platform (GCP) billing.

---

## Advantages of using this variable

1. **Optimizes GCP Costs:** The native GTM Firestore Lookup variable executes a database read every time it is evaluated. If you only need to enrich data for `purchase` events, but the variable evaluates on every `event_name`, it can generate unnecessary Firestore reads.
2. **List query support:** Firestore operators such as `in`, `not-in`, and `array-contains-any` require an actual array. Comma-separated text is only a string unless it is explicitly converted. This template converts comma-separated input into a typed array or preserves an array returned by a GTM variable.

### How the gatekeeper reduces GCP costs
While the native Firestore Lookup variable works perfectly for most setups, there are specific scenarios where it can generate unintended database reads.

Imagine you have a **Marketing Tag** in sGTM that should only be triggered for `purchase` events when a specific condition is fulfilled. In this case, the condition relies on a `value` stored in Firestore. 

You then create a **Trigger** for the Marketing Tag, adding a condition that the tag should only fire if the Firestore Lookup Value is not undefined. You might assume that since you have around 10,000 purchases per day, this setup would create around 10,000 Firestore reads.

![Purchase Event with Firestore Lookup Variable](images/purchase-event-with-firestore-lookup-example.png)

However, if you use the regular Firestore Lookup Variable in a Trigger, GTM will evaluate it for **every** incoming event to see if the trigger conditions are met. So instead of a few thousand reads, you might see millions of Firestore reads. 
Using the Firestore Conditional Lookup Template (this template), you can restrict the Firestore reads strictly to the events you actually care about (like the purchase event).

## The Solution (Features)

* **Gatekeeper conditions:** Define GTM rules (e.g., `Event Name equals purchase`). If the conditions are not met, the variable returns `undefined` *before* contacting Firestore. **Eliminates unintended Firestore Reads.**
* **Smart Data Typing:** Automatically parses comma-separated strings into true JavaScript Arrays for list operators. Includes a UI dropdown to format values as `numbers` or `booleans` to ensure strict Firestore queries find the right match.
* **Nested Data Extraction:** Supports dot-notation (e.g., `user.preferences.loyalty_tier`) to extract exactly what you need.
* **No wasted lookups:** Collection queries are limited to one document, so a query never reads more documents than the one that is used. Empty, `undefined` or `null` query values and invalid paths (e.g. `users/` when a variable is empty) are stopped before Firestore is contacted.
* **Debug logging:** In Preview mode, Firestore errors (e.g. missing permission, missing composite index or wrong project ID) are written to the console. Without this, an error would look the same as a closed gate or a missing document. Nothing is logged in production.

![Firestore Conditional Lookup Variable](images/firestore-conditional-lookup-variable.png)

---

## Setup Guide

### 1. Installation
1. Download the [`template.tpl`](template.tpl) file from this repository.
2. In your Server-Side GTM container, navigate to **Templates** > **Variable Templates** > **New**.
3. Click the three dots in the top right, select **Import**, and upload the file.
4. Save and close.

---

### 2. Configure the Firestore Lookup
This section defines exactly where and how to search your database. Select your **Lookup type**:

#### Option A: Document path
Use this if you already know the exact ID of the document you want to fetch.
* **Document path:** The direct path to the document (e.g., `users/{{User ID}}`). A document path always has an even number of segments (`collection/document`).
* **Tip:** If a variable in the path can be `undefined`, the path can end up as `users/undefined`, which is a valid path and costs a read. Add a Gatekeeper condition such as `{{User ID}}` *Is not blank* to avoid this.

#### Option B: Collection path & query
Use this to search an entire collection for a document that matches your criteria.
* **Collection path:** The name of the collection (e.g., `promocodes`).
* **Query conditions:** Define the rules to find your document. All conditions must match.
  * **Field:** The field in your database (e.g., `code`).
  * **Comparison operator:** *Equals*, *Not equals*, *Less than*, *Less than or equal to*, *Greater than*, *Greater than or equal to*, *Array contains*, *Array contains any*, *In list* and *Not in list*.
  * **Query value type (Important):** Firestore comparisons are type-sensitive. Literal values entered in GTM text fields are generally strings, so they will not match numeric or boolean Firestore fields. Use this dropdown to convert the value to a String, Number or Boolean. *Auto* keeps the type as it is: text typed in the field is a String, and a variable keeps the type it returns.
  * **Value:** The value you are searching for (e.g., `{{Promo Code}}`). *For list operators, you can type a comma-separated list and the template will safely format it into an Array. A variable can also return an array.*
* If a query value is empty, whitespace only, `undefined` or `null`, or can't be converted to the selected Query value type, no query is sent and the variable returns `undefined`. Empty items in a list are skipped.
* If several documents match, only the first one is read and used.
* Firestore's own query rules still apply (e.g. the maximum number of values in a list, or the need for a composite index when combining fields). If Firestore rejects a query, the variable returns `undefined` and the reason is logged in Preview mode.

### 3. Set the Key path (Data Extraction)
Once the document is found, determine what data should be returned to GTM.
* **Specific Field:** Enter the exact key name (e.g., `customer_tier`). You can use dot-notation to pull data out of nested objects (e.g., `user.preferences.tier`) and arrays (e.g., `items.0.name`). If a part of the path doesn't exist, the variable returns `undefined`.
* **Entire Document:** If you leave the Key path field **blank**, the variable will return the entire Firestore document as a JSON object. You can then use standard GTM variables to extract multiple pieces of data from that single read.

---

### 4. Configure the Gatekeeper (Conditions)
This is where you can optimize your database calls. Define the rules that must be met for this lookup to trigger. 
* **How it works:** This table evaluates *before* any request is sent to Google Cloud. If the conditions aren't met, the variable instantly returns `undefined`.
* **Example:** Variable `{{Event Name}}` | Operator `Equals` | Value `purchase`.
* **Tip:** If you want the Firestore lookup to execute every single time this variable is evaluated, simply **leave this table empty**.
* **Comparison rules:**
  * *Greater than* and *Less than* (and *or equal to*) compare numbers. They are not met if either side isn't a number.
  * All other operators compare values as text and are case-sensitive.
  * *Equals* and *Not equals* with an empty Value are not met. Use *Is blank* or *Is not blank* to test for empty values.
  * *Matches RegEx* is a partial match. Use `^` and `$` for a full match.
  * *In list* takes a comma-separated list, so the values themselves can't contain commas.
  * The gate fails closed: if the variable is `undefined` or `null`, the condition is not met. This also applies to *Not equals*, *Does not contain*, *Not in list* and *Does not match RegEx*. Only *Is blank* matches a missing value.

---

### 5. Additional Settings & Permissions

* **Disable Firestore cache:** By default, sGTM caches Firestore responses for the duration of the incoming request, so evaluating the variable several times for the same event only results in one read. The cache is not shared between events. Check this box if you want to force a fresh read on every evaluation (Note: this may increase latency and GCP costs).
* **Override project ID:** By default, the project in the `GOOGLE_CLOUD_PROJECT` environment variable on your server is used. Check this box to read from Firestore in another project. If the box is checked but the Project ID is empty (e.g. a variable returns `undefined`), no lookup is made. The variable never falls back to the default project.
* **Database:** Only the `(default)` Firestore database is supported. This is a limitation in the sGTM Firestore API.
* **Permissions:** The service account running your sGTM server needs read access to Firestore in the project, e.g. the *Cloud Datastore Viewer* role (`roles/datastore.viewer`). The template itself only has permission to read from Firestore, and to log to the console in Preview mode.
* **Format Value (Fallbacks):** If a document isn't found, the variable safely returns `undefined`. To return a default fallback (like `guest` or `0`), open the native GTM **Format Value** setting at the bottom of the variable, check *Convert undefined to...*, and enter your default.

---

Solution by [**Eivind Savio**](https://www.savio.no/google-tag-manager/firestore-conditional-lookup-variable-sgtm?utm_source=github.com&utm_medium=referral&utm_campaign=knowit-ai-analytics&utm_content=sgtm-firestore-conditional-lookup) from [**Knowit AI & Analytics**](https://www.knowit.no/?utm_source=github.com&utm_medium=referral&utm_campaign=knowit-ai-analytics&utm_content=sgtm-firestore-conditional-lookup) (Oslo, Norway). Not officially supported by Knowit.
