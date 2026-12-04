#import "../theme.typ": *

// the easy version of "agents controlling experiments": a compute cluster has a CLI.

#story(
  "06. my instrument is a compute cluster",
  [> build and run the Cs#sub[2]SO#sub[4] concentration series with my ml potential on\
   #h(0.7em) alex, watch the runs, resubmit what dies, pull the trajectories.],
  [monitored the runs for days, resubmitting until the observables converged],
  [the skill behind it: #text(fill: accent)[/hpc] submit · status · sync · fetch #text(fill: muted)[— github.com/picocentauri/hpc-tools]],
  [never spends compute without asking: #text(fill: accent)[CONFIRM=1] or it stops],
  [the best part is boring: the ablation. #text(fill: muted)[everything is set up. "now run another temperature."]],
  [in another project: 41 tracked runs #text(fill: muted)[— 9 timeouts, 21 cancelled, 3 completed. it kept the ledger, not me]],
)
