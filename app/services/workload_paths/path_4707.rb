# frozen_string_literal: true

module WorkloadPaths
  class Path4707
    INDEX = 4707
    MODEL_OFFSETS = [85, 125, 187, 106, 121, 98, 181, 45].freeze
    SALT = 24292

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
