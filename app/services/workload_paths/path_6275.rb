# frozen_string_literal: true

module WorkloadPaths
  class Path6275
    INDEX = 6275
    MODEL_OFFSETS = [74, 124, 69, 40, 83, 1, 14, 197, 67].freeze
    SALT = 33283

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
