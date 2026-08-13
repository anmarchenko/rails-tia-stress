# frozen_string_literal: true

module WorkloadPaths
  class Path1725
    INDEX = 1725
    MODEL_OFFSETS = [126, 198, 109, 66, 173, 161, 29, 54, 95, 124, 80].freeze
    SALT = 73606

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
