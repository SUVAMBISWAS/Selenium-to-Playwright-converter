import os
import requests
from dotenv import load_dotenv

load_dotenv()

def verify_ollama():
    base_url = os.getenv("OLLAMA_API_BASE", "http://localhost:11434")
    model = os.getenv("OLLAMA_MODEL", "gemma3:1b")
    
    print(f"Connecting to Ollama at {base_url} with model {model}...")
    
    try:
        response = requests.post(
            f"{base_url}/api/generate",
            json={
                "model": model,
                "prompt": "Hello! Reply with 'OLLAMA_OK' if you can hear me.",
                "stream": False
            },
            timeout=10
        )
        
        if response.status_code == 200:
            result = response.json().get("response", "")
            if "OLLAMA_OK" in result:
                print("✅ Handshake successful: Ollama is responding correctly.")
                return True
            else:
                print(f"⚠️ Unexpected response: {result}")
                return False
        else:
            print(f"❌ Failed to connect. Status code: {response.status_code}")
            return False
            
    except Exception as e:
        print(f"❌ Connection error: {str(e)}")
        return False

if __name__ == "__main__":
    if verify_ollama():
        exit(0)
    else:
        exit(1)
