# frozen_string_literal: true

module WorkloadPaths
  class Path2061
    INDEX = 2061
    MODEL_OFFSETS = [14, 24, 12, 65, 99, 60, 121, 166, 174, 41, 74, 96].freeze
    SALT = 96779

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
