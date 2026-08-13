# frozen_string_literal: true

module WorkloadPaths
  class Path5139
    INDEX = 5139
    MODEL_OFFSETS = [26, 194, 145, 76, 163, 142, 37, 157, 196, 172, 138, 94].freeze
    SALT = 79564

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
