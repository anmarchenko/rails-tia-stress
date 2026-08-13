# frozen_string_literal: true

module WorkloadPaths
  class Path5324
    INDEX = 5324
    MODEL_OFFSETS = [75, 57, 158, 123, 86, 23, 73, 164, 2, 131, 6, 198].freeze
    SALT = 55971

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
