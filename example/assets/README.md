# Model Assets

Place your fastText model file here as `model.ftz`.

## Download a pre-trained model

| Model | Task | Size | Link |
|---|---|---|---|
| `lid.176.ftz` | Language identification (177 languages) | 917 KB | [download](https://dl.fbaipublicfiles.com/fasttext/supervised-models/lid.176.ftz) |
| Other supervised models | Text classification, sentiment, etc. | varies | [fasttext.cc](https://fasttext.cc/docs/en/supervised-models.html) |
| Word vectors | Embeddings / similarity | varies | [fasttext.cc](https://fasttext.cc/docs/en/english-vectors.html) |

## Rename to model.ftz

Rename whatever file you download to `model.ftz` so it matches `example/pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/
```

## Why the model is not committed to git

Model files are binary blobs that can be 1 MB–400 MB. They are listed in
`.gitignore` to keep the repository fast to clone. Ship models via your CDN,
app bundle, or on-device download as appropriate for your use case.
