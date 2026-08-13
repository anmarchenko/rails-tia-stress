# frozen_string_literal: true

module WorkloadPaths
  class Path2613
    INDEX = 2613
    MODEL_OFFSETS = [1, 30, 101, 148, 12, 87].freeze
    SALT = 43115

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
