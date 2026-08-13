# frozen_string_literal: true

module WorkloadPaths
  class Path0444
    INDEX = 444
    MODEL_OFFSETS = [166, 157, 43, 46, 198, 111, 35, 68, 117, 168, 156].freeze
    SALT = 16848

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
