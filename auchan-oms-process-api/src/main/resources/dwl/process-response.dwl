%dw 2.0
output application/json

---
{
    status: "SUCCESS",

    exp: {
        format: upper(vars.exportFormat),
        totalRecords: vars.totalRecords,
        fileName: vars.fileName
    },

    message: "Customer export completed successfully"
}