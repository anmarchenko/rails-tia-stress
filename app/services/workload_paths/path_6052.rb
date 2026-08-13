# frozen_string_literal: true

module WorkloadPaths
  class Path6052
    INDEX = 6052
    MODEL_OFFSETS = [79, 155, 147, 51, 15].freeze
    SALT = 62759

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
