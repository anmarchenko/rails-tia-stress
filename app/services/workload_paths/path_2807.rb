# frozen_string_literal: true

module WorkloadPaths
  class Path2807
    INDEX = 2807
    MODEL_OFFSETS = [124, 16, 65, 86, 194, 193, 6, 35, 29, 141].freeze
    SALT = 35687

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
