
### Start FastAPI server
1. After cloning, move to  folder by running 
        
        cd backend
        
2. Run below command to create/update `uv.lock` file
    ```
    uv sync
    ```
3. Run below command to start the server

    ```
    uv run uvicorn app.main:app
    ```
