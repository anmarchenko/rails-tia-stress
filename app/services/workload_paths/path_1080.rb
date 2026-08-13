# frozen_string_literal: true

module WorkloadPaths
  class Path1080
    INDEX = 1080
    MODEL_OFFSETS = [175, 65, 151, 62, 156, 126, 79].freeze
    SALT = 59241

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
