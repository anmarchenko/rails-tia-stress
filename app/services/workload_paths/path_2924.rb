# frozen_string_literal: true

module WorkloadPaths
  class Path2924
    INDEX = 2924
    MODEL_OFFSETS = [69, 152, 149, 135, 6, 136, 123, 118].freeze
    SALT = 48501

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
