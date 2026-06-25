%dw 2.0
output application/json

---
{
    status: "SUCCESS",
    totalRecords: vars.totalRecords default 0,
    fileName: vars.fileName default null,
    data: payload default []
}