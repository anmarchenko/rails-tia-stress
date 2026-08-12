# frozen_string_literal: true

module WorkloadModels
  class Model1595 < SyntheticRecord
    PROFILE_BUCKET = 14

    def workload_signature(seed)
      parts = [self.class.name, name, category, sequence, seed, PROFILE_BUCKET]
      parts.rotate(seed % parts.length).join(":")
    end
  end
end
