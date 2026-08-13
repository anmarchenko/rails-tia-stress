# frozen_string_literal: true

module WorkloadPaths
  class Path5871
    INDEX = 5871
    MODEL_OFFSETS = [65, 198, 4, 85, 70, 61].freeze
    SALT = 45823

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
