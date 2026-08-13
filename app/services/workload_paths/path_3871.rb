# frozen_string_literal: true

module WorkloadPaths
  class Path3871
    INDEX = 3871
    MODEL_OFFSETS = [77, 70, 53, 7, 62, 167, 50, 19, 181, 52, 40, 178].freeze
    SALT = 88266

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
