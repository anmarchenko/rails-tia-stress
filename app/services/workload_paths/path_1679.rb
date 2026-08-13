# frozen_string_literal: true

module WorkloadPaths
  class Path1679
    INDEX = 1679
    MODEL_OFFSETS = [78, 66, 164].freeze
    SALT = 68289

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
