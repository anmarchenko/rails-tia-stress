# frozen_string_literal: true

module WorkloadPaths
  class Path2538
    INDEX = 2538
    MODEL_OFFSETS = [176, 99, 11, 131, 95, 118, 137, 117, 170, 156].freeze
    SALT = 27963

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
