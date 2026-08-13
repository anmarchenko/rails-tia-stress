# frozen_string_literal: true

module WorkloadPaths
  class Path3536
    INDEX = 3536
    MODEL_OFFSETS = [64, 113, 99, 121, 123, 105, 74, 44, 87, 166, 135, 176].freeze
    SALT = 92768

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
