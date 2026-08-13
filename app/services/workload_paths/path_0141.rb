# frozen_string_literal: true

module WorkloadPaths
  class Path0141
    INDEX = 141
    MODEL_OFFSETS = [140, 57, 14, 143, 196, 95, 153, 144, 177, 74, 174, 173].freeze
    SALT = 79836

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
