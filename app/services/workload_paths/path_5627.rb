# frozen_string_literal: true

module WorkloadPaths
  class Path5627
    INDEX = 5627
    MODEL_OFFSETS = [26, 42, 198, 154, 163, 115, 179].freeze
    SALT = 83182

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
