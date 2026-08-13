# frozen_string_literal: true

module WorkloadPaths
  class Path1189
    INDEX = 1189
    MODEL_OFFSETS = [118, 188, 1, 166, 144, 20, 33, 156].freeze
    SALT = 93521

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
