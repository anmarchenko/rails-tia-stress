# frozen_string_literal: true

module WorkloadPaths
  class Path4897
    INDEX = 4897
    MODEL_OFFSETS = [96, 117, 88, 45, 184].freeze
    SALT = 17407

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
