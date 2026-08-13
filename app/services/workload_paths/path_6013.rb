# frozen_string_literal: true

module WorkloadPaths
  class Path6013
    INDEX = 6013
    MODEL_OFFSETS = [64, 12, 137, 154, 157, 162, 58, 45, 150].freeze
    SALT = 29509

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
