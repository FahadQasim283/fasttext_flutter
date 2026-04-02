# fasttext_flutter — Example App

Demonstrates **fasttext_flutter** for both:

- **Supervised models** (e.g. `lid.176.ftz`) — text classification via `predict()`
- **Unsupervised models** (e.g. word-vector `.ftz`) — sentence embeddings + cosine similarity via `computeEmbedding()` and `FastTextModel.cosineSimilarity()`

---

## Setup

### 1. Download a model

**Option A — Language identification** (pre-trained, 917 KB, 177 languages):  
```
https://dl.fbaipublicfiles.com/fasttext/supervised-models/lid.176.ftz
```

**Option B — Your own `.ftz` model**  
Any `.ftz` or `.bin` file produced by the fastText library works.

### 2. Place the model

Copy your model file to:
```
example/assets/model.ftz
```

> The `assets/` folder is already registered in `example/pubspec.yaml`.

### 3. Run the app

```bash
cd example
flutter run
```

---

## What the app shows

| Model type | Features demonstrated |
|---|---|
| Supervised | `predict()` top-5 with progress bars · live classification |
| Unsupervised (cbow / skipgram) | `computeEmbedding()` first 8 dims displayed |
| Both | `FastTextModel.cosineSimilarity()` — enter two texts and see a similarity score |
