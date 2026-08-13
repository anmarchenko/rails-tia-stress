# frozen_string_literal: true

module WorkloadPaths
  class Path6468
    INDEX = 6468
    MODEL_OFFSETS = [148, 17, 95, 194, 33, 156, 67, 120].freeze
    SALT = 77989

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
