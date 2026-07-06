const cds = require("@sap/cds");

module.exports = cds.service.impl(async function () {

    require("./handlers/expense")(this);

    // require("./handlers/dashboard")(this);

});