# frozen_string_literal: true

module WorkloadPaths
  class Path1732
    INDEX = 1732
    MODEL_OFFSETS = [162, 73, 152, 83, 115, 131, 61, 177, 100, 69].freeze
    SALT = 38234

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
