# frozen_string_literal: true

module WorkloadPaths
  class Path5170
    INDEX = 5170
    MODEL_OFFSETS = [169, 164, 23, 113, 144, 111].freeze
    SALT = 50494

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
