git init
git add .
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/dpuiu/codex-mls.git
git push -u origin main

quarto create project website
mkdir -p tasks images scripts

./create_tasks.sh

codex "Implement tasks/01-project-setup.md. Follow AGENTS.md. Do not start Phase 2."
#update tasks (use Google sheet)
codex "Review tasks/01-project-setup.md against the existing project. Implement only missing requirements. Preserve working code. Do not start Phase 2."
