# frozen_string_literal: true

module WorkloadPaths
  class Path5488
    INDEX = 5488
    MODEL_OFFSETS = [24, 22, 87, 51, 21, 166, 193, 157, 100].freeze
    SALT = 28612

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
