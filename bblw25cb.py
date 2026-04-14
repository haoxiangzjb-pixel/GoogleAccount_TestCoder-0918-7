from fastapi import FastAPI

app = FastAPI()


@app.post("/submit")
async def submit_data(request: dict):
    """
    Accepts a POST request with JSON data.
    """
    return {"status": "success", "received": request}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
