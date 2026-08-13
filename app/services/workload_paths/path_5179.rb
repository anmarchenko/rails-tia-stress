# frozen_string_literal: true

module WorkloadPaths
  class Path5179
    INDEX = 5179
    MODEL_OFFSETS = [94, 77, 74, 148, 76, 178, 54, 175, 95, 164, 18].freeze
    SALT = 94060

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
