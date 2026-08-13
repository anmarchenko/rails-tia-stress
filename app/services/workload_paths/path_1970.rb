# frozen_string_literal: true

module WorkloadPaths
  class Path1970
    INDEX = 1970
    MODEL_OFFSETS = [33, 64, 98, 6, 5, 96, 169, 151, 55, 42, 127, 49].freeze
    SALT = 92074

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
