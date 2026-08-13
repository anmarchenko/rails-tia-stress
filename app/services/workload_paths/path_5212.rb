# frozen_string_literal: true

module WorkloadPaths
  class Path5212
    INDEX = 5212
    MODEL_OFFSETS = [172, 131, 0, 156, 11, 115, 180, 112, 171, 104, 105, 74].freeze
    SALT = 67319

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
