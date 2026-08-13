# frozen_string_literal: true

module WorkloadPaths
  class Path3735
    INDEX = 3735
    MODEL_OFFSETS = [50, 191, 21, 198, 195, 187, 114, 134, 23, 119, 88, 168].freeze
    SALT = 50674

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
