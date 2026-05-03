import os
import subprocess
import sys

def run_command(command, cwd=None):
    print(f"\n[RUNNING] {command}")
    result = subprocess.run(command, shell=True, cwd=cwd)
    if result.returncode != 0:
        print(f"\n[ERROR] Command failed with exit code {result.returncode}")
        sys.exit(result.returncode)

def main():
    print("==================================================")
    print("       AUTONOMOUS SYSTEM ENGINEER OVERRIDE       ")
    print("==================================================")
    
    workspace_root = os.path.dirname(os.path.abspath(__file__))
    backend_dir = os.path.join(workspace_root, "emergent-project", "backend")
    frontend_dir = os.path.join(workspace_root, "emergent-project", "frontend")
    venv_dir = os.path.join(workspace_root, ".venv")
    python_exe = os.path.join(venv_dir, "Scripts", "python.exe")
    
    # 1. Create .venv if it doesn't exist
    if not os.path.exists(python_exe):
        print("\n[*] Creating virtual environment...")
        run_command(f'"{sys.executable}" -m venv .venv', cwd=workspace_root)
    
    # 2. Install dependencies safely (including motor)
    print("\n[*] Installing Backend Dependencies (including motor)...")
    packages = "python-dotenv groq uvicorn fastapi pydantic razorpay motor"
    run_command(f'"{python_exe}" -m pip install --upgrade pip', cwd=workspace_root)
    run_command(f'"{python_exe}" -m pip install {packages}', cwd=workspace_root)
    
    # 3. Frontend npm install
    print("\n[*] Syncing Frontend Dependencies...")
    if os.path.exists(frontend_dir):
        run_command("npm install", cwd=frontend_dir)
    else:
        print(f"[!] Warning: Frontend directory not found at {frontend_dir}")
        
    # 4. Test Groq
    print("\n[*] Testing Groq Integration (with 10s timeout)...")
    run_command(f'"{python_exe}" test_groq.py', cwd=backend_dir)
    
    # 5. Start Uvicorn
    print("\n[*] All Green! Starting Uvicorn Backend Server...")
    print("    Press Ctrl+C to stop.")
    run_command(f'"{python_exe}" -m uvicorn server:app --reload --port 8000', cwd=backend_dir)

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\nProcess stopped by user.")
        sys.exit(0)
