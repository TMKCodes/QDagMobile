// Runs the compiled check in Node. dart2js expects a browser's "self".
const fs = require('fs');
const path = require('path');
globalThis.self = globalThis;
globalThis.vectors = fs.readFileSync(
  path.join(__dirname, '../../test/fixtures/qdag_vectors.json'), 'utf8');
let reported = false;
globalThis.report = (failures, checks) => {
  reported = true;
  if (failures) {
    console.error(failures.split('\n').map((f) => f.slice(0, 300)).join('\n'));
    process.exitCode = 1;
  }
  console.log(`${checks} checks, ${failures ? failures.split('\n').length : 0} failed`);
};
process.on('exit', () => {
  if (!reported) {
    console.error('The check did not finish');
    process.exitCode = 1;
  }
});
require(path.resolve(process.argv[2]));
