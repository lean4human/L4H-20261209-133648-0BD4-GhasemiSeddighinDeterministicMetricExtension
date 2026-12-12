-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import all D5.S3.ConceptDynamics.Aggregation.OnlineVotingFourAlternatives

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro guarantee
  obtain ⟨rule, bound⟩ := guarantee 4 12 (by decide) (by decide)
  apply D5.S3.ConceptDynamics.Aggregation.OnlineVotingFourAlternatives.result
  unfold D5.S3.ConceptDynamics.Aggregation.OnlineVotingFourAlternatives.claim
  refine ⟨fun observations decisions =>
    rule (observations.map fun o => ⟨o.arrived, o.prefers⟩) decisions, ?_⟩
  intro election a
  let sameElection : OnlineMetricExtension.Election 12 4 :=
    { Space := election.Space
       metric := election.metric
       location := election.location
       arrival := election.arrival
       profile := election.profile
       compatible := election.compatible }
  exact bound sameElection a
