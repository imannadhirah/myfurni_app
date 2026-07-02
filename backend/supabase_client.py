import os
from supabase import create_client

url = os.environ.get("https://lzamcgfvmmhizszatpoh.supabase.co")
key = os.environ.get("sb_secret_sNJOVepeFPdl7tB4bn5djg_ao5-sQkn")

supabase = create_client(url, key)