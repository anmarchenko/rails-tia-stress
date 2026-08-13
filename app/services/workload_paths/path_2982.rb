# frozen_string_literal: true

module WorkloadPaths
  class Path2982
    INDEX = 2982
    MODEL_OFFSETS = [175, 122, 113, 110, 106, 181, 103, 129, 87, 100].freeze
    SALT = 48529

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
