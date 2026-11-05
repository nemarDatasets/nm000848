# Review packet: mendeley_7tcrj59w2p

- cid: mendeley:7tcrj59w2p | family: homer_nirs | census format: nirs | device: unknown | licence: CC-BY-4.0 | census hours 29.47 | census participants 87
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/mendeley_7tcrj59w2p/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/ca02b73ce3/scripts/fnirs_bids (commit ca02b73ce3)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/ca02b73ce3/scripts/fnirs_bids/configs/mendeley_7tcrj59w2p.json

## Gate report
```json
{
 "id": "mendeley_7tcrj59w2p",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 9751,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 6825,
   "warning:JSON_KEY_RECOMMENDED": 2926
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 325,
  "ok": 325,
  "data_exact": 325,
  "n_times_ok": 325,
  "time_equal": 325,
  "mne_ok": 325
 },
 "events": {
  "expected": 1641,
  "tsv": 1641,
  "src_stim_rows": 1641,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0,
  "onsets_beyond_recording": 0,
  "onset_unparsable": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 1959,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 403
 },
 "files": 1959,
 "bytes": 992076316,
 "subjects": 325,
 "hours": 29.467,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format nirs; formats seen {'nirs': 325, 'duplicates_by_fingerprint': 0, 'added_from_listing': 0, 'listing_copies': 0}; selected 325; ok 325; fail 0; subjects 325 (census measured unknown); hours 29.467; subject rules {'auto:folder': 325}
- errors: 0
- first and last recordings (of 325):
  - {"bids": "sub-p001/nirs/sub-p001_task-DCT_nirs.snirf", "n_times_src": 3435, "n_times_out": 3435, "n_ch_src": 96, "data_exact": true, "time_equal": true, "events_src": 6, "events_tsv": 6, "events_from": "reader_stim", "fs": 11.0, "duration_s": 312.273, "pos_dim": 2, "mne_ok": true, "notes": ["Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted", "procResult (processed output) in the source is not converted"], "types": {"NIRSCWAMPLITUDE": 96}}
  - {"bids": "sub-p002/nirs/sub-p002_task-DCT_nirs.snirf", "n_times_src": 3433, "n_times_out": 3433, "n_ch_src": 96, "data_exact": true, "time_equal": true, "events_src": 6, "events_tsv": 6, "events_from": "reader_stim", "fs": 11.0, "duration_s": 312.091, "pos_dim": 2, "mne_ok": true, "notes": ["Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted", "procResult (processed output) in the source is not converted"], "types": {"NIRSCWAMPLITUDE": 96}}
  - {"bids": "sub-p003/nirs/sub-p003_task-DCT_nirs.snirf", "n_times_src": 3435, "n_times_out": 3435, "n_ch_src": 96, "data_exact": true, "time_equal": true, "events_src": 6, "events_tsv": 6, "events_from": "reader_stim", "fs": 11.0, "duration_s": 312.273, "pos_dim": 2, "mne_ok": true, "notes": ["Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted", "procResult (processed output) in the source is not converted"], "types": {"NIRSCWAMPLITUDE": 96}}
  - {"bids": "sub-p324/nirs/sub-p324_task-TMT_nirs.snirf", "n_times_src": 3437, "n_times_out": 3437, "n_ch_src": 96, "data_exact": true, "time_equal": true, "events_src": 6, "events_tsv": 6, "events_from": "reader_stim", "fs": 11.0, "duration_s": 312.455, "pos_dim": 2, "mne_ok": true, "notes": ["Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted", "procResult (processed output) in the source is not converted"], "types": {"NIRSCWAMPLITUDE": 96}}
  - {"bids": "sub-p325/nirs/sub-p325_task-TMT_nirs.snirf", "n_times_src": 3432, "n_times_out": 3432, "n_ch_src": 96, "data_exact": true, "time_equal": true, "events_src": 6, "events_tsv": 6, "events_from": "reader_stim", "fs": 11.0, "duration_s": 312.0, "pos_dim": 2, "mne_ok": true, "notes": ["Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted", "procResult (processed output) in the source is not converted"], "types": {"NIRSCWAMPLITUDE": 96}}
- aggregates over recordings: {'data_exact': 325, 'time_equal': 325, 'mne_ok': 325, 'optodes_differ_from_first_run': 0, 'pos_dim_2': 325, 'events_from_reader_stim': 325}

## Tree (top level + first subject; tree total 1959 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-p001
- sub-p002
- sub-p003
- sub-p004
- sub-p005
- sub-p006
- sub-p007
- sub-p008
- sub-p009
- sub-p010
- sub-p011
- sub-p012
- sub-p013
- sub-p014
- sub-p015
- sub-p016
- sub-p017
- sub-p018
- sub-p019
- sub-p020

## dataset_description.json
```
{
  "Name": "fNIRS during attention tasks in brain injury and healthy controls (Ding et al. 2025)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "ding, Ashely",
    "Zhang, Yiru",
    "Xie, Youshu",
    "He, Yongzhi",
    "Wang, Yunyun",
    "Lu, Jiachun",
    "Pang, Rizhao",
    "Yang, Ya",
    "Wang, Wenchun",
    "Chen, Zhesi"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17632/7tcrj59w2p.1",
    "https://doi.org/10.1186/s40001-025-02597-1"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "ca02b73ce3",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17632/7tcrj59w2p.1",
      "URL": "https://doi.org/10.17632/7tcrj59w2p.1"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1186/s40001-025-02597-1)."
}

