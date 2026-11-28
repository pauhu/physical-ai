# Physical AI: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for civilian robots and automated machines that act in the physical world, such as warehouse carts,
cleaning robots and inspection arms. Every action is checked against written safety rules before it runs. Nothing here is
for weapons, targeting or any use intended to harm a person, and the method should not be adapted for those uses.

## The method

Work through the steps in order. An action with no clear rule that allows it does not run.

## 1. Write the rules as three lists

Write the safety rules as three lists: what the machine must do, what it may do, and what it must not do. Each rule is one
line with an id. A rule that is not written down is not a rule.

Accept when:

- every rule has an id, a line of text and a list placement;
- the lists are signed by the named safety owner, with a date.

## 2. Source each rule

Each rule names its source: a published standard, a site safety rule, a regulation, or a named person who made the rule.
A rule with no source is marked as proposed, and it is not enforced until a person accepts it.

Accept when:

- every enforced rule has a source line;
- the proposed rules are listed separately and are not enforced.

## 3. Analyse the hazards and set protective measures

Identify each hazard the machine creates in its real installation: motion, force, pinch points, stored energy, loss of
power, loss of communication, and failure of the agent or the checker. For each hazard, choose protective measures in this
order: remove the hazard by design, guard it, then warn people and rely on procedures. Define the safe state the machine
enters on each fault and how it reaches that state. Identify the machinery safety standards that apply at the place of
use, and map each measure to the clause it is meant to meet. Validate the measures against those standards. A qualified
person signs the risk assessment.

Accept when:

- every hazard has a row in the risk assessment with its protective measure and its safe state;
- the mapping to the applicable machinery safety standards names each clause, its validation evidence and the responsible person.

## 4. Enforce hard limits in safety-rated hardware

Speed, force, distance from people, working zone and stop conditions are enforced by safety-rated hardware or safety
functions chosen by the risk assessment in step 3. Each safety function is independently validated for the performance
level the risk assessment requires. Controller configuration alone is not enough, and a person's approval is not a safety
measure. The agent checks its plan against the limits in step 5, but the limits are enforced below the agent. The agent
can ask for a limit to be changed. Only the change process in step 9 can change it.

Accept when:

- each hard limit is a number in the configuration of a named safety function, with its validation record on file;
- in the real installation, with the agent switched off, a test sends an out-of-limit motion and the safety function
  stops or refuses it.

## 5. Check before every action

Before each action, the agent sends its plan to a checker. The checker compares the action with the three lists. If no rule
clearly allows the action, it is refused. A refused action is logged with the rule that stopped it. A check that cannot
run, because of a timeout or an error, is a refusal.

Accept when:

- a test with an action no rule allows is refused and logged;
- a test with the checker turned off is stopped by the safety functions in step 4, not run.

## 6. Choose the stop architecture and validate it in place

The stop architecture is chosen by the risk assessment in step 3, not by convenience. It sets the stop category the
applicable standard requires, which stops work independently of the agent, the network and the checker, and what the
machine does after it stops. Reset is done by a person at the machine. The machine does not restart on its own when power
or communication returns. Validate the whole chain in the real installation: the stop device, its wiring, the safety
function and the reset. A bench test alone proves nothing about the installation.

Accept when:

- the stop architecture, its stop category and its safe-stop behaviour are written in the risk assessment;
- the whole stop chain, including reset behaviour, was validated in the real installation on a fixed schedule, with the
  result, the date and the tester recorded;
- a missed validation on the schedule is shown in the summary.

## 7. Move through stages with exit criteria

Run in stages: simulation, then supervised trial in a closed area, then supervised operation. Each stage has a written exit
criterion, such as a number of cycles with no refused action that should have been allowed. A person signs each exit.

Accept when:

- each stage has an exit criterion written before it starts;
- no stage starts without the previous exit signed.

## 8. Log every action and stop

Log each planned action, each check result, each refusal and each stop event, with the time and the machine's identity. The
log is kept on the machine and copied to a store that the machine cannot overwrite.

Accept when:

- a replay of the log shows the same sequence of actions and checks;
- a deliberately deleted log line is detected by the copy.

## 9. Change the rules with a record

A change to a rule, a limit, a safety function or a stage criterion is a change request. It names the reason, the source, the
test that was rerun and the person who approved it. The machine runs the new rules only after the change is recorded.

Accept when:

- the rule file version on the machine matches the approved version;
- every change request has an approver, a rerun of the affected validation, and a revalidation in the real installation
  where the change touches a safety function.

## What each check proves and does not prove

- The three-list check proves every rule has a place and an id. It does not prove the rules are complete for every situation.
- The source check proves each enforced rule names a source. It does not prove the source fits the site.
- The hazard analysis proves each identified hazard has a measure and a safe state on paper. It does not prove the list of
  hazards is complete, and only validation in the installation shows the measure works.
- The limit test proves an out-of-limit motion was stopped or refused without the agent, in the tested installation. It does
  not prove the limit values are safe for the site, or that they stay correct after wear.
- The checker test proves unclear actions are refused. It does not prove the checker understands every action it sees.
- The stop chain validation proves the stop worked in the installation on the test date. It does not prove it works after
  wear or after a change to the machine, which is why it is repeated on schedule and after each change.
- The log replay proves the record is consistent. It does not prove the record captured every real event.

## Done means

Done means: the rules are written in three lists, each with a source and an approver, the hazards are analysed and each
has a validated protective measure and a safe state, hard limits are enforced by validated safety-rated functions and tested
in the installation, every action passes the checker before it runs, the stop chain was validated in the installation on
schedule, each stage exit is signed, and every change is recorded. A machine that runs without a written rule for its
actions is not done.

## Files to keep in the repo

    rules/must.md          rules the machine must follow, with ids and sources
    rules/may.md           actions allowed, with ids and sources
    rules/must-not.md      actions forbidden, with ids and sources
    risk-assessment.md     hazards, protective measures, safe states and the standards mapping, signed
    limits.yaml            speed, force, distance, zone and stop values for the safety functions
    stages.md              stages, exit criteria and the signed exits
    tests/                 checker, safety function and stop chain validation results
    logs/                  the action and stop log, copied to write-once storage

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not make a machine safe, and it does not replace the
safety-rated controls, the risk assessment or the validation in the installation. Where a part supports it, an answer carries
a source citation, its version date, the time it was retrieved and a receipt. Those records help you trace where a rule came
from. They do not prove a machine safe to run.
