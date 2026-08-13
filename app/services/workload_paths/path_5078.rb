# frozen_string_literal: true

module WorkloadPaths
  class Path5078
    INDEX = 5078
    MODEL_OFFSETS = [79, 170, 183, 75, 77, 164].freeze
    SALT = 88788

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
