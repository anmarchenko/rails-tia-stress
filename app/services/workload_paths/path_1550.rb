# frozen_string_literal: true

module WorkloadPaths
  class Path1550
    INDEX = 1550
    MODEL_OFFSETS = [185, 26, 94, 149, 108, 155, 12, 148, 162, 33, 41, 106].freeze
    SALT = 74879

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
