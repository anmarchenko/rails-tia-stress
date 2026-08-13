# frozen_string_literal: true

module WorkloadPaths
  class Path2597
    INDEX = 2597
    MODEL_OFFSETS = [154, 189, 75, 24, 37, 128, 12, 32, 129, 196, 152, 160].freeze
    SALT = 31085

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
