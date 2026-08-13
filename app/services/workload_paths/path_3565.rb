# frozen_string_literal: true

module WorkloadPaths
  class Path3565
    INDEX = 3565
    MODEL_OFFSETS = [124, 92, 153, 3, 46, 31, 23, 84, 164, 142, 80].freeze
    SALT = 91004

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
