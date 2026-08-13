# frozen_string_literal: true

module WorkloadPaths
  class Path5232
    INDEX = 5232
    MODEL_OFFSETS = [5, 0, 78, 118, 107, 31, 62, 83, 144, 79].freeze
    SALT = 47363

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
