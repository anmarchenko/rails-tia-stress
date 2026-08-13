# frozen_string_literal: true

module WorkloadPaths
  class Path5198
    INDEX = 5198
    MODEL_OFFSETS = [13, 197, 89, 33, 8, 75, 156].freeze
    SALT = 13929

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