```
## participants.tsv
```
participant_id	group
sub-p001	BI
sub-p002	BI
sub-p003	BI
sub-p004	BI
sub-p005	BI
sub-p006	BI
sub-p007	BI
sub-p008	BI
sub-p009	BI
sub-p010	BI
sub-p011	BI
sub-p012	BI
sub-p013	BI
sub-p014	BI
sub-p015	BI
sub-p016	BI
sub-p017	BI
sub-p018	BI
sub-p019	BI
sub-p020	BI
sub-p021	BI
sub-p022	BI
sub-p023	BI
sub-p024	BI
sub-p025	BI
sub-p026	BI
sub-p027	BI
sub-p028	BI
sub-p029	BI
sub-p030	BI
sub-p031	BI
sub-p032	BI
sub-p033	BI
sub-p034	BI
sub-p035	BI
sub-p036	BI
sub-p037	BI
sub-p038	BI
sub-p039	BI
sub-p040	BI
sub-p041	BI
sub-p042	BI
sub-p043	BI
sub-p044	BI
sub-p045	HC
sub-p046	HC
sub-p047	HC
sub-p048	HC
sub-p049	HC
sub-p050	HC
sub-p051	HC
sub-p052	HC
sub-p053	HC
sub-p054	HC
sub-p055	HC
sub-p056	HC
sub-p057	HC
sub-p058	HC
sub-p059	HC
sub-p060	HC
sub-p061	HC
sub-p062	HC
sub-p063	HC
sub-p064	HC
sub-p065	HC
sub-p066	HC
sub-p067	HC
sub-p068	HC
sub-p069	HC
sub-p070	HC
sub-p071	HC
sub-p072	HC
sub-p073	HC
sub-p074	HC
sub-p075	HC
sub-p076	HC
sub-p077	HC
sub-p078	HC
sub-p079	HC
sub-p080	HC
sub-p081	HC
sub-p082	HC
sub-p083	HC
sub-p084	n/a
sub-p085	n/a
sub-p086	n/a
sub-p087	n/a
sub-p088	n/a
sub-p089	n/a
sub-p090	n/a
sub-p091	n/a
sub-p092	n/a
sub-p093	n/a
sub-p094	n/a
sub-p095	n/a
sub-p096	n/a
sub-p097	n/a
sub-p098	n/a
sub-p099	n/a
sub-p100	n/a
sub-p101	n/a
sub-p102	n/a
sub-p103	n/a
sub-p104	n/a
sub-p105	n/a
sub-p106	n/a
sub-p107	n/a
sub-p108	n/a
sub-p109	n/a
sub-p110	n/a
sub-p111	n/a
sub-p112	n/a
sub-p113	n/a
sub-p114	n/a
sub-p115	n/a
sub-p116	n/a
sub-p117	n/a
sub-p118	n/a
sub-p119	n/a
sub-p120	n/a
sub-p121	n/a
sub-p122	n/a
sub-p123	n/a
sub-p124	n/a
sub-p125	n/a
sub-p126	n/a
sub-p127	n/a
sub-p128	n/a
sub-p129	n/a
sub-p130	n/a
sub-p131	n/a
sub-p132	n/a
sub-p133	n/a
sub-p134	n/a
sub-p135	n/a
sub-p136	n/a
sub-p137	n/a
sub-p138	n/a
sub-p139	n/a
sub-p140	n/a
sub-p141	n/a
sub-p142	n/a
sub-p143	n/a
sub-p144	n/a
sub-p145	n/a
sub-p146	n/a
sub-p147	n/a
sub-p148	n/a
sub-p149	n/a
sub-p150	n/a
sub-p151	n/a
sub-p152	n/a
sub-p153	n/a
sub-p154	n/a
sub-p155	n/a
sub-p156	n/a
sub-p157	n/a
sub-p158	n/a
sub-p159	n/a
sub-p160	n/a
sub-p161	n/a
sub-p162	n/a
sub-p163	n/a
sub-p164	n/a
sub-p165	n/a
sub-p166	n/a
sub-p167	n/a
sub-p168	n/a
sub-p169	n/a
sub-p170	n/a
sub-p171	n/a
sub-p172	n/a
sub-p173	n/a
sub-p174	n/a
sub-p175	n/a
sub-p176	n/a
sub-p177	n/a
sub-p178	n/a
sub-p179	n/a
sub-p180	n/a
sub-p181	n/a
sub-p182	n/a
sub-p183	n/a
sub-p184	n/a
sub-p185	n/a
sub-p186	n/a
sub-p187	n/a
sub-p188	n/a
sub-p189	n/a
sub-p190	n/a
sub-p191	n/a
sub-p192	n/a
sub-p193	n/a
sub-p194	n/a
sub-p195	n/a
sub-p196	n/a
sub-p197	n/a
s
```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  },
  "group": {
    "Description": "Group as given in the source"
  }
}

```
## README
```
# The characteristics of cortical activation and functional connectivity during the performance of different attention tasks in brain-injured patients: A fNIRS study

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

The study is clinical research and presents new information about patients with brain injury maintaining attentional function through enhanced activation of frontoparietal networks and functional connectivity across brain regions, suggesting a possible mechanism for neuroplasticity of attentional [...]

## Source

- Repository: mendeley (mendeley:7tcrj59w2p)
- Dataset DOI: https://doi.org/10.17632/7tcrj59w2p.1
- URL: https://doi.org/10.17632/7tcrj59w2p.1
- Creators (repository metadata): ding, Ashely; Zhang, Yiru; Xie, Youshu; He, Yongzhi; Wang, Yunyun; Lu, Jiachun; Pang, Rizhao; Yang, Ya; Wang, Wenchun; Chen, Zhesi
- Publication year: 2025
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1186/s40001-025-02597-1 (Cortical activation and functional connectivity during different attention tasks using functional near-infrared spectroscopy in middle-aged and elderly people) [paper link (confirmed, repo;title)]

## Contents of this copy

- Recordings converted: 325 of 325 selected (nirs files in the release); subjects: 325; total duration: 29.467 h.
- fNIRS recording files found by the census, by format: {'nirs': 325}. Only the nirs files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'mat': 14, 'nii': 13, 'xlsx': 8}. They stay available from the source repository.
- Not converted: the Homer procResult/procInput/userdata of each .nirs file (processed output), the MNI channel coordinates (mni.mat, Channel.mat, MNI*.xlsx), activation maps (*.nii) and group averages (alldcAvg.mat, mean_Oxy_Hb.mat); the census position class (MNI) refers to these files, not to optodes.tsv, which holds the 2-D layout of the .nirs files.
- Tasks (BIDS task labels): DCT, PASAT, Stoop, TMT.
- Wavelengths (census, nm): 730; 850.
- Signal type (census): Hb concentration (Homer procResult/dc); raw CW intensity (Homer .nirs d).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 31200}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 325 converted subjects. Columns group come from the source participants.tsv or the recording file headers (83 subjects).
- Group (BI = brain-injured, HC = healthy control) is taken from the DCT folder of the release; subjects without a DCT recording have group n/a.
- The linked paper (doi:10.1186/s40001-025-02597-1) reports 44 healthy middle-aged and elderly persons; the release also contains brain-injured patients (title).
- Census value, population: Brain injury, healthy controls (source: paper (gold)).

## Conversion

- Homer .nirs files (MATLAB) were written to SNIRF 1.1: raw intensity `d` -> dataTimeSeries (dataType 1), `t` -> time, SD.MeasList -> measurementList, SD.Lambda -> wavelengths, SD.SrcPos/DetPos -> probe positions when non-zero, `s` onsets -> stim groups (CondNames when present). Durations are not stored in Homer `s`, so events.tsv duration is n/a.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 325 of 325 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: Homer .nirs MATLAB v5; aux channels in the source (.nirs aux) are not converted; procResult (processed output) in the source is not converted.

## Known issues

- participants.tsv has one row per recording, not per person: the release names each recording folder with personal identifiers, which this copy does not use, so the recordings of one person in the four task folders are separate subjects (325 subjects; the census estimates 87 persons). Within-person analyses across tasks are not possible with this copy.
- Group (BI = brain-injured, HC = healthy control) is known only for the DCT recordings; it is n/a for the other recordings.
- The intensity unit is not stated (channels.tsv units n/a).

## Optode positions

- The source files store a flat 2-D probe layout (z = 0 or 2-D arrays only). optodes.tsv gives x, y of that layout with z n/a; these are layout coordinates, not anatomical positions.
- Census position class: (a) MNI / template 3D.

## Events

- 1641 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.

## Known gaps

- tasks per the paper: DCT (digital cancellation test), PASAT (paced auditory serial addition test), Stroop colour-word test (folder spelled Stoop), TMT (trail making test).
- trial_type condition_1/condition_2 are the two unnamed Homer stimulus columns; the release does not define them (in TMT recordings condition_2 follows condition_1 by 30 s three times; in PASAT one pair 150 s apart).
- subject grouping across the four task folders needs the person key from the source file names (see review NEEDS_CODE-1); until then each recording is a separate subject.


```
## sample sub-p001/nirs/sub-p001_task-DCT_nirs.json
```
{
  "TaskName": "DCT",
  "SamplingFrequency": 11.0,
  "NIRSChannelCount": 96,
  "NIRSSourceOptodeCount": 24,
  "NIRSDetectorOptodeCount": 16,
  "RecordingDuration": 312.273,
  "RecordingType": "continuous"
}

```
## sample sub-p001/nirs/sub-p001_task-DCT_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 730	NIRSCWAMPLITUDE	S1	D1	730.0	n/a	good
S1_D12 730	NIRSCWAMPLITUDE	S1	D12	730.0	n/a	good
S2_D2 730	NIRSCWAMPLITUDE	S2	D2	730.0	n/a	good
S2_D7 730	NIRSCWAMPLITUDE	S2	D7	730.0	n/a	good
S3_D2 730	NIRSCWAMPLITUDE	S3	D2	730.0	n/a	good
S3_D3 730	NIRSCWAMPLITUDE	S3	D3	730.0	n/a	good
S3_D8 730	NIRSCWAMPLITUDE	S3	D8	730.0	n/a	good
S4_D3 730	NIRSCWAMPLITUDE	S4	D3	730.0	n/a	good
S4_D4 730	NIRSCWAMPLITUDE	S4	D4	730.0	n/a	good
S4_D9 730	NIRSCWAMPLITUDE	S4	D9	730.0	n/a	good
S5_D4 730	NIRSCWAMPLITUDE	S5	D4	730.0	n/a	good
S5_D10 730	NIRSCWAMPLITUDE	S5	D10	730.0	n/a	good
S6_D11 730	NIRSCWAMPLITUDE	S6	D11	730.0	n/a	good
S6_D15 730	NIRSCWAMPLITUDE	S6	D15	730.0	n/a	good
S7_D12 730	NIRSCWAMPLITUDE	S7	D12	730.0	n/a	good
S7_D13 730	NIRSCWAMPLITUDE	S7	D13	730.0	n/a	good
S8_D2 730	NIRSCWAMPLITUDE	S8	D2	730.0	n/a	good
S8_D7 730	NIRSCWAMPLITUDE	S8	D7	730.0	n/a	good
S8_D8 730	NIRSCWAMPLITUDE	S8	D8	730.0	n/a	good
S9_D3 730	NIRSCWAMPLITUDE	S9	D3	730.0	n/a	good
S9_D8 730	NIRSCWAMPLITUDE	S9	D8	730.0	n/a	good
S9_D9 730	NIRSCWAMPLITUDE	S9	D9	730.0	n/a	good
S10_D4 730	NIRSCWAMPLITUDE	S10	D4	730.0	n/a	good
S10_D9 730	NIRSCWAMPLITUDE	S10	D9	730.0	n/a	good
S10_D10 730	NIRSCWAMPLITUDE	S10	D10	730.0	n/a	good
S11_D5 730	NIRSCWAMPLITUDE	S11	D5	730.0	n/a	good
S11_D11 730	NIRSCWAMPLITUDE	S11	D11	730.0	n/a	good
S12_D12 730	NIRSCWAMPLITUDE	S12	D12	730.0	n/a	good
S12_D13 730	NIRSCWAMPLITUDE	S12	D13	730.0	n/a	good
S13_D11 730	NIRSCWAMPLITUDE	S13	D11	730.0	n/a
```
## sample sub-p001/nirs/sub-p001_task-DCT_events.tsv
```
onset	duration	trial_type	value
40.27272727	n/a	condition_1	1.0
70.36363636	n/a	condition_2	1.0
130.3636364	n/a	condition_1	1.0
160.4545455	n/a	condition_2	1.0
220.5454545	n/a	condition_1	1.0
250.6363636	n/a	condition_2	1.0

