# ShopWave data platform

Scripts and pipelines for ShopWave's data platform.

## Folders

- `scripts/`: shell scripts, such as `check_exports.sh`, which checks each raw export
- `data/`: raw and cleaned data files (not tracked by Git)
- `logs/`: error logs (not tracked by Git)

## Check the raw exports

```
./scripts/check_exports.sh
```

The script prints OK or FAIL for each file and exits with 0 when every file passes.
