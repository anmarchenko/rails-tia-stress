# frozen_string_literal: true

module WorkloadPaths
  class Path2041
    INDEX = 2041
    MODEL_OFFSETS = [138, 168, 111, 92, 154, 182, 160, 14, 40, 198].freeze
    SALT = 39714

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