```
## sample sub-p001/nirs/sub-p001_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	12.5	19.9	n/a	n/a	n/a	n/a
S2	source	11.0	10.0	n/a	n/a	n/a	n/a
S3	source	17.0	10.0	n/a	n/a	n/a	n/a
S4	source	23.0	10.0	n/a	n/a	n/a	n/a
S5	source	29.0	10.0	n/a	n/a	n/a	n/a
S6	source	24.5	19.9	n/a	n/a	n/a	n/a
S7	source	15.5	25.1	n/a	n/a	n/a	n/a
S8	source	14.0	13.0	n/a	n/a	n/a	n/a
S9	source	20.0	13.0	n/a	n/a	n/a	n/a
S10	source	26.0	13.0	n/a	n/a	n/a	n/a
S11	source	27.5	19.9	n/a	n/a	n/a	n/a
S12	source	15.5	19.9	n/a	n/a	n/a	n/a
S13	source	24.5	25.1	n/a	n/a	n/a	n/a
S14	source	27.5	25.1	n/a	n/a	n/a	n/a
S15	source	12.5	25.1	n/a	n/a	n/a	n/a
S16	source	14.0	29.5	n/a	n/a	n/a	n/a
S17	source	17.0	32.5	n/a	n/a	n/a	n/a
S18	source	26.0	29.5	n/a	n/a	n/a	n/a
S19	source	23.0	32.5	n/a	n/a	n/a	n/a
S20	source	18.5	25.1	n/a	n/a	n/a	n/a
S21	source	21.5	19.9	n/a	n/a	n/a	n/a
S22	source	21.5	25.1	n/a	n/a	n/a	n/a
S23	source	18.5	19.9	n/a	n/a	n/a	n/a
S24	source	20.0	29.5	n/a	n/a	n/a	n/a
D1	detector	11.0	22.5	n/a	n/a	n/a	n/a
D2	detector	14.0	10.0	n/a	n/a	n/a	n/a
D3	detector	20.0	10.0	n/a	n/a	n/a	n/a
D4	detector	26.0	10.0	n/a	n/a	n/a	n/a
D5	detector	29.0	22.5	n/a	n/a	n/a	n/a
D6	detector	17.0	29.5	n/a	n/a	n/a	n/a
D7	detector	11.0	13.0	n/a	n/a	n/a	n/a
D8	detector	17.0	13.0	n/a	n/a	n/a	n/a
D9	detector	23.0	13.0	n/a	n/a	n/a	n/a
D10	detector	29.0	13.0	n/a	n/a	n/a	n/a
D11	detector	26.0	22.5	n/a	n/a	n/a	n/a
D12	detector	14.0	22.5	n/a	n/a	n/a	n/a
D13	detector	17.0	22.5	n/a	n/a	n/a	n/a
D14	detector	23.0	29.5	n/a	n/a	n/a	n/a
D15	detector	23.0	22.5	n/a	n/a	n/a	
```
## sample sub-p001/nirs/sub-p001_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "Only a flat 2-D probe layout (x, y; z absent or 0) is stored in the source file; z is n/a. These are layout coordinates, not anatomical positions, so no unit is given."
}

```
