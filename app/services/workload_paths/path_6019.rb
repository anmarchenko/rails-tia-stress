# frozen_string_literal: true

module WorkloadPaths
  class Path6019
    INDEX = 6019
    MODEL_OFFSETS = [117, 167, 120, 26, 176, 194, 50, 18, 98, 123, 33, 165].freeze
    SALT = 26152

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
