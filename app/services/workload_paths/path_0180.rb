# frozen_string_literal: true

module WorkloadPaths
  class Path0180
    INDEX = 180
    MODEL_OFFSETS = [187, 20, 125, 62, 39, 100, 146, 179, 185].freeze
    SALT = 11525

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
