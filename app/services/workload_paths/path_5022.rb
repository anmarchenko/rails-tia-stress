# frozen_string_literal: true

module WorkloadPaths
  class Path5022
    INDEX = 5022
    MODEL_OFFSETS = [174, 94, 169, 21, 5, 140, 129, 137, 166, 12].freeze
    SALT = 86616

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
