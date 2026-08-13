# frozen_string_literal: true

module WorkloadPaths
  class Path6356
    INDEX = 6356
    MODEL_OFFSETS = [42, 194, 174, 64, 155, 102, 11, 14].freeze
    SALT = 58975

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
