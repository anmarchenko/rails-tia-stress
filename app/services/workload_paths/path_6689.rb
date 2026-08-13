# frozen_string_literal: true

module WorkloadPaths
  class Path6689
    INDEX = 6689
    MODEL_OFFSETS = [167, 195, 118, 88, 35, 66, 48, 44, 129, 187].freeze
    SALT = 47339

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
