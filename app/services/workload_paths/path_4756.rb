# frozen_string_literal: true

module WorkloadPaths
  class Path4756
    INDEX = 4756
    MODEL_OFFSETS = [3, 107, 155, 117, 15, 102].freeze
    SALT = 74650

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
