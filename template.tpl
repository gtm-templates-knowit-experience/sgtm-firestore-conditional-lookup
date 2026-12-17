___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Firestore Conditional Lookup",
  "description": "An efficient Firestore Lookup variable for sGTM. Prevents unwanted database reads via conditional rules to reduce GCP costs. Built-in support for strict data types and array queries.",
  "categories": [
    "ANALYTICS",
    "UTILITY",
    "TAG_MANAGEMENT"
  ],
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "LABEL",
    "name": "templateLabel",
    "displayName": "This variable returns a value from a key in a Firestore document only when certain conditions are met."
  },
  {
    "type": "GROUP",
    "name": "documentGroup",
    "displayName": "Document",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "RADIO",
        "name": "lookupType",
        "displayName": "Lookup type",
        "radioItems": [
          {
            "value": "document_path",
            "displayValue": "Document path",
            "help": "Look up a \u003ca href\u003d\"https://firebase.google.com/docs/firestore/data-model#documents\" target\u003d\"_blank\"\u003edocument\u003c/a\u003e by specifying its components (collection, document, subcollection)."
          },
          {
            "value": "collection_query",
            "displayValue": "Collection path \u0026 query",
            "help": "Look up a document within a \u003ca href\u003d\"https://firebase.google.com/docs/firestore/data-model#collections\" target\u003d\"_blank\"\u003ecollection\u003c/a\u003e where the document meets the specified query criteria. If multiple documents are returned from the query, only the first document is used."
          }
        ],
        "simpleValueType": true,
        "defaultValue": "document_path"
      },
      {
        "type": "TEXT",
        "name": "documentPath",
        "displayName": "Document path",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "lookupType",
            "paramValue": "document_path",
            "type": "EQUALS"
          }
        ],
        "help": "The document path starts with the collection name followed by the document name. \n\u003cbr /\u003e\u003cbr /\u003e\nFor example: \u003cb\u003ecollection1/document1\u003c/b\u003e\n\u003cbr /\u003e\u003cbr /\u003e\nOptionally, the path may reference a document in a subcollection by including the subcollection. \n\u003cbr /\u003e\u003cbr /\u003e\nFor example:\n\u003cbr /\u003e\n\u003cb\u003ecollection1/document1/subcollection1/subdocument1\u003c/b\u003e",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "collectionPath",
        "displayName": "Collection path",
        "simpleValueType": true,
        "help": "The collection path is the name of the collection containing the document. \n\u003cbr /\u003e\u003cbr /\u003e\nFor example: \u003cb\u003ecollection1\u003c/b\u003e\n\u003cbr /\u003e\u003cbr /\u003e\nOptionally, the path may reference a subcollection by including the collection, document and subcollection. \n\u003cbr /\u003e\u003cbr /\u003e\nFor example:\n\u003cbr /\u003e\n\u003cb\u003ecollection1/document1/subcollection1\u003c/b\u003e",
        "enablingConditions": [
          {
            "paramName": "lookupType",
            "paramValue": "collection_query",
            "type": "EQUALS"
          }
        ],
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "queryConditions",
        "displayName": "Query conditions",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Field",
            "name": "queryField",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "equals",
            "displayName": "Comparison operator",
            "name": "queryOperator",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "equals",
                "displayValue": "Equals"
              },
              {
                "value": "not_equals",
                "displayValue": "Not equals"
              },
              {
                "value": "less_than",
                "displayValue": "Less than"
              },
              {
                "value": "less_than_or_equals",
                "displayValue": "Less than or equal to"
              },
              {
                "value": "greater_than",
                "displayValue": "Greater than"
              },
              {
                "value": "greater_than_or_equals",
                "displayValue": "Greater than or equal to"
              },
              {
                "value": "array_contains",
                "displayValue": "Array contains (single value)"
              },
              {
                "value": "array_contains_any",
                "displayValue": "Array contains any (comma separated list)"
              },
              {
                "value": "in_list",
                "displayValue": "In list (comma separated list)"
              },
              {
                "value": "not_in_list",
                "displayValue": "Not in list (comma separated list)"
              }
            ]
          },
          {
            "defaultValue": "auto",
            "displayName": "Query value type",
            "name": "queryValueType",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "auto",
                "displayValue": "Auto"
              },
              {
                "value": "string",
                "displayValue": "String"
              },
              {
                "value": "number",
                "displayValue": "Number"
              },
              {
                "value": "boolean",
                "displayValue": "Boolean"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "queryValue",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "lookupType",
            "paramValue": "collection_query",
            "type": "EQUALS"
          }
        ],
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "newRowButtonText": "Add condition",
        "help": "Add \u003ca href\u003d\"https://firebase.google.com/docs/firestore/query-data/queries\" target\u003d\"_blank\"\u003equery conditions\u003c/a\u003e by specifying one or more fields, comparison operators and values. The document must match all conditions. \n\u003cbr /\u003e\u003cbr /\u003e\nFor example, \u003cb\u003euser_id \u003d\u003d \u0027123\u0027\u003c/b\u003e returns a document in the collection where the \u003cb\u003euser_id\u003c/b\u003e field is equal to \u003cb\u003e\u0027123\u0027 \u003c/b\u003e\n\u003cbr /\u003e\u003cbr /\u003e\nFirestore comparisons are type-sensitive. Use \u003cb\u003eQuery value type\u003c/b\u003e to convert the value to a String, Number or Boolean. \u003cb\u003eAuto\u003c/b\u003e keeps the type as it is: text typed in the field is a String, and a variable keeps the type it returns.\n\u003cbr /\u003e\u003cbr /\u003e\nIf a value is empty, undefined or null, no query is sent. Empty items in a list are skipped. The query is limited to one document.",
        "alwaysInSummary": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "keyGroup",
    "displayName": "Key",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "TEXT",
        "name": "keyPath",
        "displayName": "Key path",
        "simpleValueType": true,
        "help": "The path to the desired field within the specified document. \n\u003cbr /\u003e\u003cbr /\u003e\nFor example, if the specified document is \u003cb\u003e{key1: \u0027value1\u0027}\u003c/b\u003e, then a Key path of \u003cb\u003ekey1\u003c/b\u003e will return \u003cb\u003evalue1\u003c/b\u003e.\n\u003cbr /\u003e\u003cbr /\u003e\nKey path supports nested objects and arrays using dot-notation. \n\u003cbr /\u003e\u003cbr /\u003e\nFor example, if the specified document is \u003cb\u003e{key1: {key2: \u0027value2\u0027}}\u003c/b\u003e, then a Key path of \u003cb\u003ekey1.key2\u003c/b\u003e will return \u003cb\u003evalue2\u003c/b\u003e. If the specified document is \u003cb\u003e{key1: [{key2: \u0027value2\u0027}]}\u003c/b\u003e, then a Key path of \u003cb\u003ekey1.0.key2\u003c/b\u003e will return \u003cb\u003evalue2\u003c/b\u003e.\n\u003cbr /\u003e\u003cbr /\u003e\nLeave Key path empty to return the entire document as an object.",
        "alwaysInSummary": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "moreSettings",
    "displayName": "More settings",
    "groupStyle": "ZIPPY_OPEN_ON_PARAM",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "overrideProjectId",
        "checkboxText": "Override project ID",
        "simpleValueType": true,
        "help": "By default, this variable will use the project ID specified in the GOOGLE_CLOUD_PROJECT environment variable on your server. If the GOOGLE_CLOUD_PROJECT environment variable on your server isn\u0027t set, you must specify the project ID here. If this box is checked and the Project ID is empty (e.g. a variable returns undefined), no lookup is made. App Engine deployments have GOOGLE_CLOUD_PROJECT set by default."
      },
      {
        "type": "TEXT",
        "name": "projectId",
        "displayName": "Project ID",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "overrideProjectId",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "CHECKBOX",
        "name": "disableCache",
        "checkboxText": "Disable Firestore cache",
        "simpleValueType": true,
        "help": "By default, Server-Side GTM caches Firestore responses for the duration of the incoming request. Evaluating this variable several times for the same event then results in only one read. The cache is not shared between events. Check this box to bypass the cache and force a fresh database read on every evaluation.\n\u003cbr /\u003e\u003cbr /\u003e\nNote: This ensures real-time accuracy but may increase your GCP billing and response latency."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "conditionMatchingGroup",
    "displayName": "Condition matching",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "RADIO",
        "name": "matchType",
        "displayName": "Match type",
        "radioItems": [
          {
            "value": "AND",
            "displayValue": "AND",
            "help": "All conditions must be met"
          },
          {
            "value": "OR",
            "displayValue": "OR",
            "help": "Any condition must be met"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "AND"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "conditions",
        "displayName": "Gatekeeper conditions",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Variable",
            "name": "variable",
            "type": "TEXT",
            "isUnique": false,
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "equals",
            "displayName": "Comparison operator",
            "name": "operator",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "equals",
                "displayValue": "Equals"
              },
              {
                "value": "not_equals",
                "displayValue": "Not equals"
              },
              {
                "value": "contains",
                "displayValue": "Contains"
              },
              {
                "value": "does_not_contain",
                "displayValue": "Does not contain"
              },
              {
                "value": "greater_than",
                "displayValue": "Greater than"
              },
              {
                "value": "greater_than_or_equals",
                "displayValue": "Greater than or equal to"
              },
              {
                "value": "less_than",
                "displayValue": "Less than"
              },
              {
                "value": "less_than_or_equals",
                "displayValue": "Less than or equal to"
              },
              {
                "value": "matches_regex",
                "displayValue": "Matches RegEx"
              },
              {
                "value": "does_not_match_regex",
                "displayValue": "Does not match RegEx"
              },
              {
                "value": "in_list",
                "displayValue": "In list (comma separated list)"
              },
              {
                "value": "not_in_list",
                "displayValue": "Not in list (comma separated list)"
              },
              {
                "value": "is_blank",
                "displayValue": "Is blank"
              },
              {
                "value": "is_not_blank",
                "displayValue": "Is not blank"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "expectedValue",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add condition",
        "help": "Define rules to control when this Firestore Lookup executes. If these conditions fail, the variable instantly returns \u003cb\u003eundefined\u003c/b\u003e without querying your database, saving you reads and Google Cloud billing.\n\u003cbr /\u003e\u003cbr /\u003e\nExample: \u003cb\u003e{{Event Name}}\u003c/b\u003e equals \u003cb\u003epurchase\u003c/b\u003e.\n\u003cbr /\u003e\u003cbr /\u003e\nNote: If using \u0027Is blank\u0027 or \u0027Is not blank\u0027, simply leave the Value field empty.\n\u003cbr /\u003e\u003cbr /\u003e\n\u0027Greater than\u0027 and \u0027Less than\u0027 (and \u0027or equal to\u0027) compare numbers. They are not met if either side isn\u0027t a number. All other operators compare values as text and are case-sensitive. RegEx is a partial match. \u0027Equals\u0027 and \u0027Not equals\u0027 with an empty Value are not met; use \u0027Is blank\u0027 or \u0027Is not blank\u0027 instead. If the variable is undefined or null, the condition is not met. This also applies to \u0027Not equals\u0027, \u0027Does not contain\u0027, \u0027Not in list\u0027 and \u0027Does not match RegEx\u0027. Only \u0027Is blank\u0027 matches a missing value.",
        "alwaysInSummary": true
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const Firestore = require('Firestore');
const getType = require('getType');
const makeString = require('makeString');
const makeNumber = require('makeNumber');
const testRegex = require('testRegex');
const createRegex = require('createRegex');
const logToConsole = require('logToConsole');

function isUndefined(value) {
  return getType(value) === 'undefined';
}

function isNull(value) {
  return getType(value) === 'null';
}

function isBlank(value) {
  const type = getType(value);
  return type === 'undefined' || type === 'null' || (type === 'string' && value.trim() === '');
}

function toNumber(value) {
  const type = getType(value);
  if (type !== 'number' && type !== 'string') return undefined;
  if (isBlank(value)) return undefined;

  const numberValue = makeNumber(value);
  // Rejects NaN, Infinity and -Infinity.
  if (numberValue !== numberValue || numberValue === 1 / 0 || numberValue === -1 / 0) return undefined;
  return numberValue;
}

function toBoolean(value) {
  const type = getType(value);
  if (type === 'boolean') return value;
  if (type === 'number') {
    if (value === 1) return true;
    if (value === 0) return false;
    return undefined;
  }
  if (type === 'string') {
    const normalized = value.trim().toLowerCase();
    if (normalized === 'true' || normalized === '1') return true;
    if (normalized === 'false' || normalized === '0') return false;
  }
  return undefined;
}

// Returns undefined when the value is missing (undefined/null) or can't be converted.
function convertValue(value, valueType) {
  if (isUndefined(value) || isNull(value)) return undefined;

  const type = valueType || 'auto';
  if (type === 'auto') return value;
  if (type === 'number') return toNumber(value);
  if (type === 'boolean') return toBoolean(value);
  if (type === 'string') return makeString(value);
  return undefined;
}

// Accepts an array (from a GTM variable), comma separated text, or a single
// number/boolean (kept as its own type with Auto).
// Blank items ("a,,b", "a,b," or ["a", "", null]) are skipped.
// Returns undefined when the list is empty or an item can't be converted.
function makeList(value, valueType) {
  if (isBlank(value)) return undefined;

  const inputType = getType(value);
  let input;
  if (inputType === 'array') input = value;
  else if (inputType === 'string') input = value.split(',');
  else input = [value];

  const output = [];

  for (let i = 0; i < input.length; i++) {
    let item = input[i];
    if (getType(item) === 'string') item = item.trim();
    if (isBlank(item)) continue;

    const converted = convertValue(item, valueType || 'string');
    if (isUndefined(converted)) return undefined;
    output.push(converted);
  }
  return output.length > 0 ? output : undefined;
}

function listContains(list, value) {
  for (let i = 0; i < list.length; i++) {
    if (list[i] === value) return true;
  }
  return false;
}

// Gatekeeper conditions fail closed: if the variable (or the expected value) is
// undefined/null, every operator except "is blank" returns false, also the
// negative ones. No value means no Firestore read.
function evaluateCondition(row) {
  const operator = row.operator || '';
  const actual = row.variable;

  if (operator === 'is_blank') return isBlank(actual);
  if (operator === 'is_not_blank') return !isBlank(actual);

  if (
    operator === 'greater_than' ||
    operator === 'less_than' ||
    operator === 'greater_than_or_equals' ||
    operator === 'less_than_or_equals'
  ) {
    const numericActual = toNumber(actual);
    const numericExpected = toNumber(row.expectedValue);

    if (isUndefined(numericActual) || isUndefined(numericExpected)) return false;
    if (operator === 'greater_than') return numericActual > numericExpected;
    if (operator === 'less_than') return numericActual < numericExpected;
    if (operator === 'greater_than_or_equals') return numericActual >= numericExpected;
    return numericActual <= numericExpected;
  }

  if (operator === 'matches_regex' || operator === 'does_not_match_regex') {
    if (isUndefined(actual) || isNull(actual) || isUndefined(row.expectedValue) || isNull(row.expectedValue)) {
      return false;
    }
    const pattern = makeString(row.expectedValue);
    if (pattern === '') return false;

    const regex = createRegex(pattern, '');
    if (!regex) return false;

    const matches = testRegex(regex, makeString(actual));
    return operator === 'matches_regex' ? matches : !matches;
  }

  const valueType = 'string';

  if (operator === 'in_list' || operator === 'not_in_list') {
    const convertedActual = convertValue(actual, valueType);
    const expectedList = makeList(row.expectedValue, valueType);

    if (isUndefined(convertedActual) || getType(expectedList) !== 'array') return false;

    const found = listContains(expectedList, convertedActual);
    return operator === 'in_list' ? found : !found;
  }

  if (operator === 'contains' || operator === 'does_not_contain') {
    if (isUndefined(actual) || isNull(actual) || isUndefined(row.expectedValue) || isNull(row.expectedValue)) return false;
    const expectedText = makeString(row.expectedValue);
    if (expectedText === '') return false;
    const contains = makeString(actual).indexOf(expectedText) !== -1;
    return operator === 'contains' ? contains : !contains;
  }

  if (operator === 'equals' || operator === 'not_equals') {
    // An empty Value fails closed. Use "Is blank" / "Is not blank" to test for empty values.
    if (isBlank(row.expectedValue)) return false;
    const convertedActual = convertValue(actual, valueType);
    const convertedExpected = convertValue(row.expectedValue, valueType);

    if (isUndefined(convertedActual) || isUndefined(convertedExpected)) return false;

    const equal = convertedActual === convertedExpected;
    return operator === 'equals' ? equal : !equal;
  }

  return false;
}

function conditionsPass(rows, matchType) {
  if (rows.length === 0) return true;
  if (matchType === 'OR') {
    for (let i = 0; i < rows.length; i++) {
      if (evaluateCondition(rows[i])) return true;
    }
    return false;
  }
  for (let i = 0; i < rows.length; i++) {
    if (!evaluateCondition(rows[i])) return false;
  }
  return true;
}

function getNestedValue(obj, path) {
  if (isBlank(path)) return obj;
  const keys = makeString(path).trim().split('.');
  let current = obj;
  for (let i = 0; i < keys.length; i++) {
    // Only objects and arrays can be traversed, so "name.0" on a string returns undefined.
    const currentType = getType(current);
    if (currentType !== 'object' && currentType !== 'array') return undefined;
    current = current[keys[i]];
  }
  return current;
}

// A document path has an even number of segments (collection/document),
// a collection path an odd number (collection or collection/document/subcollection).
// Empty segments (e.g. "users/" when a variable is empty) are rejected.
function validPath(value, isDocumentPath) {
  if (isUndefined(value) || isNull(value)) return undefined;
  const path = makeString(value).trim();
  if (path === '') return undefined;

  const segments = path.split('/');
  for (let i = 0; i < segments.length; i++) {
    if (segments[i].trim() === '') return undefined;
  }

  const isEven = segments.length % 2 === 0;
  if (isDocumentPath ? !isEven : isEven) return undefined;

  return path;
}

// Returns undefined when Override Project ID is checked but the Project ID is blank,
// so the lookup never falls back to the GOOGLE_CLOUD_PROJECT project by mistake.
function makeOptions() {
  const options = {};
  if (data.overrideProjectId === true) {
    if (isBlank(data.projectId)) return undefined;
    options.projectId = makeString(data.projectId).trim();
  }
  if (data.disableCache === true) {
    options.disableCache = true;
  }
  return options;
}

function mapQueryOperator(operator) {
  if (operator === 'equals') return '==';
  if (operator === 'not_equals') return '!=';
  if (operator === 'less_than') return '<';
  if (operator === 'less_than_or_equals') return '<=';
  if (operator === 'greater_than') return '>';
  if (operator === 'greater_than_or_equals') return '>=';
  if (operator === 'array_contains') return 'array-contains';
  if (operator === 'array_contains_any') return 'array-contains-any';
  if (operator === 'in_list') return 'in';
  if (operator === 'not_in_list') return 'not-in';
  return undefined;
}

function buildQueryConditions(rows) {
  if (rows.length === 0) return undefined;
  const formatted = [];

  for (let i = 0; i < rows.length; i++) {
    const row = rows[i];
    if (isBlank(row.queryField)) return undefined;

    const operator = mapQueryOperator(row.queryOperator);
    if (isUndefined(operator)) return undefined;

    const valueType = row.queryValueType || 'auto';
    let queryValue;

    if (operator === 'array-contains-any' || operator === 'in' || operator === 'not-in') {
      queryValue = makeList(row.queryValue, valueType);
      if (getType(queryValue) !== 'array') return undefined;
    } else {
      // convertValue returns undefined for undefined/null, so a missing value never becomes a query.
      queryValue = convertValue(row.queryValue, valueType);
      if (isBlank(queryValue)) return undefined;
    }

    formatted.push([makeString(row.queryField).trim(), operator, queryValue]);
  }
  return formatted;
}

function extractResult(document) {
  if (!document || getType(document.data) !== 'object') return undefined;
  return getNestedValue(document.data, data.keyPath);
}

// Logs Firestore errors (permission, missing index, wrong project etc.) in Preview mode only.
// A missing document is an expected outcome and is not logged.
function logFailure(operation, error) {
  if (getType(error) === 'object' && error.reason === 'not_found') return;
  logToConsole('[Firestore Conditional Lookup] ' + operation + ' failed:', error);
}

// ============================================================
// Gatekeeper
// ============================================================
const conditions = getType(data.conditions) === 'array' ? data.conditions : [];
const matchType = data.matchType === 'OR' ? 'OR' : 'AND';

if (!conditionsPass(conditions, matchType)) {
  return undefined;
}

// ============================================================
// Firestore Lookup
// ============================================================
const lookupType = data.lookupType || 'document_path';

if (lookupType === 'document_path') {
  const documentPath = validPath(data.documentPath, true);
  const readOptions = makeOptions();
  if (!documentPath || !readOptions) return undefined;

  return Firestore.read(documentPath, readOptions).then(
    function(result) {
      return extractResult(result);
    },
    function(error) {
      logFailure('Firestore.read', error);
      return undefined;
    }
  );
}

if (lookupType === 'collection_query') {
  const collectionPath = validPath(data.collectionPath, false);
  if (!collectionPath) return undefined;

  const rows = getType(data.queryConditions) === 'array' ? data.queryConditions : [];
  const formattedQueries = buildQueryConditions(rows);

  if (getType(formattedQueries) !== 'array') return undefined;

  const queryOptions = makeOptions();
  if (!queryOptions) return undefined;

  // Only the first document is used, so never fetch (and pay for) more than one.
  queryOptions.limit = 1;

  return Firestore.query(collectionPath, formattedQueries, queryOptions).then(
    function(results) {
      if (getType(results) === 'array' && results.length > 0) {
        return extractResult(results[0]);
      }
      return undefined;
    },
    function(error) {
      logFailure('Firestore.query', error);
      return undefined;
    }
  );
}

return undefined;


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_firestore",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedOptions",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "projectId"
                  },
                  {
                    "type": 1,
                    "string": "path"
                  },
                  {
                    "type": 1,
                    "string": "operation"
                  },
                  {
                    "type": 1,
                    "string": "databaseId"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "(default)"
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

Created on 26.8.2026, 21:30:08


