# frozen_string_literal: true

module WorkloadPaths
  class Path2456
    INDEX = 2456
    MODEL_OFFSETS = [55, 3, 108, 73, 131, 157, 122, 37, 166, 126, 92, 155].freeze
    SALT = 56962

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
