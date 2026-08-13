# frozen_string_literal: true

module WorkloadPaths
  class Path1841
    INDEX = 1841
    MODEL_OFFSETS = [32, 10, 56, 40, 187, 98, 49, 17, 124, 183, 168].freeze
    SALT = 58027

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
