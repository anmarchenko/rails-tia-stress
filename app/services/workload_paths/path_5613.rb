# frozen_string_literal: true

module WorkloadPaths
  class Path5613
    INDEX = 5613
    MODEL_OFFSETS = [195, 146, 51, 46, 90, 12].freeze
    SALT = 56725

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
