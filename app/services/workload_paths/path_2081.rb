# frozen_string_literal: true

module WorkloadPaths
  class Path2081
    INDEX = 2081
    MODEL_OFFSETS = [153, 149, 30, 191, 80].freeze
    SALT = 64952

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
