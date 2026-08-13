# frozen_string_literal: true

module WorkloadPaths
  class Path5374
    INDEX = 5374
    MODEL_OFFSETS = [133, 149, 96, 135, 173].freeze
    SALT = 42571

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
