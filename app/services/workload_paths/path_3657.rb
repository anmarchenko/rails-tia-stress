# frozen_string_literal: true

module WorkloadPaths
  class Path3657
    INDEX = 3657
    MODEL_OFFSETS = [91, 20, 151, 142, 131, 145, 56, 66, 180, 174, 108].freeze
    SALT = 20601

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
