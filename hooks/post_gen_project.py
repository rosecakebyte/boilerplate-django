import subprocess

subprocess.run(["git", "init"], check=True)

print("Project successfully generated!")
print("Run uv sync to install dependencies.")
