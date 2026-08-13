# frozen_string_literal: true

module WorkloadPaths
  class Path5534
    INDEX = 5534
    MODEL_OFFSETS = [133, 70, 131, 161, 15, 146, 21, 103, 58].freeze
    SALT = 58214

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
