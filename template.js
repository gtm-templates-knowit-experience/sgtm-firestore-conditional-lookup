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