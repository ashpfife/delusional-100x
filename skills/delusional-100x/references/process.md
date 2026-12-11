# Playbook: workflow, team process, operation, personal system

Covers engineering and business processes, hiring, support, manufacturing and logistics flows, study or training routines, and personal productivity systems.

Default split: 70% artifact / 30% field. Most of the evidence is in how the work really flows. Shift toward the field when the process is a well-studied kind (manufacturing, incident response, clinical pathways, queueing problems) with established methods.

## Fact sheet

Artifact:
- The process as it actually runs, step by step, not as documented. Ask for or derive a real trace: one item followed from start to finish.
- For each step: who, how long it takes to do, how long it waits, how often it is redone.
- The goal metric and its current value (lead time, cost per item, error rate, throughput). An unmeasured value is `[assumed]`.
- The bottleneck: the step with the longest queue in front of it.
- Why each approval, handoff and report exists, and what incident created it.

Field:
- How the best organisations run this kind of process, and the known results (queueing theory, theory of constraints, lean, checklists, automation patterns).
- Tools that now do a step outright.

## Lenses, translated

1. **100x the core metric** - attack waiting time, which usually dwarfs working time; remove the bottleneck; shrink batch size; make the step self-service; parallelise independent steps.
2. **Delete half** - steps, approvals, meetings, reports and handoffs whose removal nobody downstream would notice; whole roles in the loop; the process itself for the common case.
3. **Rigor at scale** - make errors impossible at the source (forms that cannot be filled in wrongly, defaults, checklists); measure every step automatically; convert each past incident into a check.
4. **Paradigm shift** - from push to pull; from approval before to audit after; from specialist queues to one owner end to end; from scheduled to continuous.
5. **Overlooked** - the process exists to compensate for a fixable upstream problem; the customer of the process does not want its output; a neighbouring team already solved it.

## Attack questions

- Is the step being optimised the bottleneck? Speeding up anything else changes nothing.
- What risk did the deleted step control, and what controls it now?
- Who loses authority, work or visibility, and will they block it?
- Are there legal, safety or compliance reasons the step exists?
- Does the gain survive at ten times the volume, and at one tenth?

## Cheap experiments

Follow one real item end to end and time it; compute waiting versus working time from existing timestamps; run the process on paper without the suspect step; pilot with one team or one day; a queueing calculation.

Design but do not run: changes to how other people work, or to anything with safety or compliance weight.

## Pitfalls

Optimising a non-bottleneck; trusting the documented process; ignoring the people; automating a step that should be deleted.
