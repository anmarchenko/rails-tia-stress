# frozen_string_literal: true

module WorkloadPaths
  class Path3197
    INDEX = 3197
    MODEL_OFFSETS = [196, 48, 36, 195, 164, 179, 133, 56, 95, 8].freeze
    SALT = 46631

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
