# frozen_string_literal: true

module WorkloadPaths
  class Path2886
    INDEX = 2886
    MODEL_OFFSETS = [180, 110, 6, 45, 1, 188, 85, 129, 195, 10].freeze
    SALT = 80073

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
