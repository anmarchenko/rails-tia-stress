# frozen_string_literal: true

module WorkloadPaths
  class Path2950
    INDEX = 2950
    MODEL_OFFSETS = [149, 83, 121, 73, 32].freeze
    SALT = 70232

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
