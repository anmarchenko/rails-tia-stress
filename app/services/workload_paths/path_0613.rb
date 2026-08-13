# frozen_string_literal: true

module WorkloadPaths
  class Path0613
    INDEX = 613
    MODEL_OFFSETS = [151, 134, 138, 12, 148].freeze
    SALT = 92445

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
