from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import Optional
import datetime

app = FastAPI()

class Message(BaseModel):
    title: str
    content: str
    author: str
    priority: Optional[int] = 1  # 1 is normal priority, 0 is low, 2 is high

@app.post("/messages/")
async def create_message(message: Message):
    """
    POST endpoint that accepts a message and returns it with a timestamp
    """
    response = {
        "id": f"msg_{hash(message.title + message.content + message.author) % 10000}",
        "title": message.title,
        "content": message.content,
        "author": message.author,
        "priority": message.priority,
        "timestamp": datetime.datetime.now().isoformat(),
        "status": "created"
    }
    return response

@app.post("/data/")
async def receive_data(data: dict):
    """
    Generic POST endpoint that accepts any JSON data
    """
    return {
        "received_data_keys": list(data.keys()),
        "total_items": len(data),
        "processed_at": datetime.datetime.now().isoformat(),
        "data": data
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)