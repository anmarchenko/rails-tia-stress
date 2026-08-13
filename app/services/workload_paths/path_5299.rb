# frozen_string_literal: true

module WorkloadPaths
  class Path5299
    INDEX = 5299
    MODEL_OFFSETS = [17, 199, 134, 172, 154, 139, 163, 140, 98].freeze
    SALT = 98576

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
