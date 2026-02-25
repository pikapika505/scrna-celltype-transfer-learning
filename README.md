# scRNA-seq Cell Type Transfer Learning (Domain Shift)

This repository demonstrates an end-to-end, **reproducible** workflow for:

1) training a neural network classifier (MLP) for scRNA-seq cell type prediction on **Dataset A** (source domain),  
2) evaluating generalization on **Dataset B** (target domain) under **domain shift** (e.g., donor/batch differences),  
3) improving transfer using a simple domain adaptation method (**CORAL loss**) with **unlabeled** target data,  
4) reporting industry-relevant evaluation outputs:
- accuracy / macro-F1 and per-class F1
- confusion matrix
- calibration curve (reliability diagram + ECE)
- "unknown" rejection using a max-softmax threshold

## Tech Stack
- Python, Scanpy/AnnData for preprocessing
- PyTorch for modeling
- scikit-learn for metrics

## Repository Structure
- `src/` core code (data, model, training, evaluation)
- `configs/` YAML configs for reproducible runs
- `data/` intentionally empty (public data will be downloaded locally)
- `runs/` outputs (metrics + figures), gitignored

## Quickstart (will work after Step 2+)
```bash
conda env create -f environment.yml
conda activate scrna-transfer

./scripts/run_experiment.sh configs/pbmc_transfer.yaml
