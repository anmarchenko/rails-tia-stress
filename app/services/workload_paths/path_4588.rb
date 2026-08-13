# frozen_string_literal: true

module WorkloadPaths
  class Path4588
    INDEX = 4588
    MODEL_OFFSETS = [187, 24, 78, 19, 103, 166, 136, 140, 16].freeze
    SALT = 79965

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
