# frozen_string_literal: true

module WorkloadPaths
  class Path5220
    INDEX = 5220
    MODEL_OFFSETS = [19, 8, 168, 176].freeze
    SALT = 47990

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
