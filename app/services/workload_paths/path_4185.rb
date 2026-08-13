# frozen_string_literal: true

module WorkloadPaths
  class Path4185
    INDEX = 4185
    MODEL_OFFSETS = [3, 155, 58, 77, 175, 184, 0, 182].freeze
    SALT = 87473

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
