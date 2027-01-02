## Comandos github
echo "/_site/" >> .gitignore
git init
git remote add origin https://github.com/rbmac62/r_basico.git
git branch -M main
git add --all
git commit -m "Site inicial do curso R básico"
git push -u origin main
quarto publish gh-pages
