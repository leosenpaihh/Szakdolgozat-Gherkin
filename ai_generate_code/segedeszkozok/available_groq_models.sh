python -c "
import os
from dotenv import load_dotenv, find_dotenv
from groq import Groq
load_dotenv(find_dotenv())
client = Groq(api_key=os.getenv('GROQ_API_KEY'))
for m in client.models.list().data:
    print(m.id)
"