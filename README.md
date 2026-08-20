# Bhote Kosi inversion experiments

Install IGM (v2.2.3):

```bash
git clone https://github.com/gillian-smith/igm.git
cd igm
git checkout tags/v2.2.3-ext.1
conda create --name igm python=3.10
conda activate igm
pip install -e .
pip install astropy  # required for velocity filtering in custom_thkobs.py
cd ..
```

Clone this repo:
```bash
git clone https://github.com/gillian-smith/bhotekosi_igm_inversion.git
cd bhotekosi_igm_inversion
```

You can then either run `run_all.sh` or run experiments individually. It should not be necessary to run anything in `get_data` as the input files (`.nc`) are already there.
