# 1 Install Terraform
https://developer.hashicorp.com/terraform/install#linux : Run the code for Ubuntu environment
wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt install terraform

# 2 Verify Terraform is installed
terraform --version

# 3 Set up an alias so that terraform command can be esay to run
alias tf = terraform

# 4 Run this command which give you "Terraform initialized in an empty directory!"
tf init

# 5 Bash Completion: Enable Autocomplete which autocompletes your terraform commands
terraform -install-autocomplete

# 6 Install Terraform Extension in VS Code

# 7 Now send to github
    git config --global user.name ansumana1980
    git config --global user.email ansurogersbusiness@gmail.com
    git init
    git add .
    git commit -m "Initial commit - Terraform setup"
    git remote add origin https://github.com/ansumana1980/terraform-beginner.git
    git branch -M main
    git push -u origin main
# 1 Install Terraform
https://developer.hashicorp.com/terraform/install#linux : Run the code for Ubuntu environment

# 2 Verify Terraform is installed
terraform --version

# 3 Set up an alias so that terraform command can be esay to run
alias tf = terraform

# 4 Run this command which give you "Terraform initialized in an empty directory!"
tf init

# 5 Enable Autocomplete which auot complete your terraform commands
terraform -install-autocomplete

# 6 Install Terraform Extension in VS Code

# 7 Now send to github
    git init
    git add .
    git commit -m "Initial commit - Terraform setup"
    git remote add origin https://github.com/ansumana1980/terraform-beginner.git
    git branch -M main
    git push -u origin main