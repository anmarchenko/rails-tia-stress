# frozen_string_literal: true

module WorkloadPaths
  class Path5776
    INDEX = 5776
    MODEL_OFFSETS = [104, 69, 116, 53, 140, 175, 32, 90, 99].freeze
    SALT = 97749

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
