# frozen_string_literal: true

module WorkloadPaths
  class Path6665
    INDEX = 6665
    MODEL_OFFSETS = [64, 42, 40, 28, 44, 11, 131, 178].freeze
    SALT = 43760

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
