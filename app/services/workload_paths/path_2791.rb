# frozen_string_literal: true

module WorkloadPaths
  class Path2791
    INDEX = 2791
    MODEL_OFFSETS = [88, 137, 190, 161, 10, 136, 36, 184, 21, 107, 70, 112].freeze
    SALT = 43506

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
