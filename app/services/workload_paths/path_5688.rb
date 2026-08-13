# frozen_string_literal: true

module WorkloadPaths
  class Path5688
    INDEX = 5688
    MODEL_OFFSETS = [81, 161, 105, 95, 176, 166, 97, 136, 87].freeze
    SALT = 68253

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
