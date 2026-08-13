# frozen_string_literal: true

module WorkloadPaths
  class Path0690
    INDEX = 690
    MODEL_OFFSETS = [119, 143, 44, 127, 180, 181, 89, 8, 6, 53, 76, 147].freeze
    SALT = 20894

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
