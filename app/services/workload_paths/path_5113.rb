# frozen_string_literal: true

module WorkloadPaths
  class Path5113
    INDEX = 5113
    MODEL_OFFSETS = [137, 140, 74, 192, 4, 112, 190, 26, 123, 13, 191, 151].freeze
    SALT = 31884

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
