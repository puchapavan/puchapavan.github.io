---
layout: page
title: Automated Sleep Apnea Detection
description: A deep learning pipeline that detects obstructive sleep apnea from ECG signals.
importance: 1
img: assets/img/projects/sleep-apnea-cover.jpg
result: 94.0% accuracy, ahead of CNN and LSTM models
related_publications: true
---

Obstructive sleep apnea is common and badly under-diagnosed, partly because the standard test, overnight polysomnography, is expensive and slow. This project, my M.Tech thesis, builds a deep learning framework that detects apnea events from single-lead ECG signals, a much cheaper and easier signal to record, as a step toward automated clinical screening.

**Tools:** Python, deep learning, biomedical signal processing.

**How it works**

1. **Clean the signal:** filter the noise, split the ECG into 2-minute segments and scale the values.
2. **Extract features:** statistical, wavelet (Daubechies-4) and heart rate variability features.
3. **Classify:** a neural network with three hidden layers (128, 64 and 32 neurons) labels each segment as apnea or no apnea.

**Results**

| Model                                        | Accuracy  | F1       |
| -------------------------------------------- | --------- | -------- |
| **Proposed (wavelet + HRV + deep learning)** | **94.0%** | **0.94** |
| LSTM                                         | 92.5%     | 0.92     |
| CNN                                          | 91.3%     | 0.90     |
| Random Forest                                | 89.1%     | 0.87     |
| SVM                                          | 88.5%     | 0.86     |

Evaluated on the ECG5000 dataset (5,000 samples). The full method is in the [paper (PDF)](https://www.ijcaonline.org/archives/volume187/number18/pavan-2025-ijca-925260.pdf).

## Publication

{% cite pavan2025osa %}
