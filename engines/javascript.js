const readline = require("readline");
const engine = "javascript";
const input = readline.createInterface({ input: process.stdin });
input.once("line", (line) => {
  try {
    const request = JSON.parse(line);
    let value;
    if (request.op === "echo") value = request.value;
    else if (request.op === "reverse" && typeof request.value === "string") value = [...request.value].reverse().join("");
    else if (request.op === "error") throw new Error("requested_error");
    else throw new Error("unsupported_operation");
    console.log(JSON.stringify({ ok: true, engine, value }));
  } catch (error) {
    console.log(JSON.stringify({ ok: false, engine, error: error.message }));
  }
});
