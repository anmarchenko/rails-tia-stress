# frozen_string_literal: true

module WorkloadPaths
  class Path4458
    INDEX = 4458
    MODEL_OFFSETS = [138, 11, 147, 178, 57, 176, 18, 163, 56, 112].freeze
    SALT = 87052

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
