# frozen_string_literal: true

module WorkloadPaths
  class Path1083
    INDEX = 1083
    MODEL_OFFSETS = [89, 57, 167, 140, 55, 82, 121, 146, 104, 72, 171].freeze
    SALT = 66831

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
