# frozen_string_literal: true

module WorkloadPaths
  class Path5758
    INDEX = 5758
    MODEL_OFFSETS = [189, 113, 122, 50, 75, 1, 158, 95, 157, 92, 91, 68].freeze
    SALT = 88186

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
