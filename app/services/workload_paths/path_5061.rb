# frozen_string_literal: true

module WorkloadPaths
  class Path5061
    INDEX = 5061
    MODEL_OFFSETS = [41, 60, 83, 138, 164, 50, 124, 131].freeze
    SALT = 20013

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
