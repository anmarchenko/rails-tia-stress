# frozen_string_literal: true

module WorkloadPaths
  class Path6109
    INDEX = 6109
    MODEL_OFFSETS = [108, 182, 134, 10, 59, 11, 25, 106, 70].freeze
    SALT = 96477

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
