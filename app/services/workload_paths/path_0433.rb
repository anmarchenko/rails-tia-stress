# frozen_string_literal: true

module WorkloadPaths
  class Path0433
    INDEX = 433
    MODEL_OFFSETS = [50, 155, 158, 117, 32, 15].freeze
    SALT = 61713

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
