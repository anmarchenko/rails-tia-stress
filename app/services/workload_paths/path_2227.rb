# frozen_string_literal: true

module WorkloadPaths
  class Path2227
    INDEX = 2227
    MODEL_OFFSETS = [66, 76, 36, 46, 152, 53, 31, 140, 26, 87, 86].freeze
    SALT = 17471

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
