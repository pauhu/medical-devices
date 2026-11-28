# Medical Devices: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for the logs and alarms of a medical device: recording what the device did, raising alarms that a person
must acknowledge, and controlling where patient data flows. It is not a method for diagnosis, treatment decisions or
clinical advice. No output of this method states a diagnosis, and a person always decides what to do.

## The method

Work through the steps in order. A device that skips the privacy risk assessment or the alarm test is not released.

## 1. Write the intended use

Write one short statement: the intended purpose, what the device logs, what alarms it raises, and who reads them. The
statement says what the device does not do. The regulatory status follows from the intended purpose, the actual function
and the foreseeable use, not from the wording alone. Alarm functions can be safety-critical, so they are reviewed as safety
functions. A person with regulatory knowledge decides the classification and the regulatory route.

Accept when:

- the intended use names the intended purpose, the logged signals, the alarms and the readers;
- a person with regulatory knowledge has reviewed the intended use and the classification, and the review is signed and dated.

## 2. Inventory the data

List every field the device stores, why it is needed, how long it is kept and who can read it. A field with no reason is
removed. Identifiers are kept only where the intended use needs them.

Accept when:

- every stored field has a reason and a retention period;
- a script fails when a field has no reason line.

## 3. Control patient data flows

Patient data leaves the device only through the outbound paths listed in outbound.md. Each path has access control, so that
only a named role can start it, and transport protection. Where the intended use allows de-identified data, a validated
de-identification method is applied before the data leaves, and its result is recorded. An identifier scan is one control
among these. It cannot prove that data is anonymous, because signals such as waveforms, timings, locations and rare
combinations can identify a person indirectly. A privacy risk assessment covers each outbound path and is signed by a named
person before the path is used.

Accept when:

- each outbound path is listed with its access control, its de-identification method where one is used, its reviewer and
  its signed privacy risk assessment;
- a test export with planted identifiers is blocked by the identifier scan, and the scan is not treated as proof of anonymity.

## 4. List every alarm

Each alarm has an id, the limit, the source of the limit, the owner and the person who acknowledges it. A limit with
no source is marked as proposed and is not used until a qualified person accepts it. An alarm that can be safety-critical
is treated as a safety function in the review.

Accept when:

- every alarm in the device has a row in the alarm list;
- the alarm list is signed by the named clinical or engineering owner.

## 5. Test each alarm on a bench unit

Trigger each alarm on a bench unit with a simulated signal. Check that it is raised, that it is shown, and that it is
acknowledged only by the named role. Record the result with the date and the tester.

Accept when:

- every alarm in the list has a bench test record;
- an alarm that cannot be acknowledged by its named role fails the test.

## 6. Keep the decision with a person

Any action beyond showing or logging a signal is a human decision. The device does not change settings or start a treatment on
its own. Where a decision point exists, the record names the person, what they were shown and what they chose.

Accept when:

- the list of decision points is complete for the device's functions;
- a test that tries an automatic change is refused, and the refusal is logged.

## 7. Put changes under control

A change to a limit, an alarm, a stored field, an outbound path or a decision point is a change request. It names the reason,
the source, the test rerun and the approver. Software changes follow the same review as any other release.

Accept when:

- the change log lists each change with its approver and its test run;
- the device version on the bench unit matches the approved version.

## 8. Map to the applicable standards

Map the method to the medical device software standards and risk management standards that apply in the market where the device
is sold. Name the person responsible for that mapping. This method does not replace that work, and a qualified person decides
the classification and the regulatory route.

Accept when:

- the mapping names each applicable standard, the clause it maps to, and the responsible person;
- the mapping is dated and reviewed when the device or the market changes.

## What each check proves and does not prove

- The intended-use review proves a person with regulatory knowledge looked at the stated purpose and the classification. It
  does not prove the device is used only as intended, and a text scan of the wording does not decide the classification.
- The identifier scan proves no planted identifier passed that scan. It does not prove the data is anonymous, and it does not
  cover a path it does not scan. The access control, the de-identification and the signed privacy risk assessment are needed
  as well.
- The alarm list proves each alarm has a source and an owner. It does not prove the limit is clinically right.
- The bench tests prove each alarm is raised and acknowledged on the bench. They do not prove the alarm works on a patient or
  in a ward.
- The decision-point list proves the device's automatic actions were reviewed. It does not prove every reviewed action is
  safe in every case.
- The standards mapping proves the applicable standards were considered and assigned an owner. It does not prove the device
  meets them. A qualified person decides that.

## Done means

Done means: the intended use has been reviewed by a person with regulatory knowledge, every stored field has a reason and
retention, patient data flows only through listed outbound paths with access control, de-identification where used, and a
signed privacy risk assessment, every alarm is listed, sourced, signed and bench tested, every decision point has a person,
every change is logged and approved, and the standards mapping has a named owner. A device whose alarms were never tested on a
bench is not done.

## Files to keep in the repo

    intended-use.md    the intended purpose, the statement of use, the readers, what the device does not do, and the regulatory review record
    data-fields.tsv    each stored field, its reason, its retention and its readers
    outbound.md        each export or upload path, its access control, de-identification, reviewer and privacy risk assessment
    alarms.tsv         each alarm: id, limit, source, owner, acknowledging role
    bench/             bench test records per alarm, with date and tester
    decisions.md       each human decision point, the person, what they saw, what they chose
    standards.md       the standards mapping, its clauses, and the responsible person
    changes.log        each change with reason, source, test rerun and approver

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not diagnose, does not set limits and does not replace the
bench tests, the privacy review or a qualified person's decisions. Where a part supports it, an answer carries a source
citation, its version date, the time it was retrieved and a receipt. Those records help you trace where a reference came
from. They do not prove a device safe or compliant.
