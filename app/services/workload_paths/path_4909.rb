# frozen_string_literal: true

module WorkloadPaths
  class Path4909
    INDEX = 4909
    MODEL_OFFSETS = [51, 177, 86, 193, 98, 144, 94, 21, 2, 108].freeze
    SALT = 59389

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
