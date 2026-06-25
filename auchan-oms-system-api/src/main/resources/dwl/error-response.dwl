%dw 2.0
output application/json

---
{
    status: "FAILED",

    error: {
        code: vars.errorCode default "SYSTEM-ERROR",
        message: error.description default "Unexpected error"
    }
}