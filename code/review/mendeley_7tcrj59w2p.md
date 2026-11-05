VERDICT: FIX

# QA review: mendeley_7tcrj59w2p (snapshot 4efc8a880f, cfg none)

## Summary
The release (`DATA.zip`) holds 325 Homer `.nirs` files in four task folders: `DCT/{BI,HC}/` (83), `PASAT/` (78), `Stoop/`
(83) and `TMT/` (81). The participants did several of the four attention tasks. Each recording folder/file name holds
the person's name, sex and birth date. The converter took each folder as a different subject, so the copy has 325 subjects
(census: 87; my name+birth-date grouping gives roughly 80-100). Every row of participants.tsv is a recording, not a person
(P0). The task is `unknown` although the folders name it. The BI/HC group is dropped. Per-file data and stim are exact. The
pseudonymisation (p###) did not leak anything I could find, but the privacy gate could not have detected a leak here
(0 tokens checked).

## Findings

### P0-1 One subject per recording: tasks of the same person are split into different subjects
- Evidence: subject rule `auto:folder` for all 325, and subject_map.tsv has 325 distinct raw folder codes. I decoded the zip names
  (cp437 -> GBK) and grouped them by a normalised name + birth-date key (values not copied here): 62 keys occur in all 4 tasks,
  18 in 3 and 3 in 2. No key repeats within one task. The name field carries a task suffix (selective / sustained / shifting /
  divided). That is why the folder names differ across tasks for the same person. Census participants: 87. The gate passed only
  because the census count was "unknown" for this check. Within-subject analysis across tasks, and any per-subject statistic,
  would be wrong.
- Fix: this needs code (NEEDS_CODE-1). A `subject_regex` cannot do it: the identifying key is split by the task suffix, and its
  position differs (`name<suffix>_sex_date_`, `name_sex_date_<suffix>`, `nameFP_...`, `name-x_...`). 20 birth dates are shared by
  more than one name, and 2 names occur with two dates, so neither part alone is a key. Add a subject-key normaliser (decode
  GBK, strip the task suffix and the FP/ZY/-x tags, key = name + birth date), or an explicit private mapping file
  (source path -> p###) that the depositor keeps. Then set `subjects_expected` from the result, and check it against 87 (census) and
  the paper.

### P1-1 Task label `unknown` although the top folders name the four tasks
- Evidence: top folders DCT/PASAT/Stoop/TMT (Stoop = Stroop; the paper names DCT, PASAT, Stroop colour-word and TMT). All
  recordings are `task-unknown`.
- Fix (config): `"task_regex": "^(DCT|PASAT|TMT|Stoop)/"` (tested on the 325 zip paths: 83/78/81/83). The `Stoop` folder typo
  gives `task-stoop`. NEEDS_CODE-2: a `task_map` so it can be written `task-stroop`. Add a TaskDescription in the README via
  `participants_note`/`known_gaps` (sidecar_extra is per dataset, not per task).

### P1-2 Brain-injured / healthy-control group lost
- Evidence: the title compares brain-injured patients with controls. `DCT/BI/` (44 files) and `DCT/HC/` (39) carry the group.
  The other three task folders do not. participants.tsv has only participant_id. README cites the census population text only.
- Fix (config): `"group_regex": "^DCT/(BI|HC)/"`. It applies per subject, so after P0-1 every subject who did DCT gets its group.
  Subjects without a DCT recording stay n/a, and that should be stated in a participants_note.

### P2-1 The privacy gate is blind for this dataset
- Evidence: privacy.json `tokens_checked: 0` and forbidden_tokens.txt is empty. The source codes are non-ASCII names plus birth
  dates. The Labeler only adds ASCII tokens of length >= 3 that are not all digits (convert.py:178-182), so neither the names nor the
  dates become forbidden tokens. A leak would have passed. My own scan found nothing: every string dataset in all 325 SNIRF files has
  no non-ASCII text and no dates; metaDataTags are units, SubjectID = p###, and date/time `unknown`; a date grep of all text files in the
  tree found nothing.
- Fix: NEEDS_CODE-3: add the non-ASCII name runs and the ISO date substrings of the replaced codes to the forbidden tokens, and
  fail the privacy gate when p### labels were assigned but 0 tokens were collected.

### P2-2 Event markers not explained
- Evidence: there are no CondNames, so trial_type is `condition_1`/`condition_2`. In TMT, condition_2 follows condition_1 by 30 s three
  times (block start/end pattern). In PASAT there is one pair, 150 s apart. Nothing in the release defines them, and `events_note`
  is not printed when events exist (dataset_text.py:424-425).
- Fix (config): a known_gaps line that describes the pattern without interpreting it (below).

### P2-3 Processed data and MNI channel positions in the release not described
- Evidence: every `.nirs` has `procResult` (processed Hb), `procInput` and `userdata`, which were not converted (reader note only). The release
  also holds `mni.mat`/`Channel.mat`/`MNI*.xlsx` (MNI channel coordinates), `*.nii` activation maps and `alldcAvg.mat`/
  `mean_Oxy_Hb.mat` group averages. The README says only "mat 14, nii 13, xlsx 8", and its "Census position class: (a) MNI /
  template 3D" line refers to those files, not to the 2-D layout written to optodes.tsv.
- Fix (config): a `not_converted_note` (below).

### P3-1 Paper covers a subset
- The linked paper (doi:10.1186/s40001-025-02597-1, OpenAlex abstract) reports 44 healthy middle-aged/elderly persons. The
  dataset title adds brain-injured patients. Say so in a participants_note so the two counts are not confused.

### P3-2 Sex is available in the source codes
- The source names carry sex (210 male / 113 female files, 2 unmarked). After P0-1, a `sex` column could be filled per subject
  (optional; NEEDS_CODE-1 can emit it). Birth dates must not be carried.

## Checks performed
- Packet, gate/privacy reports, subject_map (counts only), converter entity/labeller code (convert.py:122-190, 640-672) and
  dataset_text.py README code.
- Zip listing (360 entries), names decoded and masked. Task/group regex tests on all 325 paths. A subject grouping estimate by hashed
  keys (no values printed or copied).
- h5py vs scipy for 2 recordings (one PASAT, one TMT): dataTimeSeries exact, wavelengths 730/850 = SD.Lambda, stim onsets =
  Homer `s`. SpatialUnit cm.
- All 325 SNIRF files: string datasets scanned for non-ASCII and date patterns (0 hits).
- dataset_description: CC-BY-4.0, Authors = repository creators, DOI SourceDatasets.

## Not covered
- The exact person count (it depends on NEEDS_CODE-1). Device identity (census unknown; not guessed). The MNE load check (the
  coordinator does it).

## NEEDS_CODE
1. Subject key for name-coded sources: decode GBK zip names, strip the task suffix and tags, key = name + birth date -> p###
   (or a private mapping file). Optionally emit sex.
2. `task_map` config key (raw capture -> label), e.g. Stoop -> stroop.
3. Privacy tokens for non-ASCII names and ISO dates of replaced codes; fail when p### labels exist and 0 tokens were collected.
4. dataset_text.py:424-425: print `events_note` also when there are events.

## PROPOSED_CONFIG
```json
{
  "task_regex": "^(DCT|PASAT|TMT|Stoop)/",
  "group_regex": "^DCT/(BI|HC)/",
  "participants_note": [
    "Group (BI = brain-injured, HC = healthy control) is taken from the DCT folder of the release; subjects without a DCT recording have group n/a.",
    "The linked paper (doi:10.1186/s40001-025-02597-1) reports 44 healthy middle-aged and elderly persons; the release also contains brain-injured patients (title)."
  ],
  "not_converted_note": "Not converted: the Homer procResult/procInput/userdata of each .nirs file (processed output), the MNI channel coordinates (mni.mat, Channel.mat, MNI*.xlsx), activation maps (*.nii) and group averages (alldcAvg.mat, mean_Oxy_Hb.mat); the census position class (MNI) refers to these files, not to optodes.tsv, which holds the 2-D layout of the .nirs files.",
  "known_gaps": [
    "tasks per the paper: DCT (digital cancellation test), PASAT (paced auditory serial addition test), Stroop colour-word test (folder spelled Stoop), TMT (trail making test)",
    "trial_type condition_1/condition_2 are the two unnamed Homer stimulus columns; the release does not define them (in TMT recordings condition_2 follows condition_1 by 30 s three times; in PASAT one pair 150 s apart)",
    "subject grouping across the four task folders needs the person key from the source file names (see review NEEDS_CODE-1); until then each recording is a separate subject"
  ]
}
```
