# frozen_string_literal: true

module WorkloadPaths
  class Path1767
    INDEX = 1767
    MODEL_OFFSETS = [24, 118, 190, 20, 166, 179, 90, 74, 43, 0, 91].freeze
    SALT = 15230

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
