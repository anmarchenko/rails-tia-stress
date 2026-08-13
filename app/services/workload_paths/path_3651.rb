# frozen_string_literal: true

module WorkloadPaths
  class Path3651
    INDEX = 3651
    MODEL_OFFSETS = [188, 50, 161, 144, 190, 169, 2, 39, 70, 11].freeze
    SALT = 94810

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
