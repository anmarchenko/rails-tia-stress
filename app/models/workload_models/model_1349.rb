# frozen_string_literal: true

module WorkloadModels
  class Model1349 < SyntheticRecord
    PROFILE_BUCKET = 6

    def workload_signature(seed)
      parts = [self.class.name, name, category, sequence, seed, PROFILE_BUCKET]
      parts.rotate(seed % parts.length).join(":")
    end
  end
end
