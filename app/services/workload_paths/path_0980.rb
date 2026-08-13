# frozen_string_literal: true

module WorkloadPaths
  class Path0980
    INDEX = 980
    MODEL_OFFSETS = [70, 141, 51, 125, 34, 109, 171, 191, 149, 62, 179, 22].freeze
    SALT = 76741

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
