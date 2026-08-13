# frozen_string_literal: true

module WorkloadPaths
  class Path2619
    INDEX = 2619
    MODEL_OFFSETS = [75, 111, 18, 28, 51].freeze
    SALT = 37543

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
