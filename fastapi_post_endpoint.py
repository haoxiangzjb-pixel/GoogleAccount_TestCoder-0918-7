from fastapi import FastAPI
from pydantic import BaseModel
import uuid
import random
import string

app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: str = None
    value: float = None

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns a confirmation with a randomly generated ID
    """
    # Generate a random ID for the item
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    
    return {
        "id": random_id,
        "name": item.name,
        "description": item.description,
        "value": item.value,
        "message": "Item successfully created"
    }

# Health check endpoint
@app.get("/")
def read_root():
    return {"message": "FastAPI POST endpoint is running!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)