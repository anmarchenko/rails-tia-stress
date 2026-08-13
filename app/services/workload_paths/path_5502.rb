# frozen_string_literal: true

module WorkloadPaths
  class Path5502
    INDEX = 5502
    MODEL_OFFSETS = [83, 181, 33, 137, 9, 101, 6, 155, 22, 21].freeze
    SALT = 95135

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
