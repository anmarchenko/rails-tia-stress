# frozen_string_literal: true

module WorkloadPaths
  class Path5265
    INDEX = 5265
    MODEL_OFFSETS = [43, 95, 168, 64, 170, 142, 52, 58, 152].freeze
    SALT = 26414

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
