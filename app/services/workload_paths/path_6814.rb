# frozen_string_literal: true

module WorkloadPaths
  class Path6814
    INDEX = 6814
    MODEL_OFFSETS = [49, 18, 13, 167, 8, 93].freeze
    SALT = 57454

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
