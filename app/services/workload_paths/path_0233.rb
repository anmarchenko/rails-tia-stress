# frozen_string_literal: true

module WorkloadPaths
  class Path0233
    INDEX = 233
    MODEL_OFFSETS = [70, 132, 69, 154, 32, 103, 82, 87, 178, 14].freeze
    SALT = 76702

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
