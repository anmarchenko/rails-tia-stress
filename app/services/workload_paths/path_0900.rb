# frozen_string_literal: true

module WorkloadPaths
  class Path0900
    INDEX = 900
    MODEL_OFFSETS = [59, 99, 6, 168, 197, 102, 112, 152, 161, 88, 183].freeze
    SALT = 87020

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
