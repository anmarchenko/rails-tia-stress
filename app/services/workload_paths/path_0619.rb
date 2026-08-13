# frozen_string_literal: true

module WorkloadPaths
  class Path0619
    INDEX = 619
    MODEL_OFFSETS = [155, 43, 45, 105, 18].freeze
    SALT = 25498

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
