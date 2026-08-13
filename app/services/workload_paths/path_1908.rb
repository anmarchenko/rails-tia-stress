# frozen_string_literal: true

module WorkloadPaths
  class Path1908
    INDEX = 1908
    MODEL_OFFSETS = [29, 54, 107].freeze
    SALT = 58338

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
