# frozen_string_literal: true

module WorkloadPaths
  class Path0670
    INDEX = 670
    MODEL_OFFSETS = [149, 102, 41, 27, 141, 37, 69, 152].freeze
    SALT = 36360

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
