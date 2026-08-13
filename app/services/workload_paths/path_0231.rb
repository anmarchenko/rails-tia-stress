# frozen_string_literal: true

module WorkloadPaths
  class Path0231
    INDEX = 231
    MODEL_OFFSETS = [113, 131, 144, 38, 90, 160, 100, 152, 138, 30].freeze
    SALT = 38200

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
