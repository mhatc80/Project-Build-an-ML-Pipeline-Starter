#!/bin/bash
set -e

# Install Miniconda if needed
if [ ! -f "$HOME/miniconda3/bin/conda" ]; then
    curl -L https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -o /tmp/miniconda.sh
    bash /tmp/miniconda.sh -b
fi

# Initialize Conda
"$HOME/miniconda3/bin/conda" init bash
source "$HOME/miniconda3/etc/profile.d/conda.sh"

# Navigate to project directory
cd "$(dirname "$0")"

# Create development environment if needed
if ! conda env list | grep -q '^nyc_airbnb_dev[[:space:]]'; then
    conda env create -f environment.yml
fi

# Activate and verify environment
conda activate nyc_airbnb_dev
python --version
mlflow --version
wandb --version

echo "Environment setup complete."
echo "Run source ~/.bashrc"
echo "Run conda activate nyc_airbnb_dev"
echo "Run wandb login"