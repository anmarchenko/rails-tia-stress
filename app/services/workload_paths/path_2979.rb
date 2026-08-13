# frozen_string_literal: true

module WorkloadPaths
  class Path2979
    INDEX = 2979
    MODEL_OFFSETS = [72, 59, 178, 37, 63, 19].freeze
    SALT = 39459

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
