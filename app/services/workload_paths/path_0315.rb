# frozen_string_literal: true

module WorkloadPaths
  class Path0315
    INDEX = 315
    MODEL_OFFSETS = [102, 55, 74, 89, 158, 114, 175, 35, 110, 165, 162, 38].freeze
    SALT = 27139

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
