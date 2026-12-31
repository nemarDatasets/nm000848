[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000848-blue)](https://doi.org/10.82901/nemar.nm000848)

# The characteristics of cortical activation and functional connectivity during the performance of different attention tasks in brain-injured patients: A fNIRS study

This raw BIDS-NIRS release contains 325 attention-task recordings from people with brain injury and healthy controls. Each `sub-*` folder and each row in `participants.tsv` represents **one recording**. The conversion census estimated about 87 people. The exact number of individuals is unverified.

## How to interpret the recordings

A person may have completed several tasks. Participants were given new labels in this dataset. The labels `sub-p001` through `sub-p325` index files only, and there is no key that links a person's recordings across tasks. Do not use the folder count as the sample size, assume that observations are independent, or pair recordings across tasks by row order.

| Source folder and task label | Task | Recordings | Group information |
| --- | --- | ---: | --- |
| DCT | Digital cancellation test | 83 | 44 brain injury (BI), 39 healthy control (HC) |
| PASAT | Paced auditory serial addition test | 78 | n/a |
| Stoop | Stroop colour-word test, retaining the source spelling | 83 | n/a |
| TMT | Trail making test | 81 | n/a |

Only the DCT source folders separate BI and HC. The other 242 recordings have `group` set to `n/a`.

## Source

Please cite the [Mendeley Data release, version 1](https://data.mendeley.com/datasets/7tcrj59w2p/1), DOI https://doi.org/10.17632/7tcrj59w2p.1. The dataset creators are listed in `dataset_description.json`. The source licence is Creative Commons Attribution 4.0 International (CC-BY-4.0). See `LICENSE` for the legal text.

All 325 Homer `.nirs` recordings in `DATA.zip` were converted to SNIRF. The source archive, 14 MAT files, 13 NIfTI files and eight Excel files remain at Mendeley. The conversion omits auxiliary signals, user metadata, processing parameters and processed results from the Homer files.

## Signals and events

The 325 continuous-wave recordings total 29.4666 hours. Each contains 96 optical intensity channels from 48 source–detector pairs at 730 and 850 nm. The Homer and SNIRF time series both sample at 11 Hz. Conversion preserved the raw intensity matrix and time vector without filtering, resampling, cropping or rescaling. Intensity units are unspecified. The optode tables describe a two-dimensional probe layout, with `z` set to `n/a`. The acquisition manufacturer is unverified.

The 1,641 events mark nonzero entries in the Homer stimulus matrix. Each `condition_N` denotes column N, counting from one. There are 819 onsets each for `condition_1` and `condition_2`, and one each for `condition_4`, `condition_10` and `condition_76`. These codes have no assigned behavioural interpretation. Onsets are in seconds from the first sample. Durations are `n/a` because the source marks pulses only.

## Quality control

The channel tables flag 26 flat or partially flat channels across six recordings. A further 717 channels in 103 recordings are marked bad by a repeated-extremum check that tested both the observed channel minimum and maximum (at least half of samples equal to either the channel minimum or maximum; all 717 flagged channels hit the channel minimum). Together these checks flag 743 of 31,200 channels across 105 recordings. These flags describe the signal distribution and do not establish the cause. The [NeuralReport summary](derivatives/neuralreport/README.md) covers all 325 recordings. The [HTML report](derivatives/neuralreport/report.html) uses a subset for its figures. The conversion and processing scripts are described in [code/README](code/README).

## Ethics

The study of brain-injured patients and controls is registered as ChiCTR2400087755, "Analysis of the characteristics and influencing factors of attention disorders in patients with brain injury". The [WHO trial registry record](https://trialsearch.who.int/Trial2.aspx?TrialID=ChiCTR2400087755) names The General Hospital of Western Theater Command as sponsor and lists a brain injury group and a control group.

Ethics review, as recorded there:

> Status: Approved
>
> Approval date: 12/03/2024

The date is in day/month/year order. The record gives no approval number. The recordings in this dataset carry no dates, so it cannot be shown here that all of them were made after the approval.

Consent criterion for brain-injured participants:

> Voluntarily participate in and cooperate with the examination, and the subject/family members sign an informed consent form.

Consent criterion for healthy participants:

> Voluntarily participate and cooperate with the examination, and the subject/family members sign the informed consent form.

The Mendeley Data record does not cite this registration. It was matched to this dataset by its two groups, its four attention tests (cancellation, Stroop, trail making and paced auditory serial addition), its fNIRS outcomes and its public contact, Wang Wenchun, who is also a dataset creator.
