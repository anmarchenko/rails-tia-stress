# frozen_string_literal: true

module WorkloadModels
  class Model0024 < SyntheticRecord
    PROFILE_BUCKET = 7

    def workload_signature(seed)
      parts = [self.class.name, name, category, sequence, seed, PROFILE_BUCKET]
      parts.rotate(seed % parts.length).join(":")
    end
  end
end
