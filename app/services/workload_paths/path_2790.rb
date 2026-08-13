# frozen_string_literal: true

module WorkloadPaths
  class Path2790
    INDEX = 2790
    MODEL_OFFSETS = [72, 172, 159, 12, 193, 135, 11, 189, 146, 168].freeze
    SALT = 14574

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
